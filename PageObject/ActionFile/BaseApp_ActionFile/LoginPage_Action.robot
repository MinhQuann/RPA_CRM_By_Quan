*** Settings ***
Resource    ../../Resource/Keywords/BaseApp_Keywords/LoginPage_Keywords.robot
Resource    ../../Resource/Locators/BaseApp_Locators/LoginPage_Locators.robot
Resource    ../../Data/Data.robot


*** Test Cases ***
Login With Valid Credentials
    Open Login CRM2    ${URL}
    Login With Credentials    ${email_test_auto}    ${pwd_test_auto}
    Click Login Button
    Verify Successful Login
    RPA.Browser.Selenium.Close Browser

Login With Invalid Credentials UserName
    Open Login CRM2     ${URL}
    Login With Credentials    ABC2@yopmail.com    ${pwd_test_auto}
    Click Login Button
    Verify Unsuccessful Login with wrong username
    RPA.Browser.Selenium.Close Browser

Login With Invalid Credentials Password
    Open Login CRM2    ${URL}
    Login With Credentials    ${email_test_auto}    12345678
    Click Login Button
    Verify Unsuccessful Login with wrong password
    RPA.Browser.Selenium.Close Browser

Login With Invalid Credentials UserName and Password
    Open Login CRM2    ${URL}
    Login With Credentials    ABC2@yopmail.com    12345678
    Click Login Button
    Verify Unsuccessful Login with wrong username and password
    RPA.Browser.Selenium.Close Browser

Login With Empty UserName
    Open Login CRM2    ${URL}
    Login With Credentials    ${EMPTY}    ${pwd_test_auto}
    Click Login Button
    Verify Unsuccessful Login with empty username
    RPA.Browser.Selenium.Close Browser

Login With Empty Password
    Open Login CRM2    ${URL}
    Login With Credentials    ${email_test_auto}    ${EMPTY}
    Click Login Button
    Verify Unsuccessful Login with empty password
    RPA.Browser.Selenium.Close Browser

Login With Empty UserName and Empty Password
    Open Login CRM2    ${URL}
    Login With Credentials    ${EMPTY}    ${EMPTY}
    Click Login Button
    Verify Unsuccessful Login with empty username and empty password
    RPA.Browser.Selenium.Close Browser
