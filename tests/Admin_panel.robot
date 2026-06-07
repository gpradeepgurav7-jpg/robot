*** Settings ***
Documentation    Admin Panel Access Test Case
Library         SeleniumLibrary
Resource        ../resources/common_resources.robot


Test Setup      Open Application
Test Teardown   Close Application

*** Test Cases ***

TC 08: Verify Admin Panel Access
    [Documentation]   Verify that the Admin panel is accessible after login
    [Tags]   AdminPanel    Regression

    Login With Credentials    ${USERNAME}    ${PASSWORD}
    Verify Login Success
    Verify Admin Panel Visible