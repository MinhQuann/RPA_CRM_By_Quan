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
${SaveLog}                      (//*[@id="basic"]/div[9]/label/span[1]/input)[1]
${ObjectID}                     id:basic_custom_id
${ChooseGroup}                  (id:basic_group)[2]
${TitleValueObject}            //span[@class='ant-select-selection-item']
${btnSaveObject}                (//button[span[text()='Save']])[2]
${btnCloseObject}               (//*[@id="basic"]/div[10]/button[2])[1]

    
${AddObject1st}        (//div[contains(text(),'Add object') and ./img[contains(@src,'plus-black')]])[1]



#Expected Result
${error_message_Noti_InputValue}      //div[@class='ant-form-item-explain-error' and text()='Please input group name!']        