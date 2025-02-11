*** Settings ***
Resource    ../../Locators/ACFC_Locators/ObjCase_ACFC_Locators.robot
Library     RPA.Browser.Selenium


*** Keywords ***
Create New Record_TYPELEVEL1=ECOM
    RPA.Browser.Selenium.Click Element    ${NewRecord}
    RPA.Browser.Selenium.Input Text    ${Brand}    ECOM
    RPA.Browser.Selenium.Press Keys    ${Brand}    Enter
    RPA.Browser.Selenium.Input Text    ${Subject}    Test
    RPA.Browser.Selenium.Input Text    ${Priority}    High
    RPA.Browser.Selenium.Press Keys    ${Priority}    Enter
    RPA.Browser.Selenium.Input Text    ${CaseOrigin}    eCom
    RPA.Browser.Selenium.Press Keys    ${CaseOrigin}    Enter
    RPA.Browser.Selenium.Input Text    ${TypeLevel1}    ECOM
    RPA.Browser.Selenium.Press Keys    ${TypeLevel1}    Enter
    Sleep    2s
    RPA.Browser.Selenium.Input Text    ${TypeLevel2}    Khiếu nại
    RPA.Browser.Selenium.Press Keys    ${TypeLevel2}    Enter
    Sleep    2s
    RPA.Browser.Selenium.Input Text    ${TypeLevel3}    Bị Hủy đơn hàng
    RPA.Browser.Selenium.Press Keys    ${TypeLevel3}    Enter
    Sleep    2s
    RPA.Browser.Selenium.Click Element    ${CustomerIDCRM_Searchbtn}
    RPA.Browser.Selenium.Input Text    ${CustomerIDCRM_SearchInput}    CON12362190
    RPA.Browser.Selenium.Press Keys    ${CustomerIDCRM_SearchInput}    Enter
