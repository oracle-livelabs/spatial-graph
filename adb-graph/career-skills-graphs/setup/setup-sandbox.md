# Prepare the Career Graph Environment

## Introduction

The Career Explorer is already installed in the APEX workspace and backed by Oracle Autonomous AI Database. Open the existing application and confirm that it is ready to use.

Estimated Time: 5 minutes

### Objectives

In this lab, you will:

- Open the installed Career Explorer application.
- Confirm that `GHC_USER` can access the career graph environment.

## Task 1: Open the APEX workspace

1. On your reservation page, click View Login Info. Copy compartment name and the password. Click OCI.

    ![Navigating to Autonomous AI Database.](images/reservation-information.png " ")

2. Reset password to a custom password.

    ![Change your account password.](images/change-password.png " ")

3. Click the **Navigation Menu** in the upper left, navigate to **Oracle AI Database**, and select **Autonomous AI Database**.

    ![Navigating to Autonomous AI Database.](images/navigation-menu.png " ")

4. Select the compartment provided on **View Login Info**, and click on the **Display Name** for the **Autonomous AI Database**.

    ![Autonomous AI Database list with GHC Career Recommendation Graph selected.](images/select-autonomous-database.png " ")

5. Click Tool configuration then **Copy** the Public access URL under Oracle APEX. Paste this link in a new tab in your browser.

    ![Copy link to APEX.](images/apex-link.png " ")

6. Click **GHC_WORKSPACE** to log into the APEX workspace.

    ![Log in to APEX.](images/apex-login.png " ")

## Task 2: Run the installed Career Explorer application

1. In the `GHC_WORKSPACE` workspace, open **App Builder** and select the existing **Career Explorer** application. Select **Run Application**. Do not choose **Import**; the application is already installed.

2. Sign in with your `GHC_USER` username and password.

    ![Career Explorer sign-in page.](images/sign-in.png " ")

3. Confirm that Career Explorer opens. The numbered steps in the banner map to the tasks in Labs 2 and 3. The **Lab 1** section should say that Career Explorer is installed and signed in as `GHC_USER`.

    ![Career Explorer home with the step banner and the completed Lab 1 section.](images/career-explorer-home.png " ")

## Acknowledgements

- **Authors** - Denise Myrick, Ramu Murakami Gutierrez, Ruiqi Jiang
- **Last Updated By/Date** - Denise Myrick, Oracle AI Database Product Management, December 2026
