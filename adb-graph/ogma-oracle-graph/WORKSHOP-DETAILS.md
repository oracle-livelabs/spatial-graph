# Workshop Details

## Introduction

Reusable text for the LiveLabs Workshop Management System (WMS). Keep it aligned with `workshops/sandbox/manifest.json`.

* **WMS ID** - 12172
* **Branch** - `WMS_ID_12172`
* **Workshop folder** - `adb-graph/ogma-oracle-graph`
* **Environment** - LiveLabs Sandbox (green button) with Oracle Autonomous AI Database 26ai and JupyterLab, built from an image that the LiveLabs team provides
* **Sandbox instructions** - `workshops/sandbox/index.html`. Link this page in WMS so that learners see **Preview Sandbox Instructions** when they click **Start**.
* **Help alias** - livelabs-help-db_us@oracle.com (as in the manifest)

### Objectives

- Provide the title, the descriptions, the outline, the prerequisites, and the time for the workshop details in WMS.
- List the open items before publication.

Estimated Time: 2 hours

## Title

From Security Events to Attack Paths: Graph-powered Cyber Threat Hunting using Oracle Property Graph and Linkurious Ogma

## Short Description

Connect 58 days of real network security events into SQL property graphs in Oracle Autonomous AI Database, follow an intruder's path with Linkurious Ogma, and analyze the attack in Graph Studio.

## Long Description

An intruder who uses a valid employee account is hard to spot. Every logon succeeds, and each step alone can look legitimate. Only the way the steps connect gives the intruder away.

In this workshop, you investigate real network activity that Los Alamos National Laboratory (LANL) published: authentication, process, network flow, and DNS events, plus known compromise events from an authorized security exercise. You create SQL property graphs on top of the event tables, visualize the attack paths with Linkurious Ogma in JupyterLab, profile the usual behavior of each account, and analyze the attack paths with Graph Studio notebooks. Everything runs in a ready-to-use LiveLabs Sandbox.

## Workshop Outline

1. Introduction
2. About the Cyber Threat
3. Lab 0: Exploring the Dataset
4. Lab 1: Create the Cyber Threat Graphs
5. Lab 2: Visualize the Cyber Threat Graphs
6. Lab 3: Profile User Behavior
7. Lab 4: Analyze the Cyber Threat Graphs using SQL
8. Optional: Check Your Understanding
9. Need Help?

## Workshop Prerequisites

* An Oracle account to sign in to LiveLabs
* Basic SQL skills
* Optional: basic familiarity with JavaScript

## Time per Lab

2 hours in total (About the Cyber Threat: 7 min, Lab 0: 15 min, Lab 1: 10 min, Lab 2: 15 min, Lab 3: 25 min, Lab 4: 45 min, optional quiz: 5 min). Lab 4 includes about 20 minutes of long-running queries.

## Open Items Before Publication

* Fields shown under **View Login Info** in the sandbox reservation (Database Actions URL, `GRAPHUSER` password, JupyterLab URL).
* Content of Lab 2 (Ogma notebooks in JupyterLab) and Lab 4 (Graph Studio notebooks).
* Results and findings of Lab 3 (Profile User Behavior): filled in from the test run on 2026-12-22.
* Screenshots for each lab, saved as lowercase, dash-separated files in each lab's `images/` folder.
* Help alias: confirm `livelabs-help-db_us@oracle.com` or `livelabs-help-sg_us@oracle.com`.
* Ogma license terms for the sandbox.

## Acknowledgements

- **Author** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
- **Contributors** - Léo Nicolle (Linkurious), Hans Viehmann (Oracle AI Database Product Management), Kevin Lazarz (Oracle AI Database Product Management), Teodor Lavric (Oracle AI Database Product Management), Marco Antonio Luchian (Oracle AI Database Product Management)
- **Last Updated By/Date** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
