*** Settings ***
Library     RPA.Browser.Selenium
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/ObjectManagement_Keywords.robot
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/LoginPage_Keywords.robot
Resource    ../../Data/Data.robot
Resource    ../../Resource/Keywords/BaseApp_Keywords/SettingsCRM_Keywords.robot
Suite Setup     Open Login CRM   ${urlLabSettings}    ${email_test_auto}    ${pwd_test_auto}
Suite Teardown  RPA.Browser.Selenium.Close Browser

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
Verify Deleting groups successfully with groups that do not have objectso
    Verify Delete group with group having no objects    DeleteGroup
Verify successful object addition with valid information
    Change to English
    Click ObjectManagement
    Add Group with group name    ValidCreateObject   
    Verify successful object addition with valid information
    Validate that the object exists in the Object Management table
Verify successful object addition to group with object
    Verify Successful object addition with group have object
    Validate that the object exists in the Object Management table
Verify successfully added object to specified group
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${AddObject1st}    timeout=4s
    RPA.Browser.Selenium.Click Element    ${AddObject1st} 
    Add Object with Object name to Group 1st   Test 02   TET   TE1   10000
    Verify successfully added object to specified group
Verify additional object successfully when choosing to use Embed iframe


    
    
    