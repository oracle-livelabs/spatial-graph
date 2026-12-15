# Setup: Run stack

## Introduction

In this lab you will create a stack that will run a terraform script to generate an Autonomous AI Database, create a graph user, and upload the dataset that will be used.

Estimated Time: 5 minutes.

<!--Watch the video below for a quick walk-through of the lab. 
[Walkthrough](videohub:1_4lr4x8eb)-->

### Objectives

Learn how to:

- Run the stack to create an Autonomous AI Database, Graph user, and upload the dataset
- Login to Graph Studio

## Task 1: Create OCI compartment

[](include:iam-compartment-create-body.md)

## Task 2: Run stack

The instructions below will show you how to run a stack that will automatically create an Autonomous AI Database containing a graph user and the dataset needed for the property graph queries.

1. Use this [link](https://cloud.oracle.com/resourcemanager/stacks/create?zipUrl=https://objectstorage.us-ashburn-1.oraclecloud.com/p/9DEArLjsgbKXuJgQtSG95E8hMXRFtxgHR8jiHbqz4HgyVYXVnSo0SC_s-zq5CJA3/n/c4u02/b/hosted-files/o/movie-recommendations-brown-button.zip) to create and run the Stack.
    > Note: the link will open in a new tab or window.

2. You will be directed to this page:

    ![The create stack page](./images/create-stack.png "")

3. Check the "I have reviewed and accept the Oracle Terms of Use" box and choose your compartment. Leave the rest as default. Click **Next**.

    ![Option to have reviewed and accept the Oracle Terms of Use checked](./images/oracle-terms.png "")

4. Select the **compartments** to create the stack and Autonomous AI Database. Click **Next**. After that you will be taken to the Review page, click **Create**.

    ![Configuring the settings for the stack](./images/configure-variables.png "")

5. You will be taken to a Job Details page with an initial status shown in orange. The icon will become green once the job has successfully completed.

    ![Job has been successful](./images/successful-job.png "")

    To see information about your application click on **Stacks**, choose your new stack, and then **Application Information**. Save the graph username and password since you will be using it to login to Graph Studio.

    ![How to see the graph username and password](./images/graph-username-password-v2.png "")

## Task 3: Login to Graph Studio

1. Click on **Open Graph Studio** under the Application Information. This will open a new page. Enter your graph username and password provided under Application Information, into the login screen.

    ![Open graph studio under Application Information](./images/login-page.png " ")

2. Then click the **Sign In** button. You should see the studio home page.   

    ![Graph Studio home page](./images/gs-graphuser-home-page.png " ")

    This concludes this lab. **You may now proceed to the next lab.**

## Acknowledgements

- **Author** - Jayant Sharma, Ramu Murakami Gutierrez, Product Management
- **Contributors** -  Rahul Tasker, Ramu Murakami Gutierrez, Denise Myrick, Product Management
- **Last Updated By/Date** - Denise Myrick, Product Manager, December 2026
