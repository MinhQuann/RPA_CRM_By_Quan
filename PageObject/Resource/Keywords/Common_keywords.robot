*** Settings ***
Library     RPA.Browser.Selenium
Library     RPA.Excel.Files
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


*** Keywords ***
Try Click Element Or Execute JavaScript_Xpath
    [Arguments]    ${xpath}
    TRY
        # Lấy phần tử bằng XPath
        ${element}=    RPA.Browser.Selenium.Get WebElement    ${xpath}
        # Thử click trực tiếp vào phần tử
        RPA.Browser.Selenium.Click Element    ${element}
        Log To Console    Successfully clicked element with xpath: ${xpath}.
    EXCEPT    ElementNotInteractableException
        # Nếu không click được thì fallback sang JavaScript
        Log To Console    Failed to click element with xpath: ${xpath}, using JavaScript instead.
        RPA.Browser.Selenium.Execute Javascript
        ...    var element = document.evaluate(arguments[0], document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue;
        ...    if (element) { element.click(); }
        ...    ${xpath}
    END

Try Input Text Or Execute JavaScript_Xpath
    [Arguments]    ${xpath}    ${text}
    TRY
        ${element}=    RPA.Browser.Selenium.Get WebElement    ${xpath}
        RPA.Browser.Selenium.Input Text    ${xpath}    ${text}
    EXCEPT    ElementNotInteractableException
        Log To Console    Failed to input text with xpath: ${xpath}, using JavaScript instead.
        RPA.Browser.Selenium.Execute Javascript
        ...    var element = document.evaluate(arguments[0], document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue;
        ...    if (element) { element.value = arguments[1]; }
        ...    ${xpath}
        ...    ${text}
    END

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
    ...    ${CallStartTime}
    ...    ${EndTime}
    &{PAYLOADRINGING}=    Create Dictionary
    ...    LinkedID=${LinkedID}
    ...    CallPhone=${PhoneNumber}
    ...    CallConnectTime=
    ...    CallStatus=${CallStatus}
    ...    Username=${ExtensionID}
    ...    ExtentionID=${ExtensionID}
    ...    InOutCall=${Direction}
    IF    '${CallStatus}' == 'RINGING'
        Set To Dictionary    ${PAYLOADRINGING}    CallStartTime=${CallStartTime}
    END
    ${start_time}=    Get Time    epoch
    IF    '${CallStatus}' == 'SUCCESS'
        Set To Dictionary    ${PAYLOADRINGING}    CallEndTime=${EndTime}
    END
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
