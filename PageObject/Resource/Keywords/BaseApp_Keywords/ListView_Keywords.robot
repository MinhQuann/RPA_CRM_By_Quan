*** Settings ***
Library     SeleniumLibrary
Library     RPA.Browser.Selenium
Resource    ../../../../PageObject/Resource/Locators/BaseApp_Locators/ListView_Locators.robot
Resource    ../../Keywords/Common_keywords.robot


*** Keywords ***
Validate GlobalSearch
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${GlobalSearch}        timeout=6s
    RPA.Browser.Selenium.Input Text    ${GlobalSearch}      CON10000074
    Sleep     5s
    RPA.Browser.Selenium.Click Button    ${BtnClickGlobalSearch}
    RPA.Browser.Selenium.Wait Until Element Is Visible        //tbody[@class='table-body']    timeout=20s
    Validate Search Result Has Only One Row    //tbody[@class='table-body']


Validate Search Result Has Only One Row
    [Arguments]    ${table_xpath}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${table_xpath}//tr    timeout=15s
    ${rows_count}=    RPA.Browser.Selenium.Get Element Count    ${table_xpath}//tr
    Log To Console    Rows found: ${rows_count}
    IF    ${rows_count} != 1 
        Fail    Expected only 1 row, but found ${rows_count} rows.
    ELSE
        RPA.Browser.Selenium.Capture Page Screenshot
    END
