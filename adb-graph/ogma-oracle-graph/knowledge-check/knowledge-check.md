# Check Your Understanding

```quiz-config
passing: 75
badge: images/badge.png
```

## Introduction

This optional lab checks what you learned in this workshop. You answer ten questions about the cyber threat, the LANL data, the graphs, the user behavior profile, and the three threat scenarios. You pass with 75 percent or more correct answers.

Estimated Time: 5 minutes

### Objectives

In this lab, you will:

- Review the key ideas of the workshop.
- Check your answers against the explanations.

## Task 1: Answer the Questions

1. Answer each question, and then click **Check Answer**. The explanation tells you why the answer is right. Click **Try Again** to change a wrong answer.

    ```quiz score
    Q: Why is an intruder who uses a valid employee account hard to spot?
    - Their logins fail, and failed logins are not recorded.
    * Each action alone can look legitimate, so only the way the actions connect gives the intruder away.
    - They only use computers that the network does not record.
    - They delete the authentication events after each logon.
    > A valid account produces successful logons that look like regular work. To decide, you need to see how the actions connect and whether the sequence fits the account. A graph makes these connections explicit.

    Q: What does a SQL property graph store?
    - A copy of the table data in a separate graph format.
    - An in-memory snapshot of the tables that you refresh manually.
    * Only metadata that defines how table rows form vertices and edges.
    > A property graph does not copy any data. It defines how table rows form vertices and edges, so you query the tables themselves as a graph.

    Q: An authentication event uses NTLM in a network logon. What does that tell you?
    - It proves a pass-the-hash attack.
    - It proves that the account is a service account.
    * On its own, nothing. The pattern does: one source computer, many accounts, and many new targets in a short time.
    > Legitimate software uses NTLM every day, and a single malicious event looks like a legitimate one. The difference lies in the pattern, and a graph shows this pattern directly.

    Q: In the Ogma notebook that expands the graph, how do you grow the visualization?
    - You load the entire cyber graph at once.
    * You click a node to fetch its direct neighbors from the database and add them to the graph.
    - You rerun the notebook with a larger row limit.
    > The expand notebook starts with the computers that the attackers used. Each click adds the direct neighbors of a node, so the graph grows only where you look.

    Q: In the user behavior profile, what is an indirect computer of an account?
    - The computer that the account works from.
    * The destination computer of an event of the account, when it differs from the source computer.
    - A computer that two different accounts log on to.
    - A computer that the account used only during the night.
    > The source computer of an event is a direct computer: the account works from there. The destination computer is an indirect computer: the account reaches it over the network.

    Q: Which signal pointed to the stolen accounts best in the user behavior profile?
    - Activity outside the usual hours of the account.
    - The total number of events of the account.
    * The number of new computers compared with the baseline of the account.
    > In the red team period, stolen accounts used more than twice as many new computers as other accounts. The ranking by new indirect computers uses no labels, yet 30 of its top 100 accounts are stolen. Off-hours activity did not help, because the baseline covers only one afternoon and one night.

    Q: What do the red team labels in the LANL data tell you about the attack?
    - They record every step of the attack, including all onward movement.
    * They are a lower bound: the labels stop at the first hop, but the victims move on without labels.
    - They mark every computer that ever connected to a staging host.
    > Every labeled compromise starts at a staging host. Yet 149 victims of C17693 connect onward within an hour, and this movement carries no label.

    Q: Why does the Credential Hopping notebook require each hop to happen after the previous one?
    - Because graph pattern matching cannot follow paths without timestamps.
    * Because an attacker can only follow a path whose hops happen in the right order, which turns a huge reach into a list an analyst can review.
    - Because the red team labels already include the time order of all hops.
    > Without time ordering, C17693 reaches 7,754 computers within two hops. With it, its victims reach 155 computers in the hour after their compromise.

    Q: What does PageRank tell you in these scenarios?
    * How central a computer is, which shows what a compromise puts at risk.
    - Which computers the attacker compromised.
    - How many logons a computer received.
    > The pivot and the chains end at the most central computers of the network, such as C586, C612, and C529. PageRank measures impact, not guilt.

    Q: Which approach isolated the known compromises best?
    - Ranking computers by event count or burst size.
    - Ranking computers by PageRank.
    * Patterns that combine structure, identity, and time, such as the persistence band and time-ordered chains.
    > Rankings by volume or centrality put busy, central computers first. The relay host search uses no labels, yet 33 of its 132 relay hosts are confirmed victims.
    ```

You have now reached the **end of the workshop**. Congratulations!

## Learn More

- [Oracle Database Graph Developer's Guide for Property Graph](https://docs.oracle.com/en/database/oracle/property-graph/)
- [Getting started with Linkurious Ogma](https://doc.linkurious.com/ogma/latest/tutorials/getting-started/)

## Acknowledgements

- **Author** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
- **Contributors** - Léo Nicolle (Linkurious), Hans Viehmann (Oracle AI Database Product Management), Kevin Lazarz (Oracle AI Database Product Management), Teodor Lavric (Oracle AI Database Product Management), Marco Antonio Luchian (Oracle AI Database Product Management)
- **Last Updated By/Date** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
