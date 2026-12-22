/******************************************************************************
 *
 * Profile user behavior with the cyber graph
 * - Baseline: the AUTH events after the last red team event
 * - Accounts: the destination account of each AUTH event
 *   (auth_dst_authenticated edge)
 * - Direct computers: the source computer of the same event
 *   (auth_connected edge, matched with d.id = h.id)
 * - Indirect computers: the destination computer of the event,
 *   if it differs from the source computer
 * - Deviations of each account in the red team period
 *
 * File name: profile-user-behavior.sql
 * Author: Karin Patenge
 * Last updated: 2026-12-22
 *
 * Run as GRAPHUSER after create-graphs.sql.
 *
 *****************************************************************************/

-- Prepare the session

ALTER SESSION FORCE PARALLEL QUERY;
ALTER SESSION ENABLE PARALLEL DDL;
ALTER SESSION ENABLE PARALLEL DML;

-- Step 1a: Find the last red team event

SELECT MAX(event_time)                           AS last_redteam_time,
       FLOOR(MAX(event_time) / 86400) + 1        AS day,
       FLOOR(MOD(MAX(event_time), 86400) / 3600) AS hour_of_day
FROM GRAPH_TABLE ( lanl_ground_truth_graph
  MATCH (u IS user_domain) -[e IS authenticated]-> (c IS computer)
  COLUMNS ( e.time AS event_time )
);

-- Step 1b: Measure the baseline period in AUTH

SELECT COUNT(*)                               AS events,
       MIN(time)                              AS first_time,
       MAX(time)                              AS last_time,
       ROUND((MAX(time) - 2557047) / 3600, 1) AS hours
FROM auth
WHERE time > 2557047;

-- Step 2a: Store the active hours of each account (USER_ACTIVITY)

DROP TABLE IF EXISTS user_activity;

CREATE TABLE user_activity AS
SELECT user_domain, period,
       FLOOR(event_time / 86400) + 1        AS day,
       FLOOR(MOD(event_time, 86400) / 3600) AS hour_of_day,
       COUNT(*)                             AS events
FROM (
  SELECT user_domain, event_time,
         CAST(CASE WHEN event_time > 2557047 THEN 'BASELINE'
                   ELSE 'RED TEAM PERIOD' END AS VARCHAR2(15)) AS period
  FROM GRAPH_TABLE ( lanl_cyber_graph
    MATCH (u IS user_domain) -[d IS auth_dst_authenticated]-> (v IS computer)
    WHERE u.user_domain LIKE 'U%@%'
    COLUMNS ( u.user_domain AS user_domain, d.time AS event_time )
  )
)
GROUP BY user_domain, period,
         FLOOR(event_time / 86400) + 1,
         FLOOR(MOD(event_time, 86400) / 3600);

-- Step 2b: Store the direct and indirect computers of each account (USER_COMPUTERS)

DROP TABLE IF EXISTS user_computers;

CREATE TABLE user_computers AS
WITH hops AS (
  SELECT user_domain, src_computer, dst_computer, event_time,
         CAST(CASE WHEN event_time > 2557047 THEN 'BASELINE'
                   ELSE 'RED TEAM PERIOD' END AS VARCHAR2(15)) AS period
  FROM GRAPH_TABLE ( lanl_cyber_graph
    MATCH (u IS user_domain) -[d IS auth_dst_authenticated]-> (v IS computer)
          <-[h IS auth_connected]- (s IS computer)
    WHERE d.id = h.id
      AND u.user_domain LIKE 'U%@%'
    COLUMNS ( u.user_domain AS user_domain, s.computer AS src_computer,
              v.computer AS dst_computer, d.time AS event_time )
  )
)
SELECT user_domain, computer, link, period,
       COUNT(*)        AS events,
       MIN(event_time) AS first_time
FROM (
  SELECT user_domain, src_computer AS computer,
         CAST('DIRECT' AS VARCHAR2(8)) AS link, period, event_time
  FROM hops
  UNION ALL
  SELECT user_domain, dst_computer AS computer,
         CAST('INDIRECT' AS VARCHAR2(8)) AS link, period, event_time
  FROM hops
  WHERE src_computer <> dst_computer
)
GROUP BY user_domain, computer, link, period;

-- Step 3a: Count the active accounts per hour of the baseline

SELECT day, hour_of_day,
       COUNT(DISTINCT user_domain) AS active_users,
       SUM(events)                 AS events
FROM user_activity
WHERE period = 'BASELINE'
GROUP BY day, hour_of_day
ORDER BY day, hour_of_day;

-- Step 3b: Store the baseline of each account (USER_BASELINE)

DROP TABLE IF EXISTS user_baseline;

CREATE TABLE user_baseline AS
WITH hours AS (
  SELECT user_domain,
         MIN((day - 1) * 24 + hour_of_day) AS first_slot,
         MAX((day - 1) * 24 + hour_of_day) AS last_slot,
         COUNT(*)                          AS active_hours,
         SUM(events)                       AS events
  FROM user_activity
  WHERE period = 'BASELINE'
  GROUP BY user_domain
), computers AS (
  SELECT user_domain,
         COUNT(CASE WHEN link = 'DIRECT'   THEN 1 END) AS direct_computers,
         COUNT(CASE WHEN link = 'INDIRECT' THEN 1 END) AS indirect_computers
  FROM user_computers
  WHERE period = 'BASELINE'
  GROUP BY user_domain
)
SELECT h.user_domain,
       FLOOR(h.first_slot / 24) + 1 AS first_day,
       MOD(h.first_slot, 24)        AS first_hour,
       FLOOR(h.last_slot / 24) + 1  AS last_day,
       MOD(h.last_slot, 24)         AS last_hour,
       h.active_hours,
       h.events,
       NVL(c.direct_computers, 0)   AS direct_computers,
       NVL(c.indirect_computers, 0) AS indirect_computers
FROM hours h
LEFT JOIN computers c ON c.user_domain = h.user_domain;

-- Step 3c: Find when the accounts end their day

SELECT last_day, last_hour, COUNT(*) AS users
FROM user_baseline
GROUP BY last_day, last_hour
ORDER BY last_day, last_hour;

-- Step 3d: Summarize the usual number of computers

SELECT COUNT(*)                   AS users,
       MEDIAN(active_hours)       AS median_active_hours,
       MEDIAN(direct_computers)   AS median_direct,
       MAX(direct_computers)      AS max_direct,
       MEDIAN(indirect_computers) AS median_indirect,
       MAX(indirect_computers)    AS max_indirect
FROM user_baseline;

-- Step 3e: List the accounts with the most indirect computers

SELECT user_domain, first_day, first_hour, last_day, last_hour,
       active_hours, direct_computers, indirect_computers
FROM user_baseline
ORDER BY indirect_computers DESC, direct_computers DESC
FETCH APPROX FIRST 100 ROWS ONLY;

-- Step 4a: Compare the red team period with the baseline (USER_DEVIATIONS)

DROP TABLE IF EXISTS user_deviations;

CREATE TABLE user_deviations AS
WITH new_computers AS (
  SELECT r.user_domain,
         COUNT(CASE WHEN r.link = 'DIRECT'   THEN 1 END) AS new_direct,
         COUNT(CASE WHEN r.link = 'INDIRECT' THEN 1 END) AS new_indirect
  FROM user_computers r
  WHERE r.period = 'RED TEAM PERIOD'
    AND NOT EXISTS (
          SELECT 1
          FROM user_computers b
          WHERE b.user_domain = r.user_domain
            AND b.computer    = r.computer
            AND b.link        = r.link
            AND b.period      = 'BASELINE')
  GROUP BY r.user_domain
), covered_hours AS (
  SELECT DISTINCT hour_of_day
  FROM user_activity
  WHERE period = 'BASELINE'
), quiet_hours AS (
  SELECT r.user_domain,
         COUNT(DISTINCT r.day * 24 + r.hour_of_day) AS off_hours,
         SUM(r.events)                              AS off_hours_events
  FROM user_activity r
  WHERE r.period = 'RED TEAM PERIOD'
    AND r.hour_of_day IN (SELECT hour_of_day FROM covered_hours)
    AND NOT EXISTS (
          SELECT 1
          FROM user_activity b
          WHERE b.user_domain = r.user_domain
            AND b.hour_of_day = r.hour_of_day
            AND b.period      = 'BASELINE')
  GROUP BY r.user_domain
), stolen_accounts AS (
  SELECT DISTINCT user_domain
  FROM GRAPH_TABLE ( lanl_ground_truth_graph
    MATCH (u IS user_domain) -[e IS authenticated]-> (c IS computer)
    COLUMNS ( u.user_domain AS user_domain )
  )
)
SELECT b.user_domain,
       b.direct_computers,
       b.indirect_computers,
       NVL(n.new_direct, 0)       AS new_direct,
       NVL(n.new_indirect, 0)     AS new_indirect,
       NVL(o.off_hours, 0)        AS off_hours,
       NVL(o.off_hours_events, 0) AS off_hours_events,
       NVL2(s.user_domain, 1, 0)  AS stolen
FROM user_baseline b
LEFT JOIN new_computers   n ON n.user_domain = b.user_domain
LEFT JOIN quiet_hours     o ON o.user_domain = b.user_domain
LEFT JOIN stolen_accounts s ON s.user_domain = b.user_domain;

-- Step 4b: Rank the accounts by new computers

SELECT user_domain, direct_computers, indirect_computers,
       new_direct, new_indirect, off_hours, off_hours_events, stolen
FROM user_deviations
ORDER BY new_indirect DESC, new_direct DESC
FETCH APPROX FIRST 100 ROWS ONLY;

-- Step 4c: Compare stolen accounts with all other accounts

SELECT stolen,
       COUNT(*)                 AS users,
       MEDIAN(new_direct)       AS median_new_direct,
       MEDIAN(new_indirect)     AS median_new_indirect,
       MEDIAN(off_hours_events) AS median_off_hours_events
FROM user_deviations
GROUP BY stolen
ORDER BY stolen DESC;

-- Step 4d: Count the stolen accounts with a baseline

SELECT COUNT(*)             AS stolen_accounts,
       COUNT(b.user_domain) AS with_baseline
FROM (
  SELECT DISTINCT user_domain
  FROM GRAPH_TABLE ( lanl_ground_truth_graph
    MATCH (u IS user_domain) -[e IS authenticated]-> (c IS computer)
    COLUMNS ( u.user_domain AS user_domain )
  )
) t
LEFT JOIN user_baseline b ON b.user_domain = t.user_domain;

-- Step 4e: Count the stolen accounts among the top 100

SELECT COUNT(*)    AS top_users,
       SUM(stolen) AS stolen_in_top
FROM (
  SELECT stolen
  FROM user_deviations
  ORDER BY new_indirect DESC, new_direct DESC
  FETCH APPROX FIRST 100 ROWS ONLY
);

-- Step 5: Clean up (optional)

DROP TABLE IF EXISTS user_deviations;
DROP TABLE IF EXISTS user_baseline;
DROP TABLE IF EXISTS user_computers;
DROP TABLE IF EXISTS user_activity;
