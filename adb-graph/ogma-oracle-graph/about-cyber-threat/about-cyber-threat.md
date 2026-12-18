# About the Cyber Threat

## Introduction

An intruder with a valid password does not break in. They log in, and every step looks like regular work. This lab shows why such an intruder is hard to spot, which records capture network activity, and what regular activity looks like. You do not run any steps in this lab.

Estimated Time: 5 minutes

### Objectives

In this lab, you will:

- Learn why an intruder with a valid account is hard to spot.
- Learn which sources record activity on the network.
- Learn what regular activity looks like, so you can spot activity that breaks the pattern.

## The Challenge

Imagine that you are responsible for network security in your company. Your managers want you to spot intruders: people who access systems they should not use. Your network already records activity. A login record, for example, tells you which account accessed which computer, at what time, and whether the attempt succeeded.

![Corporate network with desktops, laptops, servers, and databases linked through switches, with event traffic flowing between them](images/network-haystack.png "Finding a needle in the haystack")

*Finding a needle in the haystack*

The hard case is an intruder who uses a valid employee account:

| What the intruder does | What the records show | Suspicious on its own? |
| --- | --- | --- |
| Logs on with a valid account | A successful login | No |
| Accesses another computer | A logon from the first computer to the second | No |
| Later accesses a server | Another successful logon | No |
| Moves through all three in sequence | A chain of logons that does not fit the account | Yes, but only when you see the connections |
{: title="Why a valid account is hard to spot"}

> **Key idea:** Each action alone can be legitimate. To decide, you need to see how the actions connect and whether the sequence fits the account. A graph makes these connections explicit.

## The Data

In this workshop, you investigate real network activity that Los Alamos National Laboratory (LANL) published:

| Fact | Value |
| --- | --- |
| Publisher | Los Alamos National Laboratory (LANL), 2015 |
| Period | 58 consecutive days |
| Network | The LANL internal corporate network |
| Reference points | Compromise events from an authorized security exercise, to check your findings |
{: title="The LANL dataset at a glance"}

The records come from five sources:

| Source | Captured events | Details |
| --- | --- | --- |
| Windows desktops and servers | Authentication events | Account, computer, logon type, and outcome |
| Active Directory domain controllers | Domain authentication and Kerberos ticket events | Accounts, computers, method, and outcome |
| Windows desktops and servers | Process start and stop events | Process, computer, account, and time |
| Routers | Network flow records | Computers, ports, protocol, and traffic volume |
| DNS servers | DNS lookup events | Requesting computer, resolved computer, and time |
{: title="Five sources of network activity"}

## What Regular Activity Looks Like

Consider a regular user who opens a file share:

1. The user logs on at the workstation.
2. The workstation gets Kerberos tickets from a domain controller.
3. The workstation resolves the file server name through DNS.
4. The workstation opens an SMB session on TCP port 445.

Four of the five sources record a trace of this activity. As a graph, the activity connects a user, the workstation, a process, a domain controller, and the file server. Edges represent the logon, the ticket requests, the process start and end, the DNS lookup, and the network flows.

The pattern looks regular for these reasons:

| Sign | What you see |
| --- | --- |
| Own workstation | The user works from their own workstation. |
| Tickets first | Tickets come from a domain controller first. |
| Expected order | The DNS lookup, the network flow, and the logon happen in the expected order, seconds apart. |
| Stable servers | The user accesses a small, stable set of servers, day after day. |
| One story | All four sources tell one consistent story about the same IDs. |
{: title="Signs of regular activity"}

The path of an intruder breaks patterns like these. In this workshop, you connect the records with Oracle Property Graph, explore them visually with Linkurious Ogma, and analyze them in Graph Studio. You follow the trail and decide which activity needs a closer look.

You may now **proceed to the next lab**.

## Learn More

- [LANL Comprehensive, Multi-Source Cyber-Security Events dataset](https://csr.lanl.gov/data/cyber1/)

## Acknowledgements

- **Author** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
- **Contributors** - Léo Nicolle (Linkurious), Hans Viehmann (Oracle AI Database Product Management), Ramu Murakami Gutierrez (Oracle AI Database Product Management), Kevin Lazarz (Oracle AI Database Product Management), Teodor Lavric (Oracle AI Database Product Management), Marco Antonio Luchian (Oracle AI Database Product Management)
- **Last Updated By/Date** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
