*** Settings ***
Library     RPA.Browser.Selenium
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/ObjectManagement_Keywords.robot
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/LoginPage_Keywords.robot
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/ListView_Keywords.robot
Resource    ../../Data/Data.robot
Resource    ../../Resource/Keywords/BaseApp_Keywords/SettingsCRM_Keywords.robot
# Suite Setup     Open Login CRM   ${urlLabSettings}    ${email_test_auto}    ${pwd_test_auto}
# Suite Teardown  RPA.Browser.Selenium.Close Browser


*** Test Cases ***
Validate GlobalSearch Still Work
    Open Login CRM    https://lab.connect247.vn/ucrm-demo/ucrm-ver3-build/objects/obj_contact_00000001/default-view    Crm_testcdpFinal@basebs.com    12345678x@X
    Validate GlobalSearch


