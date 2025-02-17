*** Settings ***
Resource    ../../../../PageObject/Resource/Locators/BaseApp_Locators/UserPage_Locators.robot
Resource    ../../../../PageObject/Resource/Keywords/Common_keywords.robot
Library     SeleniumLibrary
Library     RPA.Browser.Selenium
Library     RPA.Excel.Files
Library     RPA.Excel.Application
Library     Collections


*** Keywords ***
Add User
   RPA.Excel.Files.Open Workbook    D:/RPA-CRM/ucrm-testing/PageObject/Data/DataUserEx.xlsx
    ${rows}=    Read Worksheet As Table    header=True    name=Trang tính1
    FOR    ${row}    IN    @{rows}
        ${tên}=    Get From Dictionary    ${row}    tên
        ${họ}=    Get From Dictionary    ${row}    họ
        ${email}=    Get From Dictionary    ${row}    email
        sleep    2s
        RPA.Browser.Selenium.Wait Until Element Is Visible    ${AddUser}
        RPA.Browser.Selenium.Click Button    ${AddUser}
        RPA.Browser.Selenium.Input Text    ${Firstname}    ${tên}
        RPA.Browser.Selenium.Input Text    ${Lastname}    ${họ}
        RPA.Browser.Selenium.Input Text    ${EmailLogin}    ${email}@yopmail.com
        RPA.Browser.Selenium.Input Text    ${Password}    12345678x@X
        RPA.Browser.Selenium.Input Text    ${ConfirmPassword}    12345678x@X
        RPA.Browser.Selenium.Input Text    ${Role}    CallcenterBVBANK
        RPA.Browser.Selenium.Press Keys    ${Role}    ENTER
        RPA.Browser.Selenium.Input Text    ${ReportTo}    Nguyễn Thị Quỳnh Như
        RPA.Browser.Selenium.Click Element    ${ReportTo}
        RPA.Browser.Selenium.Press Keys    ${ReportTo}    ENTER
        RPA.Browser.Selenium.Click Button    ${Save}
    END
