# Introduction

## About This Workshop

Intruders hide in plain sight. The **Los Alamos National Laboratory (LANL)** provides a [public dataset](https://csr.lanl.gov/data/cyber1/) that records 58 days of activity on a corporate network with more than 1.6 billion events. Only 749 of them belong to known compromises.  
A graph connects accounts and computers, so the paths of an intruder stand out. You hunt for these paths using SQL in Oracle Autonomous AI Database and Linkurious Ogma to visualize the results.

<!-- PLACEHOLDER: replace images/workshop-journey.svg with the final graphic and update the alt text. -->
![Workshop journey in four steps: security events in tables, property graphs with accounts and computers as vertices, attack paths explored with Linkurious Ogma, and pattern matching and PageRank in Graph Studio](images/workshop-journey.svg " ")

Estimated Workshop Time: 1 hour

### Preview the Result

This short clip shows where the workshop leads: an Ogma view of the stolen credentials in the LANL data. Ogma groups the victim computers by the attacker identity that reached them and replays the logons on a timeline. The clip has no sound.

[](youtube:EOJ9ExnQCXk)

*Video: Stolen Credentials: How One Admin Account Opened Up the Network | Oracle Graph Cyber Security*

### Objectives

In this workshop, you follow this path:

| Lab | What You Do | Where |
| --- | --- | --- |
| About the Cyber Threat | Learn how intruders hide in regular network activity. | Reading only |
| Lab 0: Exploring the Dataset | Explore the LANL event tables with SQL. | Database Actions |
| Lab 1: Create the Cyber Threat Graphs | Create two SQL Property Graphs on top of the event tables. | SQL Worksheet |
| Lab 2: Visualize the Cyber Threat Graphs | Explore the attack paths interactively. | Linkurious Ogma in JupyterLab |
| Lab 3: Profile User Behavior | Measure when each account is active and on which computers it works, and find accounts that leave their routine. | SQL Worksheet |
| Lab 4: Analyze the Cyber Threat Graphs | Investigate three threat scenarios with graph pattern matching and PageRank. | Graph Studio |
{: title="Your path through the workshop"}

### Key Concepts

| Concept | What It Is |
| --- | --- |
| SQL Property Graph | A schema object that maps existing tables to vertices and edges. It stores only metadata, so graph queries always see the current table data. |
| SQL/PGQ and `GRAPH_TABLE` | The graph query syntax of the SQL:2023 standard. You match paths, such as account to computer to computer, inside a SQL statement. |
| Database Actions | The browser-based tool set of Autonomous AI Database. Its Launchpad opens tools such as SQL Developer Web and Graph Studio, with no client software to install. |
| SQL Developer Web | The SQL client in Database Actions. Its SQL Worksheet runs SQL statements and scripts in the browser. |
| Graph Studio | The graph tool of Autonomous AI Database. Its notebooks combine queries, graph algorithms, and visualizations. |
| Linkurious Ogma | A JavaScript library for interactive graph visualization. You use it from notebooks in JupyterLab. |
{: title="Key concepts"}

### What Is Already Set Up for You

Your LiveLabs sandbox reservation prepares everything before you start, so you spend your time on graphs, not on setup:

- An Oracle Autonomous AI Database 26ai. It provides its tools in the browser through Database Actions, including SQL Developer Web and Graph Studio.
- The database user `GRAPHUSER`, with the LANL tables loaded.
- A JupyterLab environment with a set of Jupyter notebooks.

You find all URLs and passwords under **View Login Info** on your reservation page.

### Prerequisites

This workshop assumes you have:

- A LiveLabs sandbox reservation for this workshop.
- Basic SQL skills.
- Optional: basic familiarity with JavaScript, to follow the Ogma code.

You may now **proceed to the next lab**.

## Learn More

- [Oracle Database Graph Developer's Guide for Property Graph](https://docs.oracle.com/en/database/oracle/property-graph/)
- [Oracle Graph product page](https://www.oracle.com/database/graph/)
- [LANL Comprehensive, Multi-Source Cyber-Security Events dataset](https://csr.lanl.gov/data/cyber1/)
- [Ogma integration with Oracle](https://doc.linkurious.com/ogma/5.3/tutorials/oracle)
- [Linkurious Ogma documentation](https://doc.linkurious.com/ogma/latest/)

## Acknowledgements

- **Author** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
- **Contributors** - Léo Nicolle (Linkurious), Hans Viehmann (Oracle AI Database Product Management), Ramu Murakami Gutierrez (Oracle AI Database Product Management), Kevin Lazarz (Oracle AI Database Product Management), Teodor Lavric (Oracle AI Database Product Management), Marco Antonio Luchian (Oracle AI Database Product Management)
- **Last Updated By/Date** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
