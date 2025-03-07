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

    

Click hide group
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${DIVGroup}    timeout=3s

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
    ${group_containers}=    RPA.Browser.Selenium.Get WebElements    //div[@data-rbd-droppable-id and not(@data-rbd-droppable-id='board')]

    FOR    ${container}    IN    @{group_containers}
        ${group_name}=    RPA.Browser.Selenium.Get Element Attribute    ${container}    data-rbd-droppable-id

        # XPath lấy trực tiếp từ container xuống object (KHÔNG dùng Javascript)
        ${object_elements}=    RPA.Browser.Selenium.Get WebElements
        ...    xpath=.//a[@data-rbd-drag-handle-context-id='0']//span[contains(@class,'ant-typography-ellipsis-single-line')]

        ${objects}=    Create List
        FOR    ${element}    IN    @{object_elements}
            ${object_name}=    RPA.Browser.Selenium.Get Text    ${element}
            Append To List    ${objects}    ${object_name}
        END

        ${row}=    Create Dictionary    group_name=${group_name}    objects=${objects}
        Append To List    ${result_table}    ${row}
    END

    Log To Console    ${result_table}
    RETURN    ${result_table}
 
         # ${DIV_GROUP_test}    Set Variable    //div[@data-rbd-droppable-id]
    # ${GROUP_NAME_test}    Set Variable    //div[@role='button' and @data-rbd-drag-handle-draggable-id]
    # ${OBJECT_Name_test}    Set Variable    //div[@data-rbd-droppable-id]//a[@data-rbd-drag-handle-context-id='0']//span[@class="ant-typography ant-typography-ellipsis ant-typography-single-line ant-typography-ellipsis-single-line"]
    # ${value}    RPA.Browser.Selenium.Get WebElements    locator=${OBJECT_Name_test} 
    # ${tets}    RPA.Browser.Selenium.Get Text    ${GROUP_NAME_test}
    # Log To Console    message: ${tets}
    # ${result_table}=    Create List
    # ${GROUP_NAME_test}    Set Variable    //div[@role='button' and @data-rbd-drag-handle-draggable-id]
    # ${OBJECT_Name_test}    Set Variable    //div[@data-rbd-droppable-id]//a[@data-rbd-drag-handle-context-id='0']//span[@class="ant-typography ant-typography-ellipsis ant-typography-single-line ant-typography-ellipsis-single-line"]
    # # Lấy tất cả group elements
    # RPA.Browser.Selenium.Wait Until Element Is Visible    ${OBJECT_Name_test}    timeout=10s
    # ${group_elements}=    RPA.Browser.Selenium.Get WebElements    ${OBJECT_Name_test}
    # ${group_elements_count}=    Get Length    ${group_elements}
    # ${group_name}=    RPA.Browser.Selenium.Get WebElements    ${GROUP_NAME_test}
    # ${group_name_count}=    Get Length    ${group_name}
    # Log To Console    message: ${group_name_count}
    # Log To Console    message: ${group_name}
    # Log To Console    message: ${group_elements_count}
    # Log To Console    message: ${group_elements}
    # FOR    ${group_element}    IN    @{group_elements}
    #     ${text}=    RPA.Browser.Selenium.Get Text    ${group_element}
    #     Log To Console    message: ${text}
    #     FOR ${group_name}    IN    @{group_name}
    #     ${group_name_text}=    RPA.Browser.Selenium.Get Text    ${group_name}
    #     Log To Console    message: ${group_name_text}
    # END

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
    END
    
    Run Keyword If    $found_dict is None    Fail    Group '${expected_group_name}' not found on table
    
    ${objects}=    Get From Dictionary    ${found_dict}    objects
    ${object_exists}=    Run Keyword And Return Status    List Should Contain Value    ${objects}    ${expected_object_name}
    
    Run Keyword If    not ${object_exists}    Fail    Object '${expected_object_name}' not found in group '${expected_group_name}'
    Log To Console    Object: '${expected_object_name}' Nằm trong Group: '${expected_group_name}'.