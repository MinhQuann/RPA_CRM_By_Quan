***Settings***  

Library     SeleniumLibrary
Library     Collections
Resource    ../../../../PageObject/Resource/Locators/BaseApp_Locators/ObjectManagement_Locators.robot
Resource    ../../../../PageObject/Resource/Locators/BaseApp_Locators/SettingsCRM_Locators.robot
Resource    ../../Keywords/Common_keywords.robot


*** Keywords ***
Add Group with group name
    [Arguments]    ${GroupName}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${AddGroup}    timeout=3s
    RPA.Browser.Selenium.Click Element   ${AddGroup}
    RPA.Browser.Selenium.Input Text    ${GroupName1}    ${GroupName}
    RPA.Browser.Selenium.Click Element   ${btnSaveGroup}

Add Object with Object name
    [Arguments]    ${ObjectName}     ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=3s
    RPA.Browser.Selenium.Input Text    ${objName}    ${ObjectName}
    Validate Object ID Auto Generated After Adding Object
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    RPA.Browser.Selenium.Click Element    ${btnSaveObject} 
    
Add Object with Object name to Group 1st
    [Arguments]    ${ObjectName}     ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=4s
    RPA.Browser.Selenium.Input Text    ${objName}    ${ObjectName}
    Validate Object ID Auto Generated After Adding Object
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    Sleep    2s
    Get Title of Group    ${TitleValueObject}
    Get Value    ${ValueObjectName} 

    RPA.Browser.Selenium.Click Element    (//button[span[text()='Save']])[1]
Add Object with object name to Group 1st that Turn on Embed iframe
    [Arguments]    ${ObjectName}     ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=4s
    RPA.Browser.Selenium.Input Text    ${objName}    ${ObjectName}
    Validate Object ID Auto Generated After Adding Object
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    Sleep     2s
    Get Title of Group    ${TitleValueObject}
    Get Value    ${ValueObjectName}
    Validate Iframe ON/OFF
    RPA.Browser.Selenium.Input Text    ${IFRAMEinPut}    https://www.youtube.com/
    RPA.Browser.Selenium.Click Element    (//button[span[text()='Save']])[1]

Add Object with object name to group 1st that Turn on Share To
    [Arguments]    ${ObjectName}     ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=4s
    RPA.Browser.Selenium.Input Text    ${objName}    ${ObjectName}
    Validate Object ID Auto Generated After Adding Object
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    Sleep     2s
    Get Title of Group    ${TitleValueObject}
    Get Value    ${ValueObjectName}
    Validate Share To ON/OFF
    Validate Iframe ON/OFF
    RPA.Browser.Selenium.Click Element    ${IFRAMEisON}
    RPA.Browser.Selenium.Click Element    (//button[span[text()='Save']])[1]


Add Object with object name to group 1st that Turn on SaveLog
    [Arguments]    ${ObjectName}     ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=4s
    RPA.Browser.Selenium.Input Text    ${objName}    ${ObjectName}
    Validate Object ID Auto Generated After Adding Object
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    Sleep     2s
    Get Title of Group    ${TitleValueObject}
    Get Value    ${ValueObjectName}
    Validate Iframe ON/OFF
    Validate SaveLog ON/OFF
    RPA.Browser.Selenium.Click Element    ${IFRAMEisON}
    RPA.Browser.Selenium.Click Element    (//button[span[text()='Save']])[1]

Add Object with object name to group 1st that Turn on SaveLog and Change "DeleteAfter"
    [Arguments]    ${ObjectName}     ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=4s
    RPA.Browser.Selenium.Input Text    ${objName}    ${ObjectName}
    Validate Object ID Auto Generated After Adding Object
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    Sleep     2s
    Get Title of Group    ${TitleValueObject}
    Get Value    ${ValueObjectName}
    Validate SaveLog ON/OFF
    RPA.Browser.Selenium.Click Element    (//input[@type='number' and contains(@class,'ant-input')])[2]
    RPA.Browser.Selenium.Press Keys      (//input[@type='number' and contains(@class,'ant-input')])[2]    CTRL+A
    RPA.Browser.Selenium.Press Keys       (//input[@type='number' and contains(@class,'ant-input')])[2]     BACKSPACE
    RPA.Browser.Selenium.Press Keys       (//input[@type='number' and contains(@class,'ant-input')])[2]     BACKSPACE    
    RPA.Browser.Selenium.Input Text    (//input[@type='number' and contains(@class,'ant-input')])[2]    20
    RPA.Browser.Selenium.Click Element    (//button[span[text()='Save']])[1]

Add Object with object name to group 1st that Turn on Embed iframe, Share To, SaveLog
    [Arguments]    ${ObjectName}     ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=4s
    RPA.Browser.Selenium.Input Text    ${objName}    ${ObjectName}
    Validate Object ID Auto Generated After Adding Object
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    Sleep     2s
    Get Title of Group    ${TitleValueObject}
    Get Value    ${ValueObjectName}
    Validate Iframe ON/OFF
    RPA.Browser.Selenium.Input Text    ${IFRAMEinPut}    https://www.youtube.com/
    Validate SaveLog ON/OFF
    Validate Share to On/OFF
    RPA.Browser.Selenium.Click Element    (//button[span[text()='Save']])[1]
Add Object with Object Name empty to group 1st
    [Arguments]    ${ObjectName}    ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=4s
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    RPA.Browser.Selenium.Click Element    (//button[span[text()='Save']])[1]

Add Object with Object ID empty to group 1st
    [Arguments]    ${ObjectName}    ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=4s
    RPA.Browser.Selenium.Input Text    ${objName}    ${ObjectName}
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    RPA.Browser.Selenium.Click Element       //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    CTRL+A
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Press Keys    //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]    BACKSPACE
    RPA.Browser.Selenium.Click Element    (//button[span[text()='Save']])[1]


Add Object with Prefix empty to group 1st
    [Arguments]    ${ObjectName}    ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=4s
    RPA.Browser.Selenium.Input Text    ${objName}    ${ObjectName}
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    RPA.Browser.Selenium.Click Element    (//button[span[text()='Save']])[1]
    ${status_input_prefix}=    Run Keyword And Return Status    RPA.Browser.Selenium.Element Should Be Visible    ${error_message_Noti_InputPrefix}
    IF    ${status_input_prefix}==False
        RPA.Browser.Selenium.Capture Page Screenshot
    END

Add Object with Start Sequence empty to group 1st
    [Arguments]    ${ObjectName}    ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=4s
    RPA.Browser.Selenium.Input Text    ${objName}    ${ObjectName}
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    RPA.Browser.Selenium.Click Element    (//button[span[text()='Save']])[1]
    ${status_input_startSequence}=    Run Keyword And Return Status    RPA.Browser.Selenium.Element Should Be Visible    ${error_message_Noti_InputStartSequence}
    IF    ${status_input_startSequence}==False
        RPA.Browser.Selenium.Capture Page Screenshot
    END

Add Object with Object Name exists to group 1st
    [Arguments]    ${ObjectName}    ${LabelIDName}    ${Prefix}    ${StartSequence}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=4s
    RPA.Browser.Selenium.Input Text    ${objName}    ${ObjectName}
    RPA.Browser.Selenium.Input Text    ${LabelIDName1}    ${LabelIDName}
    RPA.Browser.Selenium.Input Text    ${Prefix1}    ${Prefix}
    RPA.Browser.Selenium.Input Text    ${StartSequence1}    ${StartSequence}
    RPA.Browser.Selenium.Click Element    (//button[span[text()='Save']])[1]
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${error_message_Noti_InputObjectNameExist}       timeout=5s
    ${status_input_objectName}=    Run Keyword And Return Status    RPA.Browser.Selenium.Element Should Be Visible    ${error_message_Noti_InputObjectNameExist}
    IF    ${status_input_objectName}==False
        RPA.Browser.Selenium.Capture Page Screenshot
    END

Validate Object Name Error Messages
    ${overall_status}=    Set Variable    ${True}

    ${status_input_ID}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Wait Until Element Is Visible
    ...    xpath=//div[contains(@class,'ant-form-item-explain-error') and text()='Please input object ID!']    timeout=5s
    IF    ${status_input_ID}==False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END
    ${status_custom_id_error}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Wait Until Element Is Visible    xpath=//div[contains(@class,'ant-form-item-explain-error') and text()="Validation error on field 'custom_id'"]    timeout=5s
    IF    ${status_custom_id_error}==False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END


Validate Iframe ON/OFF
    ${overall_status}=    Set Variable    ${True}

    ${status_iframe_off}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Wait Until Element Is Visible    ${IFRAMEisOFF}    timeout=3s
    IF    ${status_iframe_off}==False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${status_input_not_visible}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Element Should Not Be Visible    ${IFRAMEinPut}
    IF    ${status_input_not_visible}==False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${status_click}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Click Element    ${IFRAMEisOFF}
    IF    ${status_click}==False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${status_iframe_on_visible}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Wait Until Element Is Visible    ${IFRAMEisON}    timeout=3s
    IF    ${status_iframe_on_visible}==False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${status_input_visible}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Wait Until Element Is Visible    ${IFRAMEinPut}    timeout=3s
    IF    ${status_input_visible}==False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

Validate Share to On/OFF
    ${overall_status}=    Set Variable    ${True}

    ${status}=    Run Keyword And Return Status    
    ...    RPA.Browser.Selenium.Wait Until Element Is Visible    ${ShareToisOFF}    timeout=5s
    IF    ${status} == False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${visible_ON}=    Run Keyword And Return Status    
    ...    RPA.Browser.Selenium.Element Should Not Be Visible    ${ShareToisON}
    IF    ${visible_ON} == False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${click_status}=    Run Keyword And Return Status    
    ...    RPA.Browser.Selenium.Click Element    ${ShareToisOFF}
    IF    ${click_status} == False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${visible_ON_afterClick}=    Run Keyword And Return Status    
    ...    RPA.Browser.Selenium.Wait Until Element Is Visible    ${ShareToisON}    timeout=3s
    IF    ${visible_ON_afterClick} == False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END


Validate SaveLog ON/OFF
    ${overall_status}=    Set Variable    ${True}

    ${status}=    Run Keyword And Return Status
    ...   RPA.Browser.Selenium.Wait Until Element Is Visible    ${SaveLogisOFF}    timeout=3s
    IF    ${status} == False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${visible_ON}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Element Should Not Be Visible    ${SaveLogisON}
    IF    ${visible_ON} == False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${visible_DeleteAfter}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Element Should Not Be Visible    ${DeleteAfter}
    IF    ${visible_DeleteAfter} == False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${click_status}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Click Element    ${SaveLogisOFF}
    IF    ${click_status} == False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${visible_DeleteAfter_AfterClick}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Wait Until Element Is Visible    ${DeleteAfter}    timeout=3s
    IF    ${visible_DeleteAfter_AfterClick} == False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END

    ${visible_SaveLogisOFF}=    Run Keyword And Return Status
    ...    RPA.Browser.Selenium.Wait Until Element Is Visible    ${SaveLogisOFF}    timeout=3s
    IF    ${visible_SaveLogisOFF} == False
        RPA.Browser.Selenium.Capture Page Screenshot
        ${overall_status}=    Set Variable    ${False}
    END
    
Verify the created group shows up successfully in Object Management and SideBar
    [Arguments]    ${GroupName}
    Sleep     5s
    RPA.Browser.Selenium.Wait Until Element Is Visible    locator=${DIVGroup}   timeout=3s
    ${xpath_new_group}  Set Variable    //div[@data-rbd-draggable-id="${GroupName}"]
    ${Element_displayed}   Run Keyword And Return Status  
    ...  RPA.Browser.Selenium.Wait Until Element Is Visible  ${xpath_new_group}     timeout=3s
    Run Keyword Unless    ${Element_displayed}    Fail    hông tìm thấy group mới có id: ${GroupName}
    ${Group}    RPA.Browser.Selenium.Get WebElements   ${DIVGroup}
    ${GroupCount}    Get Length    ${Group}
    Log    Ở đây có ${GroupCount} group nè
    Log    Group ${GroupName} đã được tạo thành công rồi nè
    Log To Console    Ở đây có ${GroupCount} group nè
    Log To Console    Group ${GroupName} đã được tạo thành công rồi nè

    # Verify Value SideBar
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Object}    timeout=3s
    RPA.Browser.Selenium.Click Element    ${Object}
    RPA.Browser.Selenium.Wait Until Element Is Visible    locator=${Object_Menu}    timeout=3s
    ${temp}    RPA.Browser.Selenium.Get WebElements    ${Object_Menu}
    ${temp_count}    Get Length    ${temp}
    Log To Console    Ở SideBar có ${temp_count} group
    Log    ${temp_count}
    Log    ${GroupCount}
    Run Keyword If    ${temp_count} != ${GroupCount}    Fail    Group không hiển thị trên SideBar
    Log To Console        Giá trị của Group trên SideBar: ${temp_count} = Group trên Object Management: ${GroupCount}
    ${texts}    Create List
    FOR    ${temp}    IN    @{temp}
        ${text}=    RPA.Browser.Selenium.Get Text    ${temp}
        ${textss}=     Remove String Using Regexp    ${text}    \\s*\\(.*?\\)
        Log    Sidebar element text: ${textss}
        Append To List    ${texts}    ${textss}
        Log To Console    message: ${texts}
    END
    Log To Console    message: ${texts}
    ${is_existing}=    Run Keyword And Return Status    List Should Contain Value    ${texts}    ${GroupName}
     Run Keyword Unless    ${is_existing}   
    ...     Fail   Group không hiển thị trên SideBar



Verify adding a group fails when the group name field is empty
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${error_message_Noti_InputValue}    timeout=3s
    ${error_message}    Get Text Value By Xpath    ${error_message_Noti_InputValue}
    Log    ${error_message}
    Run Keyword If    '${error_message}' != 'Please input group name!'    Fail    Error message không hiển thị khi không nhập group name
    RPA.Browser.Selenium.Click Element    ${btnCloseGroup}

Verify group hiding is successful with group having no objects
    [Arguments]    ${GroupName_Hide_NoObject}
    Sleep     2s
    RPA.Browser.Selenium.Wait Until Element Is Visible    (//img[@style='width: 15px; margin-left: 12px;'])[4]    timeout=3s
    RPA.Browser.Selenium.Click Element    (//img[@style='width: 15px; margin-left: 12px;'])[4]
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Object}     timeout=3s
    RPA.Browser.Selenium.Click Element    ${Object}
    RPA.Browser.Selenium.Wait Until Element Is Visible    locator=${Object_Menu}    timeout=3s
    ${temp}    RPA.Browser.Selenium.Get WebElements    ${Object_Menu}
    ${temp_count}    Get Length    ${temp}
    Log To Console    Ở SideBar có ${temp_count} group
    ${texts}    Create List
    FOR    ${temp}    IN    @{temp}
        ${text}=    RPA.Browser.Selenium.Get Text    ${temp}
        ${textss}=     Remove String Using Regexp    ${text}    \\s*\\(.*?\\)
        Log    Sidebar element text: ${textss}
        Append To List    ${texts}    ${textss}
        Log To Console    message: ${texts}
    END
    Log To Console    message: ${texts}
    Log To Console    message: ${texts}
    ${is_existing}=    Run Keyword And Return Status    List Should Not Contain Value    ${texts}    ${GroupName_Hide_NoObject}



Verify hide groups successfully with groups that already have objects
    [Arguments]    ${GroupName_Hide}
    RPA.Browser.Selenium.Reload Page
    RPA.Browser.Selenium.Wait Until Element Is Visible    (//img[@style='width: 15px; margin-left: 12px;'])[1]    timeout=4s
    RPA.Browser.Selenium.Click Element    (//img[@style='width: 15px; margin-left: 12px;'])[1]
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Object}    timeout=3s
    RPA.Browser.Selenium.Click Element    ${Object}
    RPA.Browser.Selenium.Wait Until Element Is Visible    locator=${Object_Menu}    timeout=3s
    ${temp}    RPA.Browser.Selenium.Get WebElements    ${Object_Menu}
    ${temp_count}    Get Length    ${temp}
    Log To Console    Ở SideBar có ${temp_count} group
    ${texts}    Create List
    FOR    ${temp}    IN    @{temp}
        ${text}=    RPA.Browser.Selenium.Get Text    ${temp}
        ${textss}=     Remove String Using Regexp    ${text}    \\s*\\(.*?\\)
        Log    Sidebar element text: ${textss}
        Append To List    ${texts}    ${textss}
        Log To Console    message: ${texts}
    END
    Log To Console    message: ${texts}
    ${is_existing}=    Run Keyword And Return Status    List Should Not Contain Value    ${texts}    ${GroupName_Hide}
    Run Keyword Unless    ${is_existing}    Fail    Group đã ẩn nhưng vẫn hiện ra ở SideBar 
    #Random CLick Hide Button
    # RPA.Browser.Selenium.Wait Until Element Is Visible    ${HideBtn}    timeout=10s
    # ${image_elements}    RPA.Browser.Selenium.Get WebElements    ${HideBtn}
    # ${image_count}    Get Length    ${image_elements}
    # Log    ${image_count}
    # ${random_index}=    Evaluate    random.randint(0, ${image_count}-1)    modules=random
    # ${random_element}=    Get From List    ${image_elements}    ${random_index}
    # RPA.Browser.Selenium.Click Element    ${random_element}
    # Log To Console    Đã click thẻ img số ${random_index + 1}/${image_count}.

Verify Successfully unhide groups with groups that do not have objects

    [Arguments]    ${GroupName_Unhide_NoObject}
    Sleep     2s
    RPA.Browser.Selenium.Wait Until Element Is Visible    (//img[@style='width: 15px; margin-left: 12px;'])[4]    timeout=3s
    RPA.Browser.Selenium.Click Element    (//img[@style='width: 15px; margin-left: 12px;'])[4]
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Object}     timeout=3s
    RPA.Browser.Selenium.Click Element    ${Object}
    RPA.Browser.Selenium.Wait Until Element Is Visible    locator=${Object_Menu}    timeout=3s
    ${temp}    RPA.Browser.Selenium.Get WebElements    ${Object_Menu}
    ${temp_count}    Get Length    ${temp}
    Log To Console    Ở SideBar có ${temp_count} group
    ${texts}    Create List
    FOR    ${temp}    IN    @{temp}
        ${text}=    RPA.Browser.Selenium.Get Text    ${temp}
        ${textss}=     Remove String Using Regexp    ${text}    \\s*\\(.*?\\)
        Log    Sidebar element text: ${textss}
        Append To List    ${texts}    ${textss}
        Log To Console    message: ${texts}
    END
    Log To Console    message: ${texts}
    Log To Console    message: ${texts}
    ${is_existing}=    Run Keyword And Return Status    List Should Contain Value    ${texts}    ${GroupName_Unhide_NoObject}
    Run Keyword Unless    ${is_existing}    Fail    Group không hiển thị trên SideBar
    RPA.Browser.Selenium.Click Element   ${Object}
    
Verify Successfully unhide groups with groups that have objects
    [Arguments]    ${GroupName_Unhide}
    RPA.Browser.Selenium.Wait Until Element Is Visible    (//img[@style='width: 15px; margin-left: 12px;'])[1]    timeout=4s
    RPA.Browser.Selenium.Click Element    (//img[@style='width: 15px; margin-left: 12px;'])[1]
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Object}    timeout=3s
    RPA.Browser.Selenium.Click Element    ${Object}
    RPA.Browser.Selenium.Wait Until Element Is Visible    locator=${Object_Menu}    timeout=3s
    ${temp}    RPA.Browser.Selenium.Get WebElements    ${Object_Menu}
    ${temp_count}    Get Length    ${temp}
    Log To Console    Ở SideBar có ${temp_count} group
    ${texts}    Create List
    FOR    ${temp}    IN    @{temp}
        ${text}=    RPA.Browser.Selenium.Get Text    ${temp}
        ${textss}=     Remove String Using Regexp    ${text}    \\s*\\(.*?\\)
        Log    Sidebar element text: ${textss}
        Append To List    ${texts}    ${textss}
        Log To Console    message: ${texts}
    END
    Log To Console    message: ${texts}
    ${is_existing}=    Run Keyword And Return Status    List Should Contain Value    ${texts}    ${GroupName_Unhide}
    RPA.Browser.Selenium.Click Element   ${Object}

Verify Delete group with group having no objects
    [Arguments]    ${GroupName_Delete}
    Sleep     2s
    RPA.Browser.Selenium.Wait Until Element Is Visible   //div[@data-rbd-drag-handle-draggable-id='DeleteGroup']/following-sibling::img      timeout=10s    
    RPA.Browser.Selenium.Click Element        //div[@data-rbd-drag-handle-draggable-id='DeleteGroup']/following-sibling::img
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${confirmDelbtn}    timeout=3s
    RPA.Browser.Selenium.Click Element    ${confirmDelbtn}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Object}    timeout=3s
    RPA.Browser.Selenium.Click Element    ${Object}
    RPA.Browser.Selenium.Wait Until Element Is Visible    locator=${Object_Menu}    timeout=3s
    ${temp}    RPA.Browser.Selenium.Get WebElements    ${Object_Menu}
    ${temp_count}    Get Length    ${temp}
    Log To Console    Ở SideBar có ${temp_count} group
    ${texts}    Create List
    FOR    ${temp}    IN    @{temp}
        ${text}=    RPA.Browser.Selenium.Get Text    ${temp}
        ${textss}=     Remove String Using Regexp    ${text}    \\s*\\(.*?\\)
        Log    Sidebar element text: ${textss}
        Append To List    ${texts}    ${textss}
        Log To Console    message: ${texts}
    END
    Log To Console    message: ${texts}
    ${is_existing}=    Run Keyword And Return Status    List Should Not Contain Value    ${texts}    ${GroupName_Delete}
    Run Keyword Unless    ${is_existing}    Fail    Group vẫn hiển thị trên SideBar sau khi xóa
    RPA.Browser.Selenium.Click Element   ${Object}


Validate Object ID Auto Generated After Adding Object
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${objName}    timeout=3s
    ${value}    RPA.Browser.Selenium.Get Element Attribute    ${ObjectID}    value
    Log    Object ID: ${value}
    Run Keyword If    '${value}' == ''    Fail    Object ID không được tạo tự động
    Set Suite Variable    ${value}

Validate Object ID Exist on UI
    [Arguments]     ${ObjectIDValue}
    ${locator}=    Set Variable    //a[@data-rbd-draggable-id='${ObjectIDValue}']
        RPA.Browser.Selenium.Wait Until Element Is Visible    ${locator}    timeout=10s
    ${is_present}=    RPA.Browser.Selenium.Is Element Visible    ${locator}
    Run Keyword Unless    ${is_present}    Fail    Object ID '${ObjectIDValue}' không xuất hiện trên UI sau khi save
    Log    Đã validate object ID '${ObjectIDValue}' tồn tại trên giao diện thành công
    Log To Console   Đã validate object ID '${ObjectIDValue}' tồn tại trên giao diện thành công

Verify successful object addition with valid information
    RPA.Browser.Selenium.Wait Until Element Is Visible    (//button[span[text()='Create']])[2]    timeout=3s
    RPA.Browser.Selenium.Click Element    (//button[span[text()='Create']])[2]
    Add Object with Object name    Test    LabelIDName    TES    100000
    Validate Object ID Exist on UI    ${value}

Verify Successful object addition with group have object
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${AddObject1st}    timeout=3s
    RPA.Browser.Selenium.Click Element    ${AddObject1st} 
    Add Object with Object name to Group 1st   Test02    LabelIDName02    TE1    100002
    Validate Object ID Exist on UI    ${value}

Validate that the object exists in the Object Management table
    ${DIVGroup_BKK}    Set Variable    //div[@data-rbd-droppable-id='board']//a[@data-rbd-draggable-id]
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${DIVGroup_BKK}   timeout=3s
    ${elements}=    RPA.Browser.Selenium.Get WebElements    ${DIVGroup_BKK}
    ${count}=    Get Length    ${elements}
    Log To Console    Total elements found: ${count}
    ${texts}    Create List
    FOR    ${element}    IN    @{elements}
        ${data_rbd_draggable_id}=    RPA.Browser.Selenium.Get Element Attribute    ${element}    data-rbd-draggable-id
        Append To List    ${texts}   ${data_rbd_draggable_id}
    END
    Log To Console  message: ${texts}
    ${is_existing}=    Run Keyword And Return Status    List Should Contain Value    ${texts}    ${value}
    Run Keyword Unless    ${is_existing}    Fail    Object ID '${value}' không xuất hiện trên UI sau khi save
    Log    Đã validate object ID '${value}' tồn tại trên giao diện thành công

Get Title of Group
    [Arguments]    ${GroupNameXpath}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${GroupNameXpath}    timeout=50s
    ${Title_GroupName}=  RPA.Browser.Selenium.Get Element Attribute    ${GroupNameXpath}    title
    RPA.Browser.Selenium.Get Text    ${GroupNameXpath}
    Log To Console    message: ${Title_GroupName}
    Set Suite Variable    ${Title_GroupName}

Get Value
    [Arguments]    ${GroupNameXpath}
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${GroupNameXpath}    timeout=50s
    ${Value_GroupName}=  RPA.Browser.Selenium.Get Element Attribute    ${GroupNameXpath}    value
    RPA.Browser.Selenium.Get Text    ${GroupNameXpath}
    Log To Console    message: ${Value_GroupName}
    Set Suite Variable    ${Value_GroupName}
    
Verify successfully added object to specified group
    Validate Object Exists In Specified Group    ${Title_GroupName}    ${Value_GroupName}
# Get All Groups and Objects As Table
    # ${result_table}=    Create List
    # RPA.Browser.Selenium.Wait Until Element Is Visible    //div[@data-rbd-droppable-id and not(@data-rbd-droppable-id='board')]   timeout=50s    
    # ${group_containers}=    RPA.Browser.Selenium.Get WebElements    //div[@data-rbd-droppable-id and not(@data-rbd-droppable-id='board')]

    # FOR    ${container}    IN    @{group_containers}
    #     ${group_name}=    RPA.Browser.Selenium.Get Element Attribute    ${container}    data-rbd-droppable-id

    #     ${object_elements}=    RPA.Browser.Selenium.Execute Javascript
    #     ...    return arguments[0].querySelectorAll('a[data-rbd-drag-handle-context-id="0"] span.ant-typography.ant-typography-ellipsis-single-line');
    #     ...    ARGUMENTS    ${container}

    #     ${objects}=    Create List
    #     FOR    ${element}    IN    @{object_elements}
    #         ${object_name}=    RPA.Browser.Selenium.Get Text    ${element}
    #         Append To List    ${objects}    ${object_name}
    #     END

    #     ${row}=    Create Dictionary    group_name=${None}    objects=${objects}
    #     ${group_name}=    RPA.Browser.Selenium.Get Element Attribute    ${container}    data-rbd-droppable-id
    #     Set To Dictionary    ${row}    group_name    ${group_name}
        
    #     Append To List    ${result_table}    ${row}
    # END
    # Log To Console  Đây là table của ObjectManagment nè:  ${result_table}
    # RETURN    ${result_table}
Get All Groups And Objects As Table
    ${result_table}=    Create List
    ${group_containers}=    RPA.Browser.Selenium.Get WebElements  //div[@data-rbd-droppable-id and not(@data-rbd-droppable-id='board')]

    ${index}=    Set Variable    1
    FOR    ${container}    IN    @{group_containers}
        ${group_name}=    RPA.Browser.Selenium.Get Element Attribute    ${container}    data-rbd-droppable-id
        ${object_elements}=    RPA.Browser.Selenium.Get WebElements
        ...    (//div[@data-rbd-droppable-id and not(@data-rbd-droppable-id='board')])[${index}]//a[@data-rbd-drag-handle-context-id='0']//span[contains(@class,'ant-typography-ellipsis-single-line')]

        ${objects}=    Create List
        FOR    ${element}    IN    @{object_elements}
            ${object_name}=    RPA.Browser.Selenium.Get Text    ${element}
            Append To List    ${objects}    ${object_name}
        END
        ${row}=    Create Dictionary    group_name=${group_name}    objects=${objects}
        Append To List    ${result_table}    ${row}

        ${index}=    Evaluate    ${index}+1
    END

    Log To Console    ${result_table}
    RETURN    ${result_table}
Validate Object Exists In Specified Group
    [Arguments]    ${expected_group_name}    ${expected_object_name}

    ${table}=    Get All Groups and Objects As Table
    ${found_dict}=    Set Variable    ${None}

    FOR    ${row}    IN    @{table}
        ${current_group}=    Get From Dictionary    ${row}    group_name
        IF    '${current_group}' == '${expected_group_name}'
            ${found_dict}=    Set Variable    ${row}
            Exit For Loop
        END
        Log to Console   ${current_group}
    END
    Run Keyword If    $found_dict is None    Fail    Group '${expected_group_name}' not found on table
    ${objects}=    Get From Dictionary    ${found_dict}    objects

    ${object_exists}=    Run Keyword And Return Status    List Should Contain Value    ${objects}    ${expected_object_name}
    
    Run Keyword If    not ${object_exists}    Fail    Object '${expected_object_name}' not found in group '${expected_group_name}'
    Log To Console    Object: '${expected_object_name}' Nằm trong Group: '${expected_group_name}'.


