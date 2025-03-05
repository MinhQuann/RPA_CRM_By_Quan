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
${API_URL_CTI}      https://lab.connect247.vn/ucrmapi-cti/cti/call-data
&{HEADERS_CTI}      Content-Type=application/json
${API_URL_FIN}      https://lab.connect247.vn/ucrmapi-cti/finesse-integration/handle-response-from-server
&{HEADERS_FIN}      Content-Type=application/x-www-form-urlencoded


# *** Tasks ***
# Test
#     FOR    ${i}    IN    1000
#         ${LINKEDID RANDOM}=    random_number    1    1000000000
#         ${RANDOMPHONE}=    Generate_Phone
#         RPACallAPI_Finesse    ${LINKEDID RANDOM}    99    RINGING    1    0908776552
        
#     END
    


*** Keywords ***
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
    ${current_time}=    Get Current Date    result_format=%d/%m/%Y, %H:%M:%S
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



