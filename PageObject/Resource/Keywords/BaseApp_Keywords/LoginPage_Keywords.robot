*** Settings ***
Library     SeleniumLibrary
Library     RPA.Browser.Selenium
Resource    ../../../../PageObject/Resource/Locators/BaseApp_Locators/LoginPage_Locators.robot
Resource    ../../Keywords/Common_keywords.robot


*** Keywords ***
Open Login CRM
    [Arguments]    ${url}    ${email_test_auto}    ${pwd_test_auto}
    RPA.Browser.Selenium.Open Browser    ${url}    chrome
    RPA.Browser.Selenium.Maximize Browser Window
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${BtnLoginOutSide}    timeout=20s
    RPA.Browser.Selenium.Click Element    ${BtnLoginOutSide}
    Login With Credentials    ${email_test_auto}    ${pwd_test_auto}
    Click Login Button

Open Login CRM Alias
    [Arguments]    ${Alias}    ${url}    ${email_test_auto}    ${pwd_test_auto}
    RPA.Browser.Selenium.Open Browser    ${url}    browser=chrome    alias=${Alias}
    RPA.Browser.Selenium.Maximize Browser Window
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${BtnLoginOutSide}    timeout=20s
    RPA.Browser.Selenium.Click Element    ${BtnLoginOutSide}
    Login With Credentials    ${email_test_auto}    ${pwd_test_auto}
    Click Login Button

Open Login CRM2
    [Arguments]    ${url}
    RPA.Browser.Selenium.Open Browser    ${url}    chrome
    RPA.Browser.Selenium.Maximize Browser Window
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${BtnLoginOutSide}    timeout=20s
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

Verify Unsuccessful Login with wrong username
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Noti_Fail}    timeout=3s
    RPA.Browser.Selenium.Page Should Contain Element    ${Noti_Fail}
    ${Noti_Fail}=    Get Text Value By Xpath    ${Noti_Fail}
    Should Be Equal As Strings    ${Noti_Fail}    ${Noti_text_Fail}
    RPA.Browser.Selenium.Capture Page Screenshot

Verify Unsuccessful Login with wrong password
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Noti_Fail}    timeout=3s
    RPA.Browser.Selenium.Page Should Contain Element    ${Noti_Fail}
    ${Noti_Fail}=    Get Text Value By Xpath    ${Noti_Fail}
    Should Be Equal As Strings    ${Noti_Fail}    ${Noti_text_Fail}
    RPA.Browser.Selenium.Capture Page Screenshot

Verify Unsuccessful Login with wrong username and password
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Noti_Fail}    timeout=3s
    RPA.Browser.Selenium.Page Should Contain Element    ${Noti_Fail}
    ${Noti_Fail}=    Get Text Value By Xpath    ${Noti_Fail}
    Should Be Equal As Strings    ${Noti_Fail}    ${Noti_text_Fail}
    RPA.Browser.Selenium.Capture Page Screenshot

Verify Unsuccessful Login with empty username
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Noti_Fail_UserName}    timeout=3s
    RPA.Browser.Selenium.Page Should Contain Element    ${Noti_Fail_UserName}
    ${Noti_text_fail_Username}=    Get Text Value By Xpath    ${Noti_Fail_UserName}
    Should Be Equal As Strings    ${Noti_text_Fail_with_no_Username}    ${Noti_text_fail_Username}
    RPA.Browser.Selenium.Capture Page Screenshot

Verify Unsuccessful Login with empty password
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Noti_Fail_UserName}    timeout=3s
    RPA.Browser.Selenium.Page Should Contain Element    ${Noti_Fail_UserName}
    ${Noti_Fail_PWD}=    Get Text Value By Xpath    ${Noti_Fail_UserName}
    Should Be Equal As Strings    ${Noti_Fail_PWD}    ${Noti_text_fail_with_no_pwd}
    RPA.Browser.Selenium.Capture Page Screenshot

    # RPA.Browser.Selenium.Capture Page Screenshot

Verify Unsuccessful Login with empty username and empty password
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Noti_Fail_UserName}    timeout=20s
    RPA.Browser.Selenium.Page Should Contain Element    ${Noti_Fail_UserName}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Noti_Fail_PWD}    timeout=20s
    RPA.Browser.Selenium.Page Should Contain Element    ${Noti_Fail_PWD}
    ${Noti_Fail_UserName}=    Get Text Value By Xpath    ${Noti_Fail_UserName}
    ${Noti_Fail_PWD}=    Get Text Value By Xpath    ${Noti_Fail_PWD}
    Should Be Equal As Strings    ${Noti_Fail_UserName}    ${Noti_text_Fail_with_no_Username}
    Should Be Equal As Strings    ${Noti_Fail_PWD}    ${Noti_text_fail_with_no_pwd}
    RPA.Browser.Selenium.Capture Page Screenshot
