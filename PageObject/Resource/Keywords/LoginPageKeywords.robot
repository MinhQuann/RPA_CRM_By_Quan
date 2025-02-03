*** Settings ***
Library     SeleniumLibrary
Library     RPA.Browser.Selenium
Resource    ../Locators/LoginPageLocators.robot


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

Try Click Element Or Execute JavaScript_Xpath
    [Arguments]    ${xpath}
    TRY
        # Lấy phần tử bằng XPath
        ${element}=    RPA.Browser.Selenium.Get WebElement    ${xpath}
        # Thử click trực tiếp vào phần tử
        RPA.Browser.Selenium.Click Element    ${element}
        Log To Console    Successfully clicked element with xpath: ${xpath}.
    EXCEPT    ElementNotInteractableException
        # Nếu không click được thì fallback sang JavaScript
        Log To Console    Failed to click element with xpath: ${xpath}, using JavaScript instead.
        RPA.Browser.Selenium.Execute Javascript
        ...    var element = document.evaluate(arguments[0], document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue;
        ...    if (element) { element.click(); }
        ...    ${xpath}
    END

Create New User
    RPA.Browser.Selenium.Go To    ${URLSettingsUsers}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${btnAddUser}    timeout=30s
    Try Click Element Or Execute JavaScript_Xpath    ${btnAddUser}
    RPA.Browser.Selenium.Capture Page Screenshot
