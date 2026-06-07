*** Settings ***
Library    SeleniumLibrary
Resource  ../variables/variables.robot

*** Keywords ***

Open Application
	Run Keyword And Ignore Error    Close All Browsers
	Open Browser    ${URL}    ${BROWSER}
	Maximize Browser Window
	Set Selenium Timeout    ${SEL_TIMEOUT}

Close Application
	Run Keyword And Ignore Error    Capture Page Screenshot
	Run Keyword And Ignore Error    Close Browser

Enter Username
	[Arguments]    ${username}=
	Wait Until Element Is Visible    name=username    timeout=${SEL_TIMEOUT}
	Input Text    name=username    ${username}

Enter Password
	[Arguments]    ${password}=
	Wait Until Element Is Visible    name=password    timeout=${SEL_TIMEOUT}
	Input Text    name=password    ${password}

Click Login Button
	Wait Until Element Is Visible    xpath=//button[@type='submit']    timeout=${SEL_TIMEOUT}
	Click Button    xpath=//button[@type='submit']

Login With Credentials
	[Arguments]    ${username}    ${password}
	Enter Username    ${username}
	Enter Password    ${password}
	Click Login Button

Verify Login Success
	${found}=    Run Keyword And Return Status    Wait Until Element Is Visible    xpath=//h6[text()='Dashboard']    timeout=${DASH_TIMEOUT}
	Run Keyword If    ${found}    Return From Keyword
	${found}=    Run Keyword And Return Status    Wait Until Page Contains Element    xpath=//div[contains(@class,'oxd-topbar-header-title') and contains(.,'Dashboard')]    timeout=10s
	Run Keyword If    ${found}    Return From Keyword
	Wait Until Keyword Succeeds    30s    1s    Location Should Contain    dashboard
	Log    Dashboard located via URL

Dashboard Should Stay Visible
	${found}=    Run Keyword And Return Status    Wait Until Element Is Visible    xpath=//h6[text()='Dashboard']    timeout=${DASH_TIMEOUT}
	Run Keyword If    ${found}    Run Keywords    Sleep    10s    AND    Element Should Be Visible    xpath=//h6[text()='Dashboard']    AND    Return From Keyword
	${found}=    Run Keyword And Return Status    Wait Until Page Contains Element    xpath=//div[contains(@class,'oxd-topbar-header-title') and contains(.,'Dashboard')]    timeout=5s
	Run Keyword If    ${found}    Run Keywords    Sleep    10s    AND    Element Should Be Visible    xpath=//div[contains(@class,'oxd-topbar-header-title') and contains(.,'Dashboard')]    AND    Return From Keyword
	Wait Until Keyword Succeeds    30s    1s    Location Should Contain    dashboard
	Sleep    10s
	Location Should Contain    dashboard

Login Should Fail
	Click Login Button
	${invalid}=    Run Keyword And Return Status    Wait Until Page Contains    Invalid credentials    timeout=10s
	${required}=    Run Keyword And Return Status    Wait Until Page Contains    Required    timeout=3s
	Run Keyword If    ${invalid}    Log    Login failed with invalid credentials
	...    ELSE IF    ${required}    Log    Login failed with required field validation
	...    ELSE    Fail    Login did not fail as expected

Verify Login Page
	Wait Until Element Is Visible    name=username    timeout=${SEL_TIMEOUT}
	Element Should Be Visible    name=username
	Element Should Be Visible    xpath=//button[@type='submit']

Logout
	${clicked}=    Run Keyword And Return Status    Click Element    xpath=//p[contains(@class,'oxd-userdropdown-name') or contains(@class,'userdropdown-name')]
	Run Keyword If    not ${clicked}    Click Element    xpath=//span[contains(@class,'oxd-userdropdown-tab') or contains(@class,'userdropdown-tab')]
	${logout}=    Run Keyword And Return Status    Click Element    xpath=//a[normalize-space()='Logout' or normalize-space()='Log Out']
	Run Keyword If    not ${logout}    Click Element    xpath=//button[normalize-space()='Logout' or normalize-space()='Log Out']
	Run Keyword If    not ${logout}    Click Element    xpath=//li//a[contains(normalize-space(.),'Logout')]
	Verify Login Page

Verify Admin Panel Visible
	Wait Until Element Is Visible    xpath=//span[text()='Admin']    timeout=${DASH_TIMEOUT}
	Element Should Be Visible    xpath=//span[text()='Admin']
	Click Element    xpath=//span[text()='Admin']
	Sleep    2s
	Wait Until Location Contains    admin    timeout=10s
	Wait Until Page Contains Element    xpath=//h6[text()='Admin']    timeout=${DASH_TIMEOUT}
	Element Should Be Visible    xpath=//h6[text()='Admin']
	${found}=    Run Keyword And Return Status    Wait Until Page Contains Element    xpath=//div[contains(@class,'oxd-topbar-header-title') and contains(.,'Admin')]    timeout=5s
	Run Keyword If    ${found}    Run Keywords    Sleep    10s    AND    Element Should Be Visible    xpath=//div[contains(@class,'oxd-topbar-header-title') and contains(.,'Admin')]    AND    Return From Keyword
	Wait Until Keyword Succeeds    30s    1s    Location Should Contain    admin
	Sleep    10s
	Location Should Contain    admin
	Log    Admin panel successfully opened
	
	

	

