*** Settings ***
Resource    ../../Locators/ACFC_Locators/ObjCase_ACFC_Locators.robot
Resource    ../../Locators/ACFC_Locators/ObjCase_ACFC_ConsolidatedView_Locators.robot
Resource    ../../../Resource/Keywords/Common_keywords.robot
Library     RPA.Browser.Selenium


*** Variables ***
${Overlay}      div.ant-modal-body


*** Keywords ***
Create New Record_TYPELEVEL1=ECOM_TYPELEVEL2=
    [Arguments]    ${TypeLevel2=}
    Sleep    10s
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${NewRecord}    timeout=20s
    RPA.Browser.Selenium.Click Element    ${NewRecord}
    RPA.Browser.Selenium.Input Text    ${Brand}    ECOM
    RPA.Browser.Selenium.Press Keys    ${Brand}    ENTER
    RPA.Browser.Selenium.Input Text    ${Subject}    Test
    RPA.Browser.Selenium.Input Text    ${Priority}    High
    RPA.Browser.Selenium.Press Keys    ${Priority}    ENTER
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${CaseOrigin}    timeout=10s
    RPA.Browser.Selenium.Input Text    ${CaseOrigin}    eCom
    RPA.Browser.Selenium.Press Keys    ${CaseOrigin}    ENTER
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${TypeLevel1}    timeout=10s
    RPA.Browser.Selenium.Input Text    ${TypeLevel1}    ECOM
    RPA.Browser.Selenium.Press Keys    ${TypeLevel1}    ENTER
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${TypeLevel2}    timeout=10s
    RPA.Browser.Selenium.Input Text    ${TypeLevel2}    ${TypeLevel2=}
    RPA.Browser.Selenium.Press Keys    ${TypeLevel2}    DOWN
    RPA.Browser.Selenium.Press Keys    ${TypeLevel2}    ENTER
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${TypeLevel3}    timeout=10s
    RPA.Browser.Selenium.Input Text    ${TypeLevel3}    Bị Hủy đơn hàng
    RPA.Browser.Selenium.Press Keys    ${TypeLevel3}    ENTER
    Sleep    2s
    RPA.Browser.Selenium.Execute Javascript
    ...    document.querySelector("${Overlay}").scrollTop += document.querySelector("${Overlay}").clientHeight
    RPA.Browser.Selenium.Click Element    ${CustomerIDCRM_Searchbtn}
    Click Random Element From Linking List
    ...    ${CustomerIDCRM_Linkingview_table}
    ...    ${CustomerIDCRM_Linkingview_Save}
    ...    ${CustomerIDCRM_RadioBtn_Linkingview}
    # Sleep    2s
    RPA.Browser.Selenium.Click Element    ${Btn Save}

Validate_Value_ByCS_Case1
    [Arguments]    ${Actual_Value_SLA Status_locator}    ${Status_SLA_name_locator}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Actual_Value_SLA Status_locator}    timeout=30s
    ${Actual_Value_SLA Status}    Get Text Value By Xpath    ${Actual_Value_SLA Status_locator}
    ${Actual_Value_SLA Status_name}    Get Text Value By Xpath    ${Status_SLA_name_locator}
    ${NewStart_locator_}    Get Text Value By Xpath    ${NewStart_locator}
    Log To Console    ActualResult: ${Actual_Value_SLA Status}
    Should Be Equal As Strings    ${Actual_Value_SLA Status}    ${Expected_Value_SLA Status_case1}
    Should Be Equal As Strings    ${Actual_Value_SLA Status_name}    ${Expected_Value_SLA name}
    Should Not Be Empty    ${NewStart_locator}
    Log    ActualResult: ${Actual_Value_SLA Status}
    Log    ActualResult: ${Actual_Value_SLA Status_name}
    Log    ExpectedResult: ${Expected_Value_SLA Status_case1}
    Log    ExpectedResult: ${Expected_Value_SLA name}
    Log    NewStart: ${NewStart_locator_}
