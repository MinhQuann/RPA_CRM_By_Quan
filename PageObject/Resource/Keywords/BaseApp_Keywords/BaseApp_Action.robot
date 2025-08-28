*** Settings ***
Resource    ../../../Resource/Keywords/Common_keywords.robot
Resource    ../../../Resource/Locators/BaseApp_Locators/CallCenter_Locators.robot
Resource    ../../../Resource/Locators/BaseApp_Locators/LoginPage_Locators.robot
Resource    ../../../Data/Data.robot
Library     SeleniumLibrary
Library     RPA.Browser.Selenium
Library     random
Library     Collections
Library     BuiltIn


*** Variables ***
${BASE_URL}    https://uat.basebs.vn
${API_PATH}    /crmapi/expose-api/execute-create?tenant_id=tnt_basebsdemoyopmailcom_66797717&object_id=obj_contact_00000001&setting_id=68943bee81308e55594bdeb6
${TOKEN}    Bearer eyJ0eXAiOiJKV1QiLC...

*** Keywords ***
Create Contact API
    [Arguments]    ${first_name}    ${street_name}    ${cif}    ${phone}    ${email}    ${CN}    ${NgayCap}    ${VIP}    ${IDCCD}

    ${payload}=    Set Variable    {
    ...    "fld_contact_first_name_00000001": "${first_name}",
    ...    "fld_contact_street_00000001": "${street_name}",
    ...    "fld_contact_cif_00000001": "${cif}",
    ...    "fld_contact_phone_00000001": "${phone}",
    ...    "fld_contact_email_00000001": "${email}",
    ...    "fld_chi_nhanh_01": "${CN}",
    ...    "fld_ngay_capcccd_01": "${NgayCap}",
    ...    "fld_vip_56318847": "${VIP}",
    ...    "fld_so_idcccd_01": "${IDCCD}" }

    &{headers}=    Create Dictionary
    ...    Content-Type=application/json
    ...    Authorization=${TOKEN}

    Create Session    api_session    ${BASE_URL}    headers=${headers}    verify=False

    ${response}=    POST On Session
    ...    api_session
    ...    ${API_PATH}
    ...    json=${payload}

    ${timestamp}=    Get Time    result_format=%Y-%m-%d %H:%M:%S

    ${response_body}=    Convert To String    ${response.content}
    ${status_code}=     Convert To String    ${response.status_code}
    ${log_message}=     Catenate
    ...    \n===========================
    ...    \n[${timestamp}] - API Create Contact
    ...    \nStatus Code: ${status_code}
    ...    \nPayload: ${payload}
    ...    \nResponse Body: ${response_body}
    ...    \n===========================\n

    Log To Console    ${log_message}
    Append To File    ../../Data/contact_api_log.txt    ${log_message}

    # Optional: Fail explicitly if status code >= 400
    Run Keyword If    '${status_code}' >= '400'    Fail    ❌ API call failed with status ${status_code}


*** Tasks ***
API_CREATE_CONTACT
    Create Contact API    ABC    ABC    ABC    0906453331    quanbnm@basebs.com    CN-123    2025-08-07    YES    12314125