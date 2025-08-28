*** Settings ***
Library     RPA.Browser.Selenium
Library     RPA.Excel.Application
Library     Collections
Library     RequestsLibrary
Library     SeleniumLibrary
Library     RPA.Browser.Selenium
Library     String
Library     Collections
Library     random
Library     OperatingSystem
Library     DateTime
Library     Process
Resource    ../../Data/Data_test.robot


*** Variables ***
# ${API_URL_CTI}      https://lab.connect247.vn/ucrmapi-cti/cti/call-data
# &{HEADERS_CTI}      Content-Type=application/json
${API_URL_CTI}      https://lab.connect247.vn/ucrmapi-ver3/finesse-integration/handle-response-from-server
&{HEADERS_CTI}      Content-Type=application/x-www-form-urlencoded

${API_URL_FIN}      https://lab.connect247.vn/ucrmapi-cti/finesse-integration/handle-response-from-server
&{HEADERS_FIN}      Content-Type=application/x-www-form-urlencoded

${API_URL_C247Std_Labv3}    https://lab.connect247.vn/ucrmapi-ver3/cti/call-data
&{HEADERS_C247std}         Content-Type=application/json



*** Keywords ***
RPACallAPI_Finesse
    [Arguments]
    ...    ${LinkedID}
    ...    ${ExtensionID}
    ...    ${CallStatus}
    ...    ${Direction}
    ...    ${PhoneNumber}
    # ...    ${CallStartTime}
    # ...    ${EndTime}
    &{PAYLOADRINGING}=    Create Dictionary
    ...    LinkedID=${LinkedID}
    ...    CallPhone=${PhoneNumber}
    ...    CallConnectTime=
    ...    CallStatus=${CallStatus}
    ...    Username=${ExtensionID}
    ...    ExtentionID=${ExtensionID}
    ...    InOutCall=${Direction}
    # IF    '${CallStatus}' == 'RINGING'
    #    Set To Dictionary    ${PAYLOADRINGING}    CallStartTime=${CallStartTime}
    # END
    # IF    '${CallStatus}' == 'SUCCESS'
    #    Set To Dictionary    ${PAYLOADRINGING}    CallEndTime=${EndTime}
    # END
    ${start_time}=    Get Time    epoch
    Create Session    api_session    ${API_URL_FIN}    headers=&{HEADERS_FIN}    verify=False
    ${response}=    Post Request    api_session    ${API_URL_FIN}    data=&{PAYLOADRINGING}
    ${end_time}=    Get Time    epoch
    ${elapsed_time2}=    Subtract Time From Date    ${end_time}    ${start_time}    result_format=%S.%f
    Log To Console    Response: ${response} | Time taken: ${elapsed_time2} seconds

RPACallAPI_CALL_C247
    [Arguments]    ${LinkedID}    ${ExtentionID}    ${CallStatus}    ${Direction}    ${PhoneNumber}  ${CompanyUID}
    ${PAYLOADRINGING}=    Set Variable
    ...    {"LinkedID": "${LinkedID}", "QueueID": "", "CallPhone": "${PhoneNumber}", "CallStartTime": "2024-07-22 11:30:34", "CallConnectTime": "", "CallEndTime": "", "CallStatus": "${CallStatus}", "TotalDuration": "0", "BillDuration": "0", "Hotline": "", "ExtentionID": "${ExtentionID}", "InOutCall": "${Direction}", "CompanyUID": "${CompanyUID}", "DepartmentUID": "", "CallHoldStartTime": "", "CallHoldEndTime": "", "ExtentionTransfer": "", "TypeCall": "0", "ReasonCode": "", "ReasonName": "", "uniqueID": "1721622634.1910"}

    ${start_time}=    Get Time    epoch
    Create Session
    ...    api_session
    ...    ${API_URL_C247Std_Labv3}
    ...    headers=&{HEADERS_C247std}
    ${response}=    POST On Session
    ...    api_session
    ...    url=${API_URL_C247Std_Labv3}
    ...    data=${PAYLOADRINGING}
    ${end_time}=    Get Time    epoch
    ${elapsed_time}=    Subtract Time From Date    ${end_time}    ${start_time}    result_format=%S.%f
    Log To Console    Response: ${response} | Time taken: ${elapsed_time} seconds



RPACallAPI_CALL_BASECTI
    [Arguments]    ${LinkedID}    ${ExtentionID}    ${CallStatus}    ${Direction}    ${PhoneNumber}  ${CompanyUID}
    &{PAYLOADRINGING}=    Create Dictionary
    ...    LinkedID=${LinkedID}
    ...    CallPhone=${PhoneNumber}
    ...    CallConnectTime=
    ...    CallStatus=${CallStatus}
    ...    Username=${ExtentionID}
    ...    ExtentionID=${ExtentionID}
    ...    InOutCall=${Direction}
   IF    '${CallStatus}' == 'RINGING'
        ${CallStartTime}=     Get Current Time_CRM
        Set To Dictionary    ${PAYLOADRINGING}        CallStartTime=${CallStartTime}
        Set Suite Variable     ${GLOBAL_CALL_START_TIME}    ${call_start_time}
    END
    IF    '${CallStatus}' == 'SUCCESS'
        ${call_end_time}=    Get Current Time_CRM
        Set To Dictionary    ${PAYLOADRINGING}        CallEndTime=${call_end_time}
        Set To Dictionary    ${PAYLOADRINGING}   CallStartTime=${GLOBAL_CALL_START_TIME}
    END
    ${start_time}=    Get Time    epoch
    Create Session    api_session    ${API_URL_CTI}     headers=&{HEADERS_CTI}    verify=False
    ${response}=    Post Request    api_session    ${API_URL_CTI}     data=&{PAYLOADRINGING}
    ${end_time}=    Get Time    epoch
    ${elapsed_time2}=    Subtract Time From Date    ${end_time}    ${start_time}    result_format=%S.%f
    Log To Console    Response: ${response} | Time taken: ${elapsed_time2} seconds


RPACallAPI_TRANSFER_BASECTI
    [Arguments]    ${LinkedID_B}  ${UserName_B}   ${Company_ID}  ${CallPhone}  ${ExtentionID_B}  ${UserName_A}  ${LinkedID_A}    ${TransferTime} 
    &{payload_transfer}=    Create Dictionary        
    ...    LinkedID=${LinkedID_B}
    ...    CallStatus=TRANSFER
    ...    Username=${UserName_B}
    ...    InOutCall=0
    ...    CompanyUID=${Company_ID}
    ...    TypeCall=0
    ...    CallPhone=${CallPhone}
    ...    ExtensionID=${ExtentionID_B}
    ...    CallTransferId=${LinkedID_A}
    ...    ExtentionTransfer=${UserName_A}
    ...    HotLine=""
    ...    CallStartTime=  Get Current Time_CRM    ${TransferTime_}
    ...    ReasonCode=0
    ...    ReasonName=TRANSFER
    ${start_time}=    Get Time    epoch
    Create Session    session_transfer     ${API_URL_CTI}    headers=&{HEADERS_CTI}    verify=False
    ${response}=      Post Request        session_transfer     ${API_URL_CTI}    json=&{payload_transfer}
    ${end_time}=      Get Time    epoch
    ${elapsed_time}=  Evaluate    ${end_time} - ${start_time}
    Log To Console    Transfer API Response Status: ${response.status_code}
    Log To Console    Transfer API Response Body: ${response.content}
    Log To Console    API Call Time Taken: ${elapsed_time}s


Random_number
    [Arguments]    ${min}    ${max}
    ${random_number}=    Evaluate    random.randint(${min}, ${max})
    RETURN    ${random_number}

Generate_Phone
    ${prefix}=    Set Variable    090
    ${phone_number}=    Random_number    10000000    99999999
    ${phone}=    Set Variable    ${prefix}${phone_number}
    RETURN    ${phone}
    Log To Console    message: ${phone}

Generate_Random_Email
    ${EmailName}=    Evaluate    random.choice(${EmailName})
    ${EmailNameMiddle}=    Evaluate    random.choice(${EmailNameMiddle})
    ${Email_Domanins}=    Evaluate    random.choice(${Email_Domanins})
    ${full_email}=    Set Variable    ${EmailName}${EmailNameMiddle}${Email_Domanins}
    RETURN    ${full_email}

Generate_Random_Gender
    ${Gender}=    Evaluate    random.choice(${Gender})
    ${Gender_}=    Set Variable    ${Gender}
    RETURN    ${Gender_}

Get Current Time_CRM
    ${current_time}=    Get Current Date    result_format=%Y-%m-%d %H:%M:%S
    RETURN    ${current_time}

Click Random Element From Linking List
    [Arguments]    ${xpath}    ${xpath_save}    ${xpath_radiopbtn}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${xpath}    timeout=20s
    ${elements}=    RPA.Browser.Selenium.Get WebElements    ${xpath}
    Log To Console    abc:${elements}
    ${count}=    Get Length    ${elements}
    Log To Console    abc:${count}
    ${random_index}=    Evaluate    random.randint(0, ${count} - 1)    modules=random
    ${random_element}=    Get From List    ${elements}    ${random_index}
    RPA.Browser.Selenium.Click Element    ${xpath_radiopbtn}
    RPA.Browser.Selenium.Click Element    ${xpath_save}

Get Text Value By Xpath
    [Arguments]    ${xpath}
    ${text}=    RPA.Browser.Selenium.Get Text    ${xpath}
    RETURN    ${text}

Get 1st _ID at listview
    [Arguments]    ${xpath}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${xpath}    timeout=20s
    ${1stID}=    RPA.Browser.Selenium.Get Element Attribute    ${xpath}    id
    Log To Console    ID of the first <tr> is: ${1stID}
    RETURN    ${1stID}

Open Consolidated View by
    [Arguments]    ${_ID}
    RPA.Browser.Selenium.Go To    https://lab.connect247.vn/ucrm-ver3/consolidated-view/obj_ticket_00000001/${_ID}

Try Clear Element Or Excute JavaScript_Xpath
    [Arguments]    ${xpath}
    TRY
        ${element}=    RPA.Browser.Selenium.Get WebElement    ${xpath}
        RPA.Browser.Selenium.Clear Element Text    ${xpath}
    EXCEPT    ElementNotInteractableException
        Log To Console    Failed to clear element with xpath: ${xpath}, using JavaScript instead.
        RPA.Browser.Selenium.Execute Javascript
        ...    var element = document.evaluate(arguments[0], document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue;
        ...    if (element) { element.value = ''; }
        ...    ${xpath}
    END

Hover And Click Dropdown By ID
    [Arguments]    ${hover_locator}    ${dropdown_item_id}

    RPA.Browser.Selenium.Mouse Over    ${hover_locator}

    Sleep    1s  

    ${locator}=    Set Variable    //li[@id="${dropdown_item_id}"]
    RPA.Browser.Selenium.Wait Until Element Is Visible    //li[@id="${dropdown_item_id}"]    timeout=10s
    RPA.Browser.Selenium.Click Element   //li[@id="${dropdown_item_id}"]
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${locator}    10s  
    RPA.Browser.Selenium.Wait Until Element Is Enabled    ${locator}    10s 

    RPA.Browser.Selenium.Scroll Element Into View    ${locator}

    ${element}=    RPA.Browser.Selenium.Get WebElement    ${locator}

    RPA.Browser.Selenium.Execute JavaScript     arguments[0].click();    ARGUMENTS    ${element}

Clear Input Completely and Set New Value
    [Arguments]    ${input_locator}    ${new_value}
    

    RPA.Browser.Selenium.Wait Until Element Is Visible    ${input_locator}    timeout=10s
    RPA.Browser.Selenium.Wait Until Element Is Enabled    ${input_locator}    timeout=10s
    
    ${input_element}=    RPA.Browser.Selenium.Get WebElement    ${input_locator}
    RPA.Browser.Selenium.Execute JavaScript    arguments[0].value = ''; arguments[0].dispatchEvent(new Event('input',{'bubbles':true}));    ARGUMENTS    ${input_element}
    Sleep    0.2s    
    RPA.Browser.Selenium.Execute JavaScript    arguments[0].value = arguments[1]; arguments[0].dispatchEvent(new Event('input',{'bubbles':true}));    ARGUMENTS    ${input_element}    ${new_value}
    Sleep    0.2s   