*** Variables ***
# Add Group
${AddGroup}                     //button[contains(@class,'ant-btn') and span[text()='Add group']]
${GroupName1}                   //input[@id='basic_groupName']
${btnSaveGroup}                 //button[contains(@class,'ant-btn-default') and .//span[text()='Save']]
${btnCloseGroup}                //button[span[text()='Cancel']]
${DIVGroup}                     //div[@data-rbd-droppable-id='board']/div
${DIVGroup_BK}                    //div[@data-rbd-droppable-id='board']
${HideBtn}                       //img[@style='width: 15px; margin-left: 12px;']
${DeleteBtn}                     //img[@style='width: 15px; margin-left: 12px;']
${confirmDelbtn}                //button[@type='submit' and .//span[text()='Delete']]




    
# Add Object
${objName}                      id:basic_objectName
${ValueObjectName}              //input[@id='basic_objectName']
${LabelIDName1}                 id:basic_labelIDName
${Prefix1}                      id:basic_prefix
${StartSequence1}               id:basic_startSequence

${ObjectID}                     id:basic_custom_id
${ValueObjectID}        //input[@type='text' and @id='basic_custom_id' and @maxlength='40' and contains(@class, 'ant-input')]
${ChooseGroup}                  (id:basic_group)[2]
${TitleValueObject}            //span[@class='ant-select-selection-item']
${btnSaveObject}                (//button[span[text()='Save']])[2]
${btnCloseObject}               (//*[@id="basic"]/div[10]/button[2])[1]

    
${AddObject1st}        (//div[contains(text(),'Add object') and ./img[contains(@src,'plus-black')]])[1]

${IFRAMEisOFF}                //button[@role='switch' and @aria-checked='false' and span[text()='OFF']]
${IFRAMEisON}            //button[@role='switch' and @aria-checked='true' and span[text()='ON']]
${IFRAMEinPut}            //input[@id='basic_linkIframe' and @type='text']


${ShareToisOFF}                (//span[@class='ant-checkbox'])[1]
${ShareToisON}                 (//span[@class='ant-checkbox ant-checkbox-checked'])[1]

${SaveLogisOFF}                (//span[@class='ant-checkbox'])[2]
${SaveLogisON}                 (//span[@class='ant-checkbox ant-checkbox-checked'])[2]
${DeleteAfter}                 //div[contains(@class,'sc-eoVZPG') and contains(@class,'kgPJCC')]
    

#Expected Result
${Success_message_AddObject}      
${error_message_Noti_InputValue}          //div[@class='ant-form-item-explain-error' and text()='Please input group name!']
${error_message_Noti_InputObjectName}          //div[contains(@class,'ant-form-item-explain-error') and contains(text(),'Please input object name')]
${error_message_Noti_ObjectID_1}          //div[contains(@class,'ant-form-item-explain-error') and text()='Please input object ID!']
${error_message_Noti_ObjectID_2}          //div[contains(@class,'ant-form-item-explain-error') and text()="Validation error on field 'custom_id'"]
${error_message_Noti_InputPrefix}         //div[contains(@class, 'ant-form-item-explain-error') and text()='Please input prefix without special characters!']
${error_message_Noti_InputStartSequence}     //div[contains(@class, 'ant-form-item-explain-error') and text()='Please input start sequence!']
${error_message_Noti_InputObjectNameExist}     //div[contains(@class, 'ant-notification-notice-description') and text()='Object Name is duplicated']


