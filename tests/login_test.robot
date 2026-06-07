*** Settings ***
Documentation    Login Functionality Automation Suite
Library         SeleniumLibrary
Resource        ../resources/common_resources.robot

Test Setup      Open Application
Test Teardown   Close Application

*** Test Cases ***
TC 01: Verify Valid Login
    [Documentation]   Verify user can login successfully using valid credentials
    [Tags]   Smoke    Regression    Login

    Enter Username    ${USERNAME}
    Enter Password    ${PASSWORD}
    Click Login Button
    Verify Login Success
    Dashboard Should Stay Visible

TC 02: Verify login fails with wrong password
    [Documentation]   Login should fail when the password is incorrect
    [Tags]   Negative    Login

    Enter Username    ${USERNAME}
    Enter Password    wrongPassword123
    Login Should Fail

TC 03: Verify login fails with wrong username
    [Documentation]   Login should fail when the username is incorrect
    [Tags]   Negative    Login

    Enter Username    wronguser
    Enter Password    ${PASSWORD}
    Login Should Fail

TC 04: Verify login fails with empty username
    [Documentation]   Login should fail when the username field is empty
    [Tags]   Negative    Login

    Enter Username
    Enter Password    ${PASSWORD}
    Login Should Fail

TC 05: Verify login fails with empty password
    [Documentation]   Login should fail when the password field is empty
    [Tags]   Negative    Login

    Enter Username    ${USERNAME}
    Enter Password
    Login Should Fail

TC 06: Verify user can logout successfully
    [Documentation]   User should be able to logout and return to the login page
    [Tags]   Logout    Login

    Login With Credentials    ${USERNAME}    ${PASSWORD}
    Verify Login Success
    Logout

TC 07: Verify dashboard requires login after logout
    [Documentation]   Accessing the dashboard after logout should show the login page
    [Tags]   Logout    Security

    Login With Credentials    ${USERNAME}    ${PASSWORD}
    Verify Login Success
    Logout
    Go To    ${URL}
    Verify Login Page


