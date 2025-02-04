*** Settings ***
Resource    ../../../Resource/Keywords/Common_keywords.robot
Library     RPA.Browser.Selenium
Library     Collections
Library     RequestsLibrary
Library     SeleniumLibrary


*** Variables ***
# TicketHistory VTB
${+}                    id:ucrm_ticketlist_addrecord
${link}                 ${EMPTY}
${NgônNgữ}              //*[@id="basic"]/div[2]/div[2]/div/div[3]/div/div/div[2]/div/div/div/div
${PhânLoạiKH}           id:basic_fld_phan_loai_kh_new_01
${Level1}               id:basic_fld_1_spdv_01
${Level2}               id:basic_fld_2_spdv_chi_tiet_01
${Level3}               id:basic_fld_3_chuc_nang_tien_ich_01
${Level4}               id:basic_fld_4_van_de_kh_01
${PhânLoạiYêuCầu}       id:basic_fld_5_phan_loai_yeu_cau_01
${KênhKHthựchiện}       id:basic_fld_kenh_new_01
${KQtưvấnKH}            id:basic_fld_kq_tu_van_kh_01
${GhiChú}               id:fld_ghichu_85169728_form_interaction
${Save}                 //*[@id="basic"]/div[13]/button[1]

# Form Contact
${FieldName}            id:fld_contact_first_name_00000001_form_interaction
${FieldEmail}           id:fld_contact_email_00000001_form_interaction
${FieldStreet}          id:fld_contact_street_00000001_form_interaction
${Description}          id:fld_contact_description_00000001_form_interaction
${FieldGender}          //*[@id="basic_fld_contact_gender_00000001"]
${FỉeldOtherPhone1}     fld_contact_other_phone_00000001_form_interaction
${FieldOtherPhone2}     fld_contact_other_phone2_00000001_form_interaction
${SaveContact}          //*[@id="basic"]/div[4]/button[1]

# Multi Detail Contact
${NewCustomerTab}       id:ucrm_callcenter_0
${NewCustomerName}      (//*[@id="ucrm_multiDetails_0"]/div)[1]
${PhoneNumber}          (//*[@id="ucrm_multiDetails_0"]/div)[4]
${Email}                (//*[@id="ucrm_multiDetails_2"]/div)[1]
${Settings}             id:ucrm_multiDetail_setting
${EditRecord}           id:ucrm_multiDetails_EDITRECORD
${EditRecordBtn}        //*[@id="ucrm_multiDetails_EDITRECORD"]
${btnSearchMulti}       id:ucrm_multiDetail_searchBtn
${btnSearchloc}         id:ucrm_listOfContact_ucrmSearchBtn
${btnSearch}            xpath=//button[span[text()='Search']]
${Search}               id:ucrm-multiDetail-search

# Call Center
${ELEMENT_CLASS}        //div[contains(@class, 'ant-tabs-tab-active')]
${Component_Contact}    //div[@class='title' and text()='Thông tin khách hàng - Popup Call']
