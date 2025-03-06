*** Settings ***
Library     RPA.Browser.Selenium
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/ObjectManagement_Keywords.robot
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/LoginPage_Keywords.robot
Resource    ../../Data/Data.robot
Resource    ../../Resource/Keywords/BaseApp_Keywords/SettingsCRM_Keywords.robot


*** Test Cases ***

Verify Group added successfully with valid information
    Open Login CRM    ${urlLabSettings}
    Login With Credentials    ${email_test_auto}    ${pwd_test_auto}
    Click Login Button
    Change to English
    Click ObjectManagement
    Add Group with group name    DeleteGroup
    Verify the created group shows up successfully in Object Management and SideBar    DeleteGroup
   

Verify Adding a group fails when the group name information is left blank
    Open Login CRM    ${urlLabSettings}
    Login With Credentials    ${email_test_auto}    ${pwd_test_auto}
    Click Login Button
    Change to English
    Click ObjectManagement
    Add Group with group name    ${EMPTY}
    Verify adding a group fails when the group name field is empty
    

Verify group hiding is successful with group having no objects
    Open Login CRM    ${urlLabSettings}
    Login With Credentials    ${email_test_auto}    ${pwd_test_auto}
    Click Login Button
    Change to English
    Click ObjectManagement
    Verify group hiding is successful with group having no objects    GroupNoObject


Verify hide groups successfully with groups that already have objects
    Open Login CRM    ${urlLabSettings}
    Login With Credentials    ${email_test_auto}    ${pwd_test_auto}
    Click Login Button
    Change to English
    Click ObjectManagement
    Verify hide groups successfully with groups that already have objects     Service

Verify Successfully unhide groups with groups that do not have objects
    Open Login CRM    ${urlLabSettings}
    Login With Credentials    ${email_test_auto}    ${pwd_test_auto}
    Click Login Button
    Change to English
    Click ObjectManagement
    Verify Successfully unhide groups with groups that do not have objects    GroupNoObject

Verify Unhide groups successfully with groups that already have objects
    Open Login CRM    ${urlLabSettings}
    Login With Credentials    ${email_test_auto}    ${pwd_test_auto}
    Click Login Button
    Change to English
    Click ObjectManagement
    Verify Successfully unhide groups with groups that have objects    Service

Verify Deleting groups successfully with groups that do not have objects
    Open Login CRM    ${urlLabSettings}
    Login With Credentials    ${email_test_auto}    ${pwd_test_auto}
    Click Login Button
    Change to English
    Click ObjectManagement
    Verify Delete group with group having no objects    DeleteGroup