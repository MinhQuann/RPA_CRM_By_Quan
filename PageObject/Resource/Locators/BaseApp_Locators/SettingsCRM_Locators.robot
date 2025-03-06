*** Variables ***
${User} =                   id:ucrm_setting_0_0
${Role} =                   id:ucrm_setting_0_1
${Profile} =                id:ucrm_setting_0_2
${Group} =                  id:ucrm_setting_0_3
${Sharing} =                id:ucrm_setting_0_4
${CriteriaSharing} =        id:ucrm_setting_0_5
${BrandName&Theme} =        id:ucrm_setting_0_6
${AssignmentRule} =         id:ucrm_setting_0_7
${ObjectManagement} =       id:ucrm_setting_1_0
${Object&Layout} =          id:ucrm_setting_1_1
${CreateTempRecord} =       id:ucrm_setting_1_2
${FormSetting} =            id:ucrm_setting_1_3
${RelatedObject} =          id:ucrm_setting_1_4
${PickListDependency} =     id:ucrm_setting_1_5
${DisplayKanban} =          id:ucrm_setting_1_6
${HighlightSetting} =       id:ucrm_setting_1_7
${CampaignSetting} =        id:ucrm_setting_1_8
${DuplicateRules} =         id:ucrm_setting_1_9
${KNB} =                    id:ucrm_setting_1_10
${DroplistSetting} =        id:ucrm_setting_1_14
${WorkFlow} =               id:ucrm_setting_2_0
${SLASetting} =             id:ucrm_setting_2_1
${DynamicButton} =          id:ucrm_setting_2_2
${ApprovalProcess} =        id:ucrm_setting_2_3
${ActionLog} =              id:ucrm_setting_2_4
${EmailTemplate} =          id:ucrm_setting_3_0
${EmailIncom} =             id:ucrm_setting_3_1
${EmailOut} =               id:ucrm_setting_3_2
${Consolidatedview} =       id:ucrm_setting_5_0


#SideBar
${Object}        //*[@id="root"]/section/section/aside/div/div[1]/ul/li/ul/li[2]
${Object_Menu}    //ul[@class='ant-menu ant-menu-sub ant-menu-vertical']/li


#Ngôn Ngữ
${selectLang}    //img[@style='width: 2.8rem; height: 1.8rem; object-fit: cover;']
${ENG}    //div[contains(text(), 'English')]