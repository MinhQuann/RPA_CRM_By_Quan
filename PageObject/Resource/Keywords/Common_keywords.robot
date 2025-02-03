*** Settings ***
Library     SeleniumLibrary
Library     RPA.Browser.Selenium

*** Keywords ***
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