*** Settings ***
Resource    ../../../../PageObject/Resource/Locators/BaseApp_Locators/FinesseConfig_Locators.robot
Resource    ../../Keywords/Common_keywords.robot
Library     SeleniumLibrary
Library     RPA.Browser.Selenium
Library     RPA.Excel.Files
Library     Collections


*** Keywords ***
Add Config Finesse
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${SelectObject}    timeout=20s
    RPA.Browser.Selenium.Click Element    ${SelectObject}
    RPA.Browser.Selenium.Input Text    ${SelectObject}    Khách Hàng
    RPA.Browser.Selenium.Press Keys    ${SelectObject}    ENTER
    Sleep    5s
    RPA.Browser.Selenium.Click Element    ${MappingUser}

    Open Workbook    D:/RPA-CRM/ucrm-testing/PageObject/Data/DataUserEx.xlsx
    ${rows}=    Read Worksheet As Table    header=True    name=Trang tính1
    FOR    ${row}    IN    @{rows}
        ${tên}=    Get From Dictionary    ${row}    tên
        ${họ}=    Get From Dictionary    ${row}    họ
        ${email}=    Get From Dictionary    ${row}    email
        RPA.Browser.Selenium.Wait Until Element Is Visible    ${UserName}    timeout=30s
        Sleep    5s
        RPA.Browser.Selenium.Input Text    ${UserName}    ${họ} ${tên}
        RPA.Browser.Selenium.Click Element    ${UserName}
        RPA.Browser.Selenium.Press Keys    ${UserName}    ENTER
        RPA.Browser.Selenium.Input Text    ${AgentName}    ${họ}
        RPA.Browser.Selenium.Input Text    ${Extension}    ${họ}
        RPA.Browser.Selenium.Click Element    //*[@id="rc-tabs-0-panel-mapping-user"]/form/button
    END
