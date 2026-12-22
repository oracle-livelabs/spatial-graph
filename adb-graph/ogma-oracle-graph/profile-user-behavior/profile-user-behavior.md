# Profile User Behavior

## Introduction

An intruder with a stolen account lives in someone else's routine. The account logs on to other computers, often at other hours. To see that, you first need the routine. In this lab, you measure the usual behavior of each user account in the cyber graph. Then you look for accounts that leave their routine while the red team is active.

| Measure | What it captures | How you measure it |
| --- | --- | --- |
| Activity hours | When the account is active | The first and last hour with authentication events |
| Direct computers | The computers the account works from | The source computer of each event of the account |
| Indirect computers | The computers the account reaches from there | The destination computer of the same event, if it differs from the source computer |
{: title="The usual behavior of an account"}

> **Key idea:** Unusual behavior is a lead, not proof. You compare the leads with the red team labels to see how well they work.

Estimated Time: 25 minutes

### Objectives

In this lab, you will:

- Define a baseline period without red team activity.
- Store the active hours and the computers of each account in summary tables.
- Describe the usual behavior of the accounts.
- Find accounts that deviate from their baseline, and compare them with the red team labels.

> **Note:** Run the blocks one at a time. Paste a block into an empty worksheet and click **Run Script**. Check the result before you run the next block.

## About the Baseline

A baseline describes regular behavior, so it needs a period without red team activity. Your sandbox keeps the events around each red team event. It also keeps about 14 hours after the last red team event, as Lab 0 shows. These 14 hours are your baseline.

| Period | Time range | What it holds |
| --- | --- | --- |
| Red team period | `147285` to `2557047`, days 2 to 30 | The events from one hour before to one hour after each red team event |
| Baseline | `2557048` to `2608208`, day 30 at hour 14 to day 31 at hour 4 | The events after the last red team event |
{: title="The two periods in your sandbox"}

The time counter counts seconds, so one day has 86,400 seconds. Day 1 holds the times from `1` to `86399`. LANL does not say at which time of day the counter starts. Hour 0 is therefore the first hour of a counter day, not necessarily midnight.

The baseline covers one afternoon and one night. It shows when the accounts end their day, but not when they start it.

### Direct and Indirect Computers

Each `AUTH` event produces two edges in the cyber graph. Together, they tell you where an account works:

![The account U147@DOM1 links to the destination computer C586 over an auth_dst_authenticated edge. The source computer C625 links to C586 over an auth_connected edge of the same event. C625 is a direct computer of the account, and C586 an indirect computer.](images/direct-indirect-computers.svg " ")

- The `auth_dst_authenticated` edge links the account to the destination computer of the event.
- The `auth_connected` edge of the same event links the source computer to the destination computer. The condition `d.id = h.id` keeps both edges in one event.
- A **direct computer** is the source computer of an event: the account works from there.
- An **indirect computer** is the destination computer of the event, when it differs from the source computer: the account reaches it over the network.

The graph takes the account of an event from the destination side. In 98 percent of the events, including every red team event, the source and the destination account are the same.

## Task 1: Open a SQL Worksheet

1. On your reservation page, click **View Login Info**. Copy the **SQL Worksheet URL**, the database user `GRAPHUSER`, and its password.

2. Open the SQL Worksheet URL in a new browser tab and sign in as `GRAPHUSER`.

3. Prepare the session.

    Paste the block and click **Run Script**.

    ```sql
    ALTER SESSION FORCE PARALLEL QUERY;
    ALTER SESSION ENABLE PARALLEL DDL;
    ALTER SESSION ENABLE PARALLEL DML;
    ```

## Task 2: Define the Baseline

1. Find the last red team event.

    ```sql
    SELECT MAX(event_time)                           AS last_redteam_time,
           FLOOR(MAX(event_time) / 86400) + 1        AS day,
           FLOOR(MOD(MAX(event_time), 86400) / 3600) AS hour_of_day
    FROM GRAPH_TABLE ( lanl_ground_truth_graph
      MATCH (u IS user_domain) -[e IS authenticated]-> (c IS computer)
      COLUMNS ( e.time AS event_time )
    );
    ```

    The query reads the ground-truth graph, where each red team event is an `authenticated` edge from an account to a computer. The last red team event happens at time `2557047`, on day 30 at hour 14. The baseline starts right after it.

2. Measure the baseline period in the `AUTH` table.

    ```sql
    SELECT COUNT(*)                               AS events,
           MIN(time)                              AS first_time,
           MAX(time)                              AS last_time,
           ROUND((MAX(time) - 2557047) / 3600, 1) AS hours
    FROM auth
    WHERE time > 2557047;
    ```

    The baseline runs from day 30 at hour 14 to day 31 at hour 4: about 14.2 hours. The other queries in this lab use the time `2557047` to separate the two periods.

    The baseline holds 10,000,000 events, the 10 million events that the sandbox keeps after the last red team event.

## Task 3: Collect the Activity of Each Account

The next two blocks read all 113 million authentication events through the cyber graph. They store the results in two summary tables, so the later queries run fast. They match only user accounts, such as `U66@DOM1`. Computer accounts, such as `C625$@DOM1`, and system accounts, such as `SYSTEM`, stay out.

1. Store the active hours of each account.

    The table `USER_ACTIVITY` holds one row for each account, period, day, and hour with events. This block can take several minutes.

    ```sql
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
    ```

2. Store the direct and indirect computers of each account.

    The table `USER_COMPUTERS` holds one row for each account, computer, link type, and period. The graph query matches each event of an account once, with its source and destination computer. The block stores the source computer as a direct computer and the destination computer as an indirect computer. This block can take several minutes.

    ```sql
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
    ```

## Task 4: Describe the Usual Behavior

1. Count the active accounts per hour of the baseline.

    ```sql
    SELECT day, hour_of_day,
           COUNT(DISTINCT user_domain) AS active_users,
           SUM(events)                 AS events
    FROM user_activity
    WHERE period = 'BASELINE'
    GROUP BY day, hour_of_day
    ORDER BY day, hour_of_day;
    ```

    The query returns one row for each hour of the baseline. If the network follows a daily rhythm, the number of active accounts drops when people end their day.

    The number of active accounts peaks at 7,952 in hour 15 of day 30. It drops in hours 17 and 18 and then stays between 4,500 and 4,900 through the night. Hour 4 of day 31 holds only half an hour, because the baseline ends there.

    > **Key idea:** Many accounts are active around the clock. For them, the time of day says little about the person behind the account.

2. Store the baseline of each account.

    The table `USER_BASELINE` holds one row for each account that was active in the baseline. The row holds the first and last active hour, the active hours, and the direct and indirect computers.

    ```sql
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
    ```

3. Find when the accounts end their day.

    ```sql
    SELECT last_day, last_hour, COUNT(*) AS users
    FROM user_baseline
    GROUP BY last_day, last_hour
    ORDER BY last_day, last_hour;
    ```

    The result shows how many accounts end their day in each hour of the baseline.

    Of the 9,885 accounts with a baseline, 3,822 end their day between hour 14 and hour 18, most of them in hour 16. Another 5,001 accounts are still active in hour 3 or 4, when the baseline ends.

4. Summarize the usual number of computers.

    ```sql
    SELECT COUNT(*)                   AS users,
           MEDIAN(active_hours)       AS median_active_hours,
           MEDIAN(direct_computers)   AS median_direct,
           MAX(direct_computers)      AS max_direct,
           MEDIAN(indirect_computers) AS median_indirect,
           MAX(indirect_computers)    AS max_indirect
    FROM user_baseline;
    ```

    The median account is active in 8 of the 15 hours. It uses 6 direct and 8 indirect computers. The maximum is 95 direct and 127 indirect computers.

5. List the accounts with the most indirect computers.

    ```sql
    SELECT user_domain, first_day, first_hour, last_day, last_hour,
           active_hours, direct_computers, indirect_computers
    FROM user_baseline
    ORDER BY indirect_computers DESC, direct_computers DESC
    FETCH APPROX FIRST 100 ROWS ONLY;
    ```

    Some accounts reach many computers as part of their routine, for example administrators. A wide reach in the baseline is not a deviation.

    `U66@DOM1` leads by far, with 95 direct and 127 indirect computers. It is the account that the red team used most, as the red team diagram in Lab 0 shows. Other stolen accounts also appear in this list, such as `U737@DOM1`, `U748@DOM1`, and `U1480@DOM1`.

## Task 5: Find Deviations in the Red Team Period

Now you compare the red team period with the baseline. For each account, the next block counts:

| Column | What it counts |
| --- | --- |
| `NEW_DIRECT` | Direct computers in the red team period that the account did not use in the baseline |
| `NEW_INDIRECT` | Indirect computers in the red team period that the account did not reach in the baseline |
| `OFF_HOURS` | Hours in the red team period in which the account was active, although it was inactive in the same hour of the baseline |
| `OFF_HOURS_EVENTS` | The events in these hours |
| `STOLEN` | `1` if the account appears in the ground-truth graph, else `0` |
{: title="Deviation measures of the table USER_DEVIATIONS"}

`OFF_HOURS` only looks at the hours that the baseline covers, from hour 14 to hour 4. The other hours have no baseline to compare with.

1. Compare the red team period with the baseline.

    ```sql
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
    ```

2. Rank the accounts by new computers.

    The ranking uses no labels. The column `STOLEN` shows how many of the top accounts the red team actually used.

    ```sql
    SELECT user_domain, direct_computers, indirect_computers,
           new_direct, new_indirect, off_hours, off_hours_events, stolen
    FROM user_deviations
    ORDER BY new_indirect DESC, new_direct DESC
    FETCH APPROX FIRST 100 ROWS ONLY;
    ```

    Five of the top ten accounts are stolen accounts, among them `U66@DOM1`, `U3635@DOM1`, and `U1723@DOM1`. The top three accounts are not stolen. `U6836@C15244` adds 2,346 new direct and 6,353 new indirect computers, `U1718@` adds 931 and 2,293, and `U7998@DOM1` adds 207 and 523. The first two names show quirks of the data: `U6836@C15244` is a local account of the computer `C15244`, and `U1718@` has no domain.

3. Compare the stolen accounts with all other accounts.

    ```sql
    SELECT stolen,
           COUNT(*)                 AS users,
           MEDIAN(new_direct)       AS median_new_direct,
           MEDIAN(new_indirect)     AS median_new_indirect,
           MEDIAN(off_hours_events) AS median_off_hours_events
    FROM user_deviations
    GROUP BY stolen
    ORDER BY stolen DESC;
    ```

    The median stolen account uses 17.5 new direct and 16 new indirect computers in the red team period. The median of all other accounts is 7 for both. Off-hours activity does not separate the groups: the medians are 0.5 and 2 events.

4. Count the stolen accounts with a baseline.

    ```sql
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
    ```

    The comparison only works for accounts that were active in the baseline. The query takes the stolen accounts from the ground-truth graph and shows how many of them have a baseline.

    90 of the 104 stolen accounts have a baseline. The other 14 were not active after the last red team event, so this lab cannot judge them.

5. Count the stolen accounts among the top 100 of the ranking.

    ```sql
    SELECT COUNT(*)    AS top_users,
           SUM(stolen) AS stolen_in_top
    FROM (
      SELECT stolen
      FROM user_deviations
      ORDER BY new_indirect DESC, new_direct DESC
      FETCH APPROX FIRST 100 ROWS ONLY
    );
    ```

    30 of the top 100 accounts are stolen accounts. Among all 9,885 accounts with a baseline, only 90 are stolen, less than 1 percent. The ranking uses no labels, yet it finds stolen accounts about 33 times more often than a random pick.

### Findings

**Finding 1: Two Rhythms in the Baseline.** About 3,800 accounts end their day in the afternoon, most of them in hour 16. About 5,000 accounts stay active until the baseline ends. For accounts that run around the clock, the time of day reveals little.

**Finding 2: The Red Team Used Accounts with Wide Reach.** `U66@DOM1`, the account that the red team used most, has the widest reach in the baseline: 95 direct and 127 indirect computers. Other stolen accounts, such as `U737@DOM1` and `U748@DOM1`, also rank among the 100 accounts with the most indirect computers. An intruder gains most from an account that already reaches many computers.

**Finding 3: New Computers Point to Stolen Accounts.** In the red team period, stolen accounts use more than twice as many new computers as other accounts: a median of 17.5 against 7 new direct computers, and 16 against 7 new indirect computers. The ranking by new indirect computers puts 30 stolen accounts into its top 100.

**Finding 4: Off-Hours Activity Does Not Help Here.** Half of the stolen accounts show no off-hours activity at all, and their median is lower than that of other accounts. The baseline covers only one afternoon and one night, and many stolen accounts were active in all of its hours. A baseline of several full days would test the time of day properly.

**Finding 5: Data Quirks Lead the Ranking.** The top three accounts are not stolen. `U6836@C15244` is a local account of one computer, and `U1718@` has no domain. A real analysis reviews such accounts separately, together with the accounts that have no baseline. 14 of the 104 stolen accounts fall into that group.

## Task 6: Clean Up (Optional)

1. Drop the summary tables.

    The next lab does not use these tables. Keep them if you want to explore further.

    ```sql
    DROP TABLE IF EXISTS user_deviations;
    DROP TABLE IF EXISTS user_baseline;
    DROP TABLE IF EXISTS user_computers;
    DROP TABLE IF EXISTS user_activity;
    ```

You can also download the complete script: [profile-user-behavior.sql](files/profile-user-behavior.sql?download=1).

You may now **proceed to the next lab**.

## Learn More

- [GRAPH_TABLE Operator](https://docs.oracle.com/en/database/oracle/oracle-database/26/sqlrf/graph_table-operator.html)
- [Oracle Database Graph Developer's Guide for Property Graph](https://docs.oracle.com/en/database/oracle/property-graph/)
- [LANL Comprehensive, Multi-Source Cyber-Security Events dataset](https://csr.lanl.gov/data/cyber1/)

## Acknowledgements

- **Author** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
- **Contributors** - Léo Nicolle (Linkurious), Hans Viehmann (Oracle AI Database Product Management), Ramu Murakami Gutierrez (Oracle AI Database Product Management), Kevin Lazarz (Oracle AI Database Product Management), Teodor Lavric (Oracle AI Database Product Management), Marco Antonio Luchian (Oracle AI Database Product Management)
- **Last Updated By/Date** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
