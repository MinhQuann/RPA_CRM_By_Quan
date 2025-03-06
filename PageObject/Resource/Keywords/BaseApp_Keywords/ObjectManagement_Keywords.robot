***Settings***  
Library     SeleniumLibrary
Library     RPA.Browser.Selenium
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
    RPA.Browser.Selenium.Close Browser 



Verify adding a group fails when the group name field is empty
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${error_message_Noti_InputValue}    timeout=3s
    ${error_message}    Get Text Value By Xpath    ${error_message_Noti_InputValue}
    Log    ${error_message}
    Run Keyword If    '${error_message}' != 'Please input group name!'    Fail    Error message không hiển thị khi không nhập group name
    RPA.Browser.Selenium.Close Browser 
Verify group hiding is successful with group having no objects
    [Arguments]    ${GroupName_Hide_NoObject}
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
    RPA.Browser.Selenium.Close Browser 


Verify hide groups successfully with groups that already have objects
    [Arguments]    ${GroupName_Hide}
    RPA.Browser.Selenium.Wait Until Element Is Visible    (//img[@style='width: 15px; margin-left: 12px;'])[1]    timeout=3s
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
     RPA.Browser.Selenium.Close Browser    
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
    RPA.Browser.Selenium.Close Browser
    
Verify Successfully unhide groups with groups that have objects
    [Arguments]    ${GroupName_Unhide}
    RPA.Browser.Selenium.Wait Until Element Is Visible    (//img[@style='width: 15px; margin-left: 12px;'])[1]    timeout=3s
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
    RPA.Browser.Selenium.Close Browser  

Verify Delete group with group having no objects
    [Arguments]    ${GroupName_Delete}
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
    RPA.Browser.Selenium.Close Browser
