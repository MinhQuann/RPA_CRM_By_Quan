*** Settings ***
Library     SeleniumLibrary
Library     RPA.Browser.Selenium
Resource    ../Locators/LoginPageLocators.robot
Resource    ../Keywords/Common_keywords.robot


*** Keywords ***
Open Login CRM
    [Arguments]    ${url}
    RPA.Browser.Selenium.Open Browser    ${url}    chrome
    RPA.Browser.Selenium.Maximize Browser Window
    RPA.Browser.Selenium.Click Element    ${BtnLoginOutSide}

Login With Credentials
    [Arguments]    ${username}    ${password}
    RPA.Browser.Selenium.Input Text    ${EmaiLogin}    ${username}
    RPA.Browser.Selenium.Input Text    ${Pwdlogin}    ${password}

Click Login Button
    RPA.Browser.Selenium.Click Element    ${Clickbtnlogin}

Verify Successful Login
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Logo_CRM}
    RPA.Browser.Selenium.Page Should Contain Element    ${Logo_CRM}
    RPA.Browser.Selenium.Capture Page Screenshot

Verify Unsuccessful Login
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Noti_Fail}
    RPA.Browser.Selenium.Page Should Contain Element    ${Noti_Fail}
    RPA.Browser.Selenium.Capture Page Screenshot

Create New User
    RPA.Browser.Selenium.Go To    ${URLSettingsUsers}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${btnAddUser}    timeout=30s
    Try Click Element Or Execute JavaScript_Xpath    ${btnAddUser}
    RPA.Browser.Selenium.Capture Page Screenshot
