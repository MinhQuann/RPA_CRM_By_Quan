*** Settings ***
Resource    ../Resource/Keywords/LoginPageKeywords.robot
Resource    ../Resource/Locators/LoginPageLocators.robot
Resource    ../Data/Data.robot


*** Test Cases ***
Login With Valid Credentials
    Open Login CRM    ${URL}
    Login With Credentials    ${email}    ${pwd}
    Click Login Button
    Verify Successful Login

Login With Invalid Credentials
    Open Login CRM    ${URL}
    Login With Credentials    ABC@yopmail.com    ${pwd}
    Click Login Button
    Verify Unsuccessful Login

Create New User
    Open Login CRM    ${URL}
    Login With Credentials    ${email}    ${pwd}
    Click Login Button
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Logo_CRM}    timeout=10s
    Create New User
