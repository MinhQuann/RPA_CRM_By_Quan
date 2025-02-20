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

Validate_Value_ByCS_Case1a
    [Arguments]    ${Actual_Value_SLA Status_locator}    ${Status_SLA_name_locator}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Actual_Value_SLA Status_locator}    timeout=30s
    ${Actual_Value_SLA Status}    Get Text Value By Xpath    ${Actual_Value_SLA Status_locator}
    ${Actual_Value_SLA Status_name}    Get Text Value By Xpath    ${Status_SLA_name_locator}
    ${NewStart_locator_}    Get Text Value By Xpath    ${NewStart_locator}
    Run Keyword And Continue On Failure
    ...    Should Be Equal As Strings
    ...    ${Actual_Value_SLA Status}
    ...    ${Expected_Value_SLA Status_case1a}
    Run Keyword And Continue On Failure
    ...    Should Be Equal As Strings
    ...    ${Actual_Value_SLA Status_name}
    ...    ${Expected_Value_SLA name}
    Run Keyword And Continue On Failure    Should Not Be Empty    ${NewStart_locator}
    RPA.Browser.Selenium.Capture Page Screenshot
    Log    ActualResult: ${Actual_Value_SLA Status}
    Log    ActualResult: ${Actual_Value_SLA Status_name}
    Log    ExpectedResult: ${Expected_Value_SLA Status_case1a}
    Log    ExpectedResult: ${Expected_Value_SLA name}
    Log    NewStart: ${NewStart_locator_}

Clickbtn_CsClose_case1b
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${CS_Close_Btn_locator}    timeout=30s
    RPA.Browser.Selenium.Click Element    ${CS_Close_Btn_locator}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Submit_DynamicBTN CS Close_locator}    timeout=30s
    RPA.Browser.Selenium.Click Element    ${Submit_DynamicBTN CS Close_locator}
    RPA.Browser.Selenium.Reload Page

Validate_Value_ByCS_Case1b
    [Arguments]    ${Actual_value_status}    ${Actual_value_assignTo}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Status_locator}    timeout=30s
    Sleep    4s
    ${Actual_value_status}    Get Text Value By Xpath    ${Status_locator}
    ${Actual_value_assignTo}    Get Text Value By Xpath    ${Assignto_locator}
    ${Actual_value_closeDate}    Get Text Value By Xpath    ${CloseDate_locator}
    ${Actual_value_newEnd}    Get Text Value By Xpath    ${NewEnd_locator}
    Run Keyword And Continue On Failure
    ...    Should Be Equal As Strings
    ...    ${Actual_value_status}
    ...    ${Expected_value_status}
    Run Keyword And Continue On Failure
    ...    Should Be Equal As Strings
    ...    ${Actual_value_assignTo}
    ...    ${Expected_Value_AssignTo}
    Run Keyword And Continue On Failure    Should Not Be Empty    ${Actual_value_closeDate}
    Run Keyword And Continue On Failure    Should Not Be Empty    ${Actual_value_newEnd}
    RPA.Browser.Selenium.Capture Page Screenshot
    Log    ActualResult: ${Actual_value_status}
    Log    ActualResult: ${Actual_value_assignTo}
    Log    ExpectedResult: ${Expected_value_status}
    Log    ExpectedResult: ${Expected_Value_AssignTo}
    Log    ActualResult: ${Actual_value_closeDate}
    Log    ActualResult: ${Actual_value_newEnd}
