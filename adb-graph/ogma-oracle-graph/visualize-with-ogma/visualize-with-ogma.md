# Visualize the Cyber Threat Graphs

## Introduction

Query results tell you what happened. A picture shows you how it connects. In this lab, you open JupyterLab and explore the cyber threat graphs interactively with Linkurious Ogma: you follow the attack paths of the intruders from computer to computer.

Estimated Time: 15 minutes

### Objectives

In this lab, you will:

- Open JupyterLab.
- Walk through the notebooks to learn about using Linkurious Ogma to visualize property graphs.

## Task 1: Open JupyterLab

1. On your workshop reservation page, click **View Login Info**.

    Launch **JupyterLab** in your browser using the **Environment Details**.

    ![JupyterLab environment details](images/jupyter-lab-env.png " ")

    Enter the password and confirm with **Log in**.

    ![JupyterLab login](images/jupyter-lab-login.png " ")

2. Open the `ogma-jupyter-notebook` folder.

    The notebooks contained in the folder are numbered `01` to `05` and are meant to be run in that order. They run on the Python kernel, and the connection to Oracle AI Database is already set up for you. To run a cell, select it and press **Shift+Enter**.

## Task 2: Walk Through the Notebooks

1. Open `01-basic-graph.ipynb`.

    This notebook introduces Ogma, a graph visualization toolkit, and its basic concepts: nodes, edges, styles and layouts. Using a small sample graph of people in an organization, you see how a few lines of code produce a fully interactive graph. You color and size nodes from their data, rearrange them with force and hierarchical layouts, and group them by department.

    [](youtube:vo1KnZxWMbk)

    *Video: Getting Started with Ogma in Jupyter: Nodes, Edges, Styles and Layouts | Oracle Graph Cyber Security 1/5*

    **Proceed to the next notebook**.

2. Open `02-entire-graph.ipynb`.

    This notebook loads your data straight into Ogma to show you its overall shape. It fetches the first 10,000 rows of the LANL dataset and displays them as a graph of users, computers and processes. The Ogma Oracle parser retrieves all the properties of each node and edge from their IDs. You can change the number of rows in `queries/entire-graph.sql`.

    [](youtube:3ExoG5xhQRE)

    *Video: Visualizing a Whole Cyber Dataset from Oracle Property Graph with Ogma | Oracle Graph Cyber Security 2/5*

    **Proceed to the next notebook**.

3. Open `03-oracle-groundtruth.ipynb`.

    This notebook shows everything the red team did: the computers they used, the accounts they logged in with and the machines they reached with those accounts. It's a good starting point to see how far the attack spread and how it was structured.

    [](youtube:7QwGWWMtfOc)

    *Video: Mapping a Red Team Attack with Oracle Property Graph and Ogma | Oracle Graph Cyber Security 3/5*

    **Proceed to the next notebook**.

4. Open `04-expand.ipynb`.

    This notebook follows a common graph exploration workflow: start with a few nodes and edges and add more as you go. The graph begins with the computers the attackers used. Click a node to fetch its neighboring nodes and edges from the database and add them to the graph.

    [](youtube:gMEXdrItaWE)

    *Video: Click-to-Expand Graph Exploration with Ogma and Oracle Property Graph | Oracle Graph Cyber Security 4/5*

    **Proceed to the next notebook**.

5. Open `05-grouping.ipynb`.

    This notebook is a more complete application that lets you rearrange the attack graph so it's easier to read. With the hierarchical layout, attacker hosts are at the top, the accounts they used are in the middle and the machines they reached are at the bottom. Click a node to highlight its attack path and see the patterns and roles of each attacker. Turn on group victims by attacker to gather the machines reached by each account into one cluster. The clusters show that some credentials were used widely and others barely at all. The widely used ones likely belonged to network administrators.

    [](youtube:9z-qGIZH0cA)

    *Video: Following Stolen Credentials with Graph Grouping and Layouts in Ogma | Oracle Graph Cyber Security 5/5*

You may now **proceed to the next lab**.

## Learn More

- [Getting started with Linkurious Ogma](https://doc.linkurious.com/ogma/latest/tutorials/getting-started/)
- [Ogma Oracle parser on GitHub](https://github.com/Linkurious/ogma-oracle-parser)
- [Getting started with the Ogma Oracle parser](https://linkurious.github.io/ogma-oracle-parser/getting-started.html)

## Acknowledgements

- **Author** - Léo Nicolle (Linkurious), December 2026
- **Contributors** - Léo Nicolle (Linkurious), Hans Viehmann (Oracle AI Database Product Management), Ramu Murakami Gutierrez (Oracle AI Database Product Management), Kevin Lazarz (Oracle AI Database Product Management), Teodor Lavric (Oracle AI Database Product Management), Marco Antonio Luchian (Oracle AI Database Product Management)
- **Last Updated By/Date** - Karin Patenge (Oracle AI Database Product Management, Spatial and Graph), December 2026
