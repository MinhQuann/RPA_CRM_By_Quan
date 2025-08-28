*** Settings ***
Resource    ../../../Resource/Keywords/Common_keywords.robot
Library     SeleniumLibrary
Library     RPA.Browser.Selenium
Library     random
Library     Collections
Library     BuiltIn


*** Variables ***
# Call Center
${ELEMENT_CLASS}        //div[contains(@class, 'ant-tabs-tab-active')]
${Component_Contact}    //label[@title="Mã người liên hệ"]
# ${NewCustomerName_tabCall}    //div[@id='ucrm_callcenter_0' and contains(., 'New Customer')]
${NewCustomerName_tabCall}    //span[@id='ucrm_callcenter_0']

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

# Form Contact
${FieldName}            id:fld_contact_first_name_00000001_form_interaction
${FieldEmail}           id:fld_contact_email_00000001_form_interaction
${FieldStreet}          id:fld_contact_street_00000001_form_interaction
${Description}          id:fld_contact_description_00000001_form_interaction
${FieldGender}          //*[@id="basic_fld_contact_gender_00000001"]
${FỉeldOtherPhone1}     fld_contact_other_phone_00000001_form_interaction
${FieldOtherPhone2}     fld_contact_other_phone2_00000001_form_interaction
${SaveContact}          //button[.//span[normalize-space(text())="Lưu"]]
