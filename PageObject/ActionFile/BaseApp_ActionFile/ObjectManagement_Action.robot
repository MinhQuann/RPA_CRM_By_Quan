*** Settings ***
Library     RPA.Browser.Selenium
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/ObjectManagement_Keywords.robot
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/LoginPage_Keywords.robot
Resource    ../../Data/Data.robot
Resource    ../../Resource/Keywords/BaseApp_Keywords/SettingsCRM_Keywords.robot
Suite Setup     Open Login CRM   ${urlLabSettings}    ${email_test_auto}    ${pwd_test_auto}

*** Test Cases ***
Verify Group added successfully with valid information
    Change to English
    Click ObjectManagement
    Add Group with group name    DeleteGroup
    Verify the created group shows up successfully in Object Management and SideBar    DeleteGroup
Verify Adding a group fails when the group name information is left blank
    Add Group with group name    ${EMPTY}
    Verify adding a group fails when the group name field is empty  
Verify group hiding is successful with group having no objects
    Verify group hiding is successful with group having no objects    GroupNoObject
Verify hide groups successfully with groups that already have objects
    Verify hide groups successfully with groups that already have objects     Service
Verify Successfully unhide groups with groups that do not have objects
    Verify Successfully unhide groups with groups that do not have objects    GroupNoObject
Verify Unhide groups successfully with groups that already have objects
    Verify Successfully unhide groups with groups that have objects    Service
Verify Deleting groups successfully with groups that do not have objects
    Verify Delete group with group having no objects    DeleteGroup