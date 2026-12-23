# Analyze the Cyber Threat Graphs using SQL

## Introduction

In **Lab 2: Visualize the Cyber Threat Graphs**, you saw the attack paths. Now you measure them. In this lab, you investigate one red team campaign in the LANL data with three Graph Studio notebooks. Each notebook covers one cyber threat scenario and looks at the campaign from a different angle:

| Scenario | Notebook | Question |
| --- | --- | --- |
| 1: Credential Theft | `13-cyber-threat-scenario-credential-theft.dsnb` | Whose credentials were stolen, and from which computer were they used? |
| 2: Lateral Pivot | `14-cyber-threat-scenario-lateral-pivot.dsnb` | Which computer did the attacker reuse as a beachhead, and how far did it reach? |
| 3: Credential Hopping | `15-cyber-threat-scenario-credential-hopping.dsnb` | Where did the attacker move next, hop after hop, and with which accounts? |
{: title="Three scenarios, three notebooks"}

The notebooks combine two graph techniques:

- **Graph pattern matching.** SQL queries with the `GRAPH_TABLE` operator match paths in the property graphs from Lab 1. For example, the pattern `(u IS user_domain) -[e IS auth_dst_authenticated]-> (v IS computer) <-[h IS auth_connected]- (c IS computer)` with `e.id = h.id` links each account to the computer that used its credentials.
- **Graph algorithms.** The `DBMS_OGA.PAGERANK` function computes how central each computer is in the network. The notebooks use the scores to judge the impact of a compromise.

> **Key idea:** Each notebook compares its results with the known compromise events in the ground-truth graph. That comparison shows how many known compromises a pattern catches and which unlabeled computers deserve a closer look.

Estimated Time: 45 minutes

### Objectives

In this lab, you will:

- Import three Graph Studio notebooks.
- Detect stolen credentials that someone uses again and again from a foreign computer.
- Trace a beachhead computer and its reach across the network.
- Follow time-ordered attack paths from one compromised computer to the next.
- Rank computers by their importance with PageRank.

### Prerequisites

This lab assumes you have:

- Completed **Lab 1: Create the Cyber Threat Graphs**. The notebooks query `LANL_CYBER_GRAPH` and `LANL_GROUND_TRUTH_GRAPH`.

Some queries run for several minutes:

| Notebook | Long-running step | Run time |
| --- | --- | --- |
| Credential Theft | Step 6a computes PageRank for every computer and stores the scores. | About 14 minutes |
| Lateral Pivot | Step 5 follows the connections of `C17693` over two hops. | About 6 minutes |
{: title="Long-running steps"}

> **Note:** Run the notebooks in the order 13, 14, 15. The first notebook stores the PageRank scores in a table, and the next two notebooks reuse it.

## Task 1: Download the Notebooks

1. Download the three notebook files to your computer:

    - [13-cyber-threat-scenario-credential-theft.dsnb](files/13-cyber-threat-scenario-credential-theft.dsnb?download=1)
    - [14-cyber-threat-scenario-lateral-pivot.dsnb](files/14-cyber-threat-scenario-lateral-pivot.dsnb?download=1)
    - [15-cyber-threat-scenario-credential-hopping.dsnb](files/15-cyber-threat-scenario-credential-hopping.dsnb?download=1)

    A `.dsnb` file is a Graph Studio notebook in its native file format.

## Task 2: Open Graph Studio

1. On your workshop reservation page, click **View Login Info**.

    Copy the **Graph Studio URL**, the database user `GRAPHUSER`, and its password.

2. Open the Graph Studio URL in a new browser tab and sign in as `GRAPHUSER`.

    Graph Studio opens.

## Task 3: Import the Notebooks

1. In Graph Studio, open the **Notebooks** from the navigation menu.

    ![Graph Studio navigation menu, with Notebooks under Graph Tools highlighted](images/graphstudio-navigation-notebooks.png "")

2. Click **Import** in the top right corner of the page.

    ![Notebooks page, with the Import button in the top right corner highlighted](images/graphstudio-notebooks-import.png "")

    The **Import notebook(s)** window opens.

    ![Import notebook(s) dialog, with the empty Drag and Drop area highlighted](images/graphstudio-notebooks-import-dialog.png "")

3. Drag the three `.dsnb` files into the **Drag and Drop** section, or click it and select the files. Then click on **Import**.

    ![Import notebook(s) dialog listing the three selected notebook files, with the file list and the Import button highlighted](images/graphstudio-notebooks-import-drag-and-drop.png "")

4. Open a notebook by clicking its name.

    You will find the imported notebooks in a newly created folder structure, **Notebooks** > **LL** > **12172**. Navigate into the folder structure to find the notebooks.

    ![Notebooks page in the folder LL > 12172, with the breadcrumb and the three imported notebooks Credential Hopping, Credential Theft, and Lateral Pivot highlighted](images/graphstudio-imported-notebooks.png "")

    When you open a notebook the first time, Graph Studio creates a compute environment and automatically attaches the notebook to it.

    ![Compute Environment panel, with the status ATTACHING highlighted while Graph Studio attaches the notebook](images/graphstudio-compute-environment.png "")

    You can run the notebook paragraphs as soon as the compute environment is available. The dialog automatically closes then.

    ![Graph Studio header, with the green ATTACHED status in the top right corner highlighted](images/graphstudio-compute-environment-attached.png "")

## Task 4: Detect Credential Theft

A legitimate account's credentials are stolen or shared. Someone then uses them again and again from a computer outside the account's normal routine, often for days or weeks. This notebook searches the authentication events for that persistence pattern.

1. Open the **Credential Theft** notebook.

    The diagram shows the analysis flow.

    ![Analysis flow of the Credential Theft notebook, from session settings through shape verification, baseline, persistence detection, precision check, evidence trail, and PageRank ranking to clean up](images/13-credential-theft-analysis-flow.svg " ")

2. Run the paragraphs one at a time from the top.

    Read each Markdown paragraph before you run the SQL paragraph that follows it. All Markdown paragraphs do not show their code before running them the first time. They appear to be empty. To run a paragraph, simply click on the **Run paragraph** icon (arrow) in the upper-right part of the paragraph.

    ![Toolbar of a Markdown paragraph that has not run yet, with the Run paragraph arrow and the code view icon highlighted](images/graphstudio-notebooks-run-markdown-paragraph.png "")

    After that you will see the contents of the Markdown paragraphs.

    ![Credential Theft notebook after the first two Markdown paragraphs ran, with the scenario title and the narrative highlighted](images/graphstudio-notebooks-display-markdown-paragraph.png "")

    The first SQL paragraph switches your session to the `HIGH` service, which gives the queries more parallel processing power.

    ![SQL paragraph, with the PL/SQL block that calls CS_SESSION.SWITCH_SERVICE('HIGH') highlighted and the message PL/SQL procedure successfully completed below it](images/graphstudio-notebooks-set-resource-profile.png "")

    The next paragraph shows the service in use.

    ![SQL paragraph, with the query of the service name highlighted and its result highlighted: a service name that ends with _high](images/graphstudio-notebooks-user-context.png "")

3. Run Steps 1 to 5.

    They follow the analysis flow in the diagram:

    - **Step 1** shows how confirmed compromises look from the view of the stolen identity. Each compromised account was used from at most two source computers. 23 of the 104 accounts were used over two weeks or more.
    - **Step 2** counts the computers that each account uses, as a baseline.
    - **Step 3** compares two ways to detect persistence. Step 3b uses an absolute band of 50 to 5,000 events over at least one day. It finds all three confirmed account-computer pairs.
    - **Step 4** checks the precision: 72,092 pairs match the band, and 3 of them are confirmed.
    - **Step 5** collects the authentications, processes, and network flows of one candidate as evidence.

4. Run Step 6a.

    It computes **PageRank** for every computer and stores the scores in the table `COMPUTER_PAGERANK`.

    > **Note:** This statement can run for more than 10 minutes.

    ![A steaming cup of coffee](images/coffee-break.svg " ")

    **Time for a short break.** Grab a coffee or tea, rest your eyes, and step away from your desk. The scores are ready when you come back.

5. Run Step 6b.

    It ranks all candidates: confirmed pairs first, then computers that few candidates share, then high PageRank.

6. Run the **Clean Up** paragraph.

    It keeps its `DROP TABLE` statement as a comment, so the next two notebooks can reuse the PageRank scores.

### Findings

**Finding 1: The Stolen Identity Persists on a Foreign Computer.** Each stolen credential was used from at most two source computers. 23 of the 104 stolen accounts were used over two weeks or more. The detection therefore looks for persistence, not for bursts. The fan-out happens one hop further, from the source computer to its destinations: `C17693` alone reached 296 computers. Scenario 2 analyzes that host-to-host view.

**Finding 2: Compromises Do Not Stand Out.** On event volume, the confirmed pairs sit in the unremarkable middle of the band, with 215 to 561 events. On target importance, they rank low. Their PageRank scores are 47 to 79 times lower than that of the highest-ranked unlabeled candidate, and in Step 6b at least 97 unlabeled candidates with the same fan-in score higher. Sorting candidates by "most events" or "most important computer" points away from them. Scenario 2 shows the same pattern for host-to-host connectivity.

**Finding 3: Real Signal, Huge Haystack.** 72,092 candidate pairs match the persistence pattern, and 3 of them are confirmed. Shared computers, such as the file server `C2651` in Step 5e, carry many of these persistent relationships without any sign of compromise. The three confirmed cases also differ: only `C17693` is a major pivot point, with 296 victims. `C19932` and `C22409` stay small, contained footholds. The full picture emerges when you combine both scenarios.

## Task 5: Trace the Lateral Pivot

An attacker who gains access to one computer can reuse it as a beachhead to reach many others. This notebook profiles the beachhead shape in the ground truth. It then searches the authentication events for computers with the same shape.

1. Open the **Lateral Pivot** notebook and run the paragraphs one at a time from the top.

    The diagram shows the analysis flow.

    ![Analysis flow of the Lateral Pivot notebook, from session settings through beachhead shape verification, burst generalization, candidate isolation, the identity behind the beachhead, multi-hop reach, and PageRank ranking to clean up](images/14-lateral-pivot-analysis-flow.svg " ")

2. Run Steps 1 to 4:

    - **Step 1** profiles the four staging hosts in the ground truth. Only `C17693` fits the shape "one beachhead, many victims": 296 victims over about 28 days.
    - **Step 2** searches for computers that connect to 5 or more computers within one hour.
    - **Step 3** removes the known staging hosts and isolates new candidates. Step 3a shows that neither burst size nor overall fan-out sets the staging hosts apart.
    - **Step 4** finds the accounts behind `C17693` around its busiest hour: 42 accounts, all in NTLM network logons, the pattern that pass-the-hash attacks produce.

3. Run Step 5.

    It follows the connections of `C17693` over one and two hops and runs for about 6 minutes. `C17693` reaches 525 computers in one hop and 7,754 computers within two hops.

4. Run Step 6a.

    The table `COMPUTER_PAGERANK` already exists from the previous notebook, so the statement returns at once.

5. Run Step 6b.

    It ranks `C17693` and the computers it reaches by PageRank. The top rows are the most central computers of the network, such as `C586`, `C612`, and `C529`.

    > **Note:** Row 13 of the result shows a computer named `TGT`. `TGT` is not a host but the name of a Kerberos ticket request. The value appears as a computer name in the `AUTH` data, a quirk of the source data. Ignore this row.

6. Run the **Clean Up** paragraph.

    As in the first notebook, the PageRank table stays in place.

### Findings

**Finding 1: Same Campaign, Two Angles.** The staging hosts `C17693`, `C19932`, and `C22409` are the same computers that Scenario 1 found as source computers of stolen credentials. Both scenarios describe one connected campaign: by identity (whose credentials were reused) and by host (which computer became a pivot point). The fourth staging host, `C18025`, reached a single victim in three events within minutes.

**Finding 2: Two Attack Shapes Under One Label.** Only `C17693` fits the shape "beachhead reused to reach many victims": 296 victims, with 30 of 73 active hours at 5 or more victims. `C19932` (8 victims) and `C22409` (3 victims) stay at 1 or 2 confirmed victims per hour, although they connect to up to 17 computers in an hour. They show Scenario 1's persistence shape under a Scenario 2 label.

**Finding 3: Host Fan-Out Does Not Separate Attackers from Normal Activity.** 867,238 host-hours connect to 5 or more computers. The busiest hour of `C17693` ranks 350 by burst size, and the busiest hours of `C19932` and `C22409` rank 6,512. Neither burst size nor overall fan-out isolates the staging hosts. Host connectivity needs the identity view of Scenario 1 to find them.

**Finding 4: The Pivot Uses NTLM Network Logons and Reaches the Core.** Around its busiest hour, `C17693` used the credentials of 42 accounts, all in NTLM network logons. Within two hops, it reaches 7,754 computers, including the most central computers of the network.

## Task 6: Follow the Credential Hopping Chains

An attacker on a compromised computer can collect the credentials of accounts that logged on to it. The attacker then uses them to move on to the next computer, hop after hop. This notebook follows such time-ordered paths. Its pattern joins two authentication hops at a middle computer, and the second hop must start after the first one.

1. Open the **Credential Hopping** notebook and run the paragraphs one at a time from the top.

    The diagram shows the analysis flow.

    ![Analysis flow of the Credential Hopping notebook, from session settings through the chain check, onward hops, credential origin, time-respecting reach, chain generalization, and PageRank ranking to clean up](images/15-credential-hopping-analysis-flow.svg " ")

2. Run Steps 1 to 4:

    - **Step 1** checks whether a labeled victim ever became the source of a later labeled compromise. The query returns no rows: the red team labels stop at the first hop.
    - **Step 2** finds the computers that each victim reaches within one hour after its compromise. It separates hops with the same account from hops with another account.
    - **Step 3** checks whether the accounts of these onward hops logged on to the victim before the compromise. Step 3a counts the computers that a victim contacts for the first time.
    - **Step 4** summarizes the onward hops per staging host. With time ordering, the victims of `C17693` reach 155 computers. Without it, the previous notebook found 7,754.

3. Run Steps 5a to 5c.

    Step 5a searches the full cyber graph for relay hosts: computers that receive an NTLM network logon with one account and pass on with another account within the same hour. It stores the chains in the table `CREDENTIAL_HOP_CHAINS`. Steps 5b and 5c rank the relay hosts. The search uses no labels, yet 33 of its 132 relay hosts are confirmed victims.

4. Run Steps 6a and 6b.

    Step 6a reuses the PageRank table. Step 6b ranks the computers at the end of the chains. Again, the most central computers of the network lead the list.

5. Run the **Clean Up** paragraph.

    It drops the tables `CREDENTIAL_HOP_CHAINS` and `COMPUTER_PAGERANK`.

### Findings

**Finding 1: The Labels Stop at the First Hop.** The red team labels contain no chains: every labeled compromise starts at a staging host (Step 1). The victims still move on. 149 victims of `C17693` connect onward within an hour after their compromise and reach 111 computers with another account (Step 4). This onward movement carries no label.

**Finding 2: Time Ordering Turns Reach into a Reviewable List.** Without time ordering, `C17693` reaches 7,754 computers within two hops (Scenario 2). With time ordering, its victims reach 155 computers in the hour after their compromise. An analyst can review that list.

**Finding 3: Two Credential Origins.** Most accounts of the onward hops had logged on to the victim days before the compromise, so their credentials were there to collect (Step 3). On `C1567`, 17 accounts appear only after the compromise and are used within the hour: the attacker brought them along.

**Finding 4: Relay Hosts Find Confirmed Victims Without Labels.** The chain search in Step 5 uses no labels, yet 33 of its 132 relay hosts are confirmed victims, including 4 of the top 5 (Step 5c). The ranking by account switches favors servers that many accounts log on to. `C4313` is the strongest unlabeled candidate.

**Finding 5: The Chains End at the Core.** The computers with the highest PageRank at the end of the chains are the central computers of the network, and four of them follow a chain with a confirmed incoming hop (Step 6b).

## Task 7: Review the Conclusions

The three notebooks describe one campaign from three angles.

1. Review the diagram, which summarizes the conclusions of the three notebooks.

    ![Conclusions of the three scenarios: the reconstructed attack path from stolen credentials through the beachhead and onward hops to the core computers, the key numbers, what does and does not isolate the attacker, and candidates for review](images/cyber-threat-scenarios-conclusions.svg " ")

2. Compare the results of the three notebooks with the conclusions:

    - **One campaign, three views.** The computers `C17693`, `C19932`, and `C22409` appear in all three scenarios: as the source computers of stolen credentials, as staging hosts, and as the starting points of the chains.
    - **The labels cover only part of the attack.** The red team labels stop at the first hop, but the victims move on. Treat the labels as a lower bound.
    - **Volume and centrality alone do not find the attacker.** Rankings by event count, burst size, or PageRank put busy, central computers first.
    - **Specific patterns work.** Patterns that combine structure, identity, and time produce short candidate lists, for example the persistence band and the time-ordered chains.
    - **PageRank measures impact, not guilt.** The pivot and the chains end at the most central computers. PageRank shows what a compromise puts at risk.

    The unlabeled candidates, such as the relay host `C4313`, are starting points for an analyst, not proven compromises.

## Task 8: Take It Further (Optional)

These challenges are optional. Each one takes a few minutes and builds on what you just ran.

1. **Look at the strongest new candidate.** The relay host `C4313` is the strongest unlabeled candidate from the Credential Hopping notebook. In JupyterLab, open `04-expand.ipynb` from Lab 2, change the seed list to `SEED_HOSTS = ['C4313']`, and run the notebook again. Click `C4313` to load its direct neighbors: the accounts that log on to it and the computers it connects to.

2. **Change the persistence band.** In the Credential Theft notebook, change `BETWEEN 50 AND 5000` in Step 4a, for example to `BETWEEN 100 AND 2000`, and run the step again. How many candidates remain, and does the band still catch the three confirmed pairs?

3. **Shorten the time window.** In the Credential Hopping notebook, change `h1.time + 3600` to `h1.time + 1800` in Step 2, and run the step again. Which victims still move on within 30 minutes?

4. **Find more ideas.** The Lateral Pivot and Credential Hopping notebooks end with a section **Ideas for Further Analysis**, for example a third hop for the chains.

> **Note:** You do not need to clean up. The Credential Hopping notebook drops the tables that the notebooks create. LiveLabs removes the sandbox, including your imported notebooks, when your reservation ends.

## What You Accomplished

In this workshop, you:

- Turned 58 days of LANL security events into two SQL property graphs.
- Explored the attack paths visually with Linkurious Ogma.
- Detected credential theft, a lateral pivot, and credential hopping chains with graph pattern matching in SQL.
- Ranked the impact of the compromises with PageRank.

You have completed the analysis part of the workshop. Congratulations! To check what you learned, you may now **proceed to the next lab**, an optional quiz.

## Learn More

- [Work with Notebooks in Graph Studio](https://docs.oracle.com/en/cloud/paas/autonomous-database/csgru/work-notebooks-graph-studio.html)
- [Import a Notebook](https://docs.oracle.com/en/cloud/paas/autonomous-database/csgru/import-notebook.html)
- [Access Graph Studio Using Database Actions](https://docs.oracle.com/en/cloud/paas/autonomous-database/csgru/access-graph-studio-using-database-actions.html)
- [Oracle Database Graph Developer's Guide for Property Graph](https://docs.oracle.com/en/database/oracle/property-graph/)
- [GRAPH_TABLE Operator](https://docs.oracle.com/en/database/oracle/oracle-database/26/sqlrf/graph_table-operator.html)
- [Running Graph Algorithm Functions in SQL Graph Queries](https://docs.oracle.com/en/database/oracle/property-graph/26.1/spgdg/running-graph-algorithm-functions-sql-graph-queries.html)
- [DBMS_OGA package reference](https://docs.oracle.com/en/database/oracle/oracle-database/26/arpls/dbms_oga1.html)

## Acknowledgements

- **Author** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
- **Contributors** - Léo Nicolle (Linkurious), Hans Viehmann (Oracle AI Database Product Management), Kevin Lazarz (Oracle AI Database Product Management), Teodor Lavric (Oracle AI Database Product Management), Marco Antonio Luchian (Oracle AI Database Product Management)
- **Last Updated By/Date** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
