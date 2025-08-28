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
# *** Tasks ***
# RPACallAPI_Finesse
#    ${CallStartTime}=    Get Current Time_CRM
#    ${sleep_time}=    Random_number    5    60
#    Log To Console    message: ${CallStartTime}
#    RPACallAPI_Finesse    100011132324245    99    RINGING    0    0906453332    ${CallStartTime}    ${CallEndTime}
#    Sleep    ${sleep_time}s
#    Log To Console    message: ${sleep_time}
#    RPACallAPI_Finesse    100011132324245    99    ANSWER    0    0906453332    ${CallStartTime}    ${CallEndTime}
#    Sleep    60s
#    Log To Console    message: ${sleep_time}
#    ${CallEndTime}=    Get Current Time_CRM
#    Log To Console    message: ${CallEndTime}
#    RPACallAPI_Finesse    100011132324245    99    SUCCESS    0    0906453332    ${CallStartTime}    ${CallEndTime}


*** Keywords ***
# How many calls currently and how long does the Popup tab display
How many calls currently and how long does the Popup tab display
    [Arguments]    ${extension}    ${CallConCurent}
    FOR    ${i}    IN RANGE    ${CallConCurent}
        ${LINKEDID RANDOM}=    random_number    1    1000000000
        ${RANDOMPHONE}=    Generate_Phone
        ${CallStartTime}=    Get Current Time_CRM
        ${CallEndTime}=    Get Current Time_CRM
        Log To Console    Phone= ${RANDOMPHONE}
        Log To Console    LinkedID= ${LINKEDID RANDOM}
        Log To Console    Extension= ${extension}
        Sleep    5s
        RPACallAPI_Finesse
        ...    ${LINKEDID RANDOM}
        ...    ${extension}
        ...    RINGING
        ...    0
        ...    ${RANDOMPHONE}
        Wait For Element To Appear Tab    ${ELEMENT_CLASS}    ${extension}    ${RANDOMPHONE}
        Wait For Element To Appear Component Contact    ${Component_Contact}
        Sleep    2s
        RPACallAPI_Finesse
        ...    ${LINKEDID RANDOM}
        ...    ${extension}
        ...    ANSWER
        ...    0
        ...    ${RANDOMPHONE}
        Sleep    30s
        ${CallEndTime2}=    Get Current Time_CRM
        RPACallAPI_Finesse
        ...    ${LINKEDID RANDOM}
        ...    ${extension}
        ...    SUCCESS
        ...    0
        ...    ${RANDOMPHONE}
    END

How Many User Login And Call API
    [Arguments]    ${number_users}    ${callcurrent}
    ${extension}=    Get From List    ${Extension2}    ${number_users}
    RPA.Browser.Selenium.Open Headless Chrome Browser    ${urlCTI}
    # RPA.Browser.Selenium.Open Browser    ${urlCTI}    chrome
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${BtnLoginOutSide}    timeout=20s
    RPA.Browser.Selenium.Click Element    ${BtnLoginOutSide}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${EmaiLogin}
    ${email}=    Set Variable    user${extension}@yopmail.com
    RPA.Browser.Selenium.Input Text    ${EmaiLogin}    ${email}
    Log    Email nè : ${email}
    RPA.Browser.Selenium.Input Text    ${Pwdlogin}    12345678x@X

    RPA.Browser.Selenium.Click Element    ${Clickbtnlogin}
    # RPA.Browser.Selenium.Wait Until Element Is Visible
    # ...    //div[@class='ant-empty-description']/p[text()='Hiện chưa có cuộc gọi']
    # ...    timeout=30s
    Log To Console    Login Success with extension: ${email}
    How many calls currently and how long does the Popup tab display    ${extension}    ${callcurrent}

How Many User Login And Call API_OPEN
    [Arguments]    ${number_users}    ${callcurrent}
    ${extension}=    Get From List    ${Extension2}    ${number_users}
    # RPA.Browser.Selenium.Open Headless Chrome Browser    ${urlCTI}
    RPA.Browser.Selenium.Open Browser    ${urlCTI}    chrome
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${BtnLoginOutSide}    timeout=20s
    RPA.Browser.Selenium.Click Element    ${BtnLoginOutSide}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${EmaiLogin}
    ${email}=    Set Variable    user${extension}@yopmail.com
    RPA.Browser.Selenium.Input Text    ${EmaiLogin}    ${email}
    Log    Email nè : ${email}
    RPA.Browser.Selenium.Input Text    ${Pwdlogin}    12345678x@X
    RPA.Browser.Selenium.Click Element    ${Clickbtnlogin}
    # RPA.Browser.Selenium.Wait Until Element Is Visible
    # ...    //div[@class='ant-empty-description']/p[text()='Hiện chưa có cuộc gọi']
    # ...    timeout=30s
    Log To Console    Login Success with extension: ${email}
    Sleep    2s
    How many calls currently and how long does the Popup tab display    ${extension}    ${callcurrent}

Wait For Element To Appear Tab
    [Arguments]    ${locator}    ${extensions}    ${Phone}
    ${start_time}=    Get Current Time
    Run Keyword And Continue On Failure
    ...    RPA.Browser.Selenium.Wait Until Element Is Visible
    ...    ${locator}
    ...    timeout=20s
    ${end_time}=    Get Current Time
    RPA.Browser.Selenium.Capture Page Screenshot
    ${duration}=    Measure Elapsed Time    ${start_time}    ${end_time}
    Log To Console    Thời gian xuất hiện tab: ${duration} giây | Extension: ${extensions} | Số ĐT: ${Phone}
    Log    Thời gian xuất hiện tab: ${duration} giây | Extension: ${extensions} | Số ĐT: ${Phone}

Wait For Element To Appear Component Contact
    [Arguments]    ${locator}
    ${start_time}=    Get Current Time
    Run Keyword And Continue On Failure
    ...    RPA.Browser.Selenium.Wait Until Element Is Visible
    ...    ${locator}
    ...    timeout=20s
    ${end_time}=    Get Current Time
    RPA.Browser.Selenium.Capture Page Screenshot
    ${duration}=    Measure Elapsed Time    ${start_time}    ${end_time}
    Log To Console    Thời gian xuất hiện tab: ${duration} giây
    Log    Thời gian xuất hiện tab: ${duration} giây

Get Current Time
    ${current_time}=    Evaluate    time.time()    modules=time
    RETURN    ${current_time}
Measure Elapsed Time
    [Arguments]    ${start_time}    ${end}
    ${elapsed}=    Evaluate    (float(${end}) - float(${start_time}))
    RETURN    ${elapsed}

Verify Popup displays
    [Arguments]    ${PhoneNumberCalling_IN}
    ${LINKEDID RANDOM}=    random_number    1    1000000000
    RPACallAPI_CALL_BASECTI    ${LINKEDID RANDOM}    13004    RINGING    1    ${PhoneNumberCalling_IN}    01c04cb0-dc1c-4144-953f-e49360d31fda    
    Sleep     20s
    RPACallAPI_CALL_BASECTI    ${LINKEDID RANDOM}    13004    ANSWER    1    ${PhoneNumberCalling_IN}    01c04cb0-dc1c-4144-953f-e49360d31fda    
    Sleep    20s
    Run Keyword And Ignore Error    RPA.Browser.Selenium.Wait Until Element Is Visible    ${NewCustomerName_tabCall}    timeout=20s
    RPACallAPI_CALL_BASECTI     ${LINKEDID RANDOM}    13004    SUCCESS    1    ${PhoneNumberCalling_IN}    01c04cb0-dc1c-4144-953f-e49360d31fda   
    ${Popup_Status}    Run Keyword And Return Status     RPA.Browser.Selenium.Element Should Be Visible    ${NewCustomerName_tabCall}
    Log To Console    abc: ${Popup_Status}
    Run Keyword If    '${Popup_Status}'=='False'    RPA.Browser.Selenium.Capture Page Screenshot
    Run Keyword If    '${Popup_Status}'=='False'     Fail    Popup "New Customer" không hiển thị đúng sau khi call API với số: ${PhoneNumberCalling_IN}
    Log    Popup "New Customer" đã hiển thị thành công với số điện thoại: ${PhoneNumberCalling_IN}

Verify Contact Popup with NewCustomer And Agent Update Information with phone number: 
    [Arguments]    ${PhoneNumberCalling_IN}
    ${LINKEDID RANDOM}=    random_number    1    1000000000
    RPACallAPI_CALL_BASECTI    ${LINKEDID RANDOM}    13004    RINGING    1    ${PhoneNumberCalling_IN}    01c04cb0-dc1c-4144-953f-e49360d31fda
    Sleep    2s
    ${NewCustomer_Text}=    Get Text Value By Xpath    ${NewCustomerName_tabCall}
    ${is_correct}=    Run Keyword And Return Status    Should Be Equal As Strings    ${NewCustomer_Text.strip()}    New Customer
    Run Keyword If    '${is_correct}'=='False'    RPA.Browser.Selenium.Capture Page Screenshot
    Run Keyword If    '${is_correct}'=='False'    Fail    Giá trị lấy ra từ popup không đúng! Expected: "New Customer" nhưng thực tế nhận được là "${NewCustomer_Text}"
    
    #Validate Agent Update Customer Information
    Hover And Click Dropdown By ID    ${Settings}    ucrm_multiDetails_EDITRECORD
    Clear Input Completely and Set New Value    id:fld_contact_first_name_00000001_form_interaction    Minh Quân
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${SaveContact}
    RPA.Browser.Selenium.Click Button    ${SaveContact}
    Sleep    5s

    




    
    








