*** Settings ***
Resource    ../../../../PageObject/Resource/Locators/BaseApp_Locators/FinesseConfig_Locators.robot
Resource    ../../Keywords/Common_keywords.robot
Library     SeleniumLibrary
Library     RPA.Browser.Selenium
Library     RPA.Excel.Files
Library     Collections


*** Variables ***
${SheetName}        Trang tính1
${EXCEL_PATH}       D:/RPA-CRM/PageObject/Data/DataUserEx.xlsx


*** Keywords ***
Add Config Finesse
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${SelectObject}    timeout=20s
    RPA.Browser.Selenium.Click Element    ${SelectObject}
    RPA.Browser.Selenium.Input Text    ${SelectObject}    Khách Hàng
    RPA.Browser.Selenium.Press Keys    ${SelectObject}    ENTER
    Sleep    5s
    RPA.Browser.Selenium.Click Element    ${MappingUser}

    Open Workbook    ${EXCEL_PATH}
    ${rows}=    Read Worksheet As Table    header=True    name=${SheetName}
    FOR    ${row}    IN    @{rows}
        ${tên}=    Get From Dictionary    ${row}    tên
        ${họ}=    Get From Dictionary    ${row}    họ
        ${email}=    Get From Dictionary    ${row}    email
        RPA.Browser.Selenium.Wait Until Element Is Visible    ${UserName}    timeout=30s
        Sleep    5s
        RPA.Browser.Selenium.Input Text    ${UserName}    ${họ}
        RPA.Browser.Selenium.Click Element    ${UserName}
        RPA.Browser.Selenium.Press Keys    ${UserName}    ENTER
        RPA.Browser.Selenium.Input Text    ${AgentName}    ${họ}
        RPA.Browser.Selenium.Input Text    ${Extension}    ${họ}
        RPA.Browser.Selenium.Click Element    //*[@id="rc-tabs-0-panel-mapping-user"]/form/button
    END
