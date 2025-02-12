*** Variables ***
${NewRecord}                                (//button[@type='button'])[1]
${Brand}                                    id:basic_fld_brand_02
${Subject}                                  id:fld_ticket_subject_00000001_form_interaction
${Priority}                                 id:basic_fld_priority_01
${CaseOrigin}                               id:basic_fld_case_origin_01
${TypeLevel1}                               id:basic_fld_type_level_1_01
${TypeLevel2}                               id:basic_fld_type_level_2_01
${TypeLevel3}                               id:basic_fld_type_level_3_01
${Btn Save}                                 //button[@type='submit'][normalize-space(.)='Save']
${CustomerIDCRM_Searchbtn}                  xpath=(//div[@class='staging_crm'])[3]
${CustomerIDCRM_Linkingview_table}          (//tbody[contains(@class, 'table-body')])[2]/tr
${CustomerIDCRM_RadioBtn_Linkingview}       //input[@type='radio' and @class='ant-radio-input']
${CustomerIDCRM_SearchInput_Linkingview}    //input[@placeholder='Search this list...']
${CustomerIDCRM_Searchbtn_Linkingview}      (//button[@type='button'])[8]
${CustomerIDCRM_Linkingview_Save}           (//button[@type='button'])[9]
${SLA Status}                               id:basic_fld_status_sla_01
${New Start}                                id:fld_new_status_01_form_interaction

# Expected Value
${Tbody_Selector_ListView}                   //tbody[@class='table-body']/tr[1]

