# Create and Enable a Database User in Database Actions

## Introduction

This lab walks you through the steps to get started with Database Actions. You will learn how to create a user in Database Actions and provide that user the access to Oracle Graph.

Estimated time: 3 minutes

### Objectives

- Learn how to setup the required database roles in Database Actions.
- Learn how to create a database user in Database Actions.

### Prerequisites

- Oracle Cloud account
- Provisioned Autonomous AI Database

## Task 1: Login to Database Actions

[](include:adb-connect-with-sql-worksheet-body.md)

## Task 2: Create a database user

Now create the **CUSTOMER_360** user and provide Database Actions access for this user.

[](include:adb-create-user.md)

## Task 3: Grant graph roles

1. Go to the **Granted Roles** tab and make sure to grant the roles **`GRAPH_DEVELOPER`** and **`PGX_SESSION_ADD_PUBLISHED_GRAPH`** to the user. (Two roles **CONNECT** and **RESOURCE** are selected by default. Please keep them checked so they will be also granted.)

    ![user-3](images/user-3.png)

2. Proceed with **Create User**, and open the Login window.

    ![user-4](images/user-4.png)

3. Confirm that you can login with the new user.

    ![user-5](images/user-5.png)

For details, see the ["Create Users on Autonomous AI Database with Database Actions"](https://docs.oracle.com/en/cloud/paas/autonomous-database/serverless/adbsb/manage-users-create.html#GUID-DD0D847B-0283-47F5-9EF3-D8252084F0C1) section in the documentation.

You may now proceed to the next lab.

## Acknowledgements

- **Author** - Jayant Sharma, Product Manager, Spatial and Graph
- **Contributors** - Arabella Yao, Jenny Tsai, Ryota, Yamanaka, Karin Patenge,Ramu Murakami Gutierrez
- **Last Updated By/Date** - Denise Myrick, Spatial and Graph Product Manager, December 2026
