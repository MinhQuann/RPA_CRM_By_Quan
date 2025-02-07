*** Settings ***
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/UserPage_Keywords.robot
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/LoginPage_Keywords.robot
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/FinesseConfig_Keywords.robot


*** Tasks ***
Add User
    Open Login CRM    https://lab.connect247.vn/ucrm-cti/finesse-integration
    Login With Credentials    annacasavn2024@yopmail.com    12345678x@X
    Click Login Button
    # Add User
    Add Config Finesse
