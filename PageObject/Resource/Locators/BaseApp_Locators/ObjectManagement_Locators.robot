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
${CreateNewOBj4thGroup}         //*[@id="root"]/section/section/section/main/div/div[3]/div/div[4]/div[2]/div[1]/button
${CreateObjectfrom1stGroup}     //*[@id="root"]/section/section/section/main/div/div[3]/div/div[1]/div[2]/div[2]
${CreateObjectfrom2ndGroup}     //*[@id="root"]/section/section/section/main/div/div[3]/div/div[2]/div[2]/div[2]
${CreateObjectfrom3rdGroup}     ${EMPTY}
${CreateObjectfrom4thGroup}     //*[@id="root"]/section/section/section/main/div/div[3]/div/div[4]/div[2]/div[2]
${objName}                      id:basic_objectName
${LabelIDName1}                 id:basic_labelIDName
${Prefix1}                      id:basic_prefix
${StartSequence1}               id:basic_startSequence
${SaveLog}                      (//*[@id="basic"]/div[9]/label/span[1]/input)[1]
${btnSaveObject}                (//*[@id="basic"]/div[10]/button[1])[1]
${btnCloseObject}               (//*[@id="basic"]/div[10]/button[2])[1]



#Expected Result
${error_message_Noti_InputValue}      //div[@class='ant-form-item-explain-error' and text()='Please input group name!']        