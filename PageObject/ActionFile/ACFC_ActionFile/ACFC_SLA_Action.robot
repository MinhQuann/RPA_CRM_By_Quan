*** Settings ***
Resource    ../../Resource/Keywords/ACFC_Keywords/ACFC_Keywords.robot
Resource    ../../Resource/Locators/ACFC_Locators/ObjCase_ACFC_Locators.robot
Resource    ../../Resource/Locators/ACFC_Locators/ObjCase_ACFC_ConsolidatedView_Locators.robot
Resource    ../../Resource/Keywords/BaseApp_Keywords/LoginPage_Keywords.robot
Resource    ../../Data/Data.robot


*** Test Cases ***
TC01a_CS tạo case và đóng case
    [Documentation]    Kiểm tra chạy SLA Type Ecom_Khiếu nại/Đổi trả_New
    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_CS}    ${pwdACFC_lab_CS}
    Click Login Button
    Create New Record_TYPELEVEL1=ECOM_TYPELEVEL2=    Khiếu nại
    Sleep    4s
    ${1stID}=    Get 1st _ID at listview    ${Tbody_Selector_ListView}
    Open Consolidated View by    ${1stID}
    Validate_Value_ByCS_Case1a    ${Status_SLA_locator}    ${Status_SLA_name_locator}

TC01b_CS tạo case và đóng case
    [Documentation]    Kiểm tra đóng case SLA Type Ecom_Khiếu nại/Đổi trả_New
    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_CS}    ${pwdACFC_lab_CS}
    Click Login Button
    ${1stID}=    Get 1st _ID at listview    ${Tbody_Selector_ListView}
    Open Consolidated View by    ${1stID}
    Clickbtn_CsClose_case1b
    Validate_Value_ByCS_Case1b    ${Status_locator}    ${Assignto_locator}    

TC02_CS chuyển case cho ECOM xử lý
    [Documentation]    Kiểm tra chuyển case tới ECOM và chạy SLA Type Ecom_Khiếu nại/Đổi trả_Working
    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_CS}    ${pwdACFC_lab_CS}
    Click Login Button

TC03_ECOM nhận được case từ CS có Status = Working và thực hiện đóng case
    [Documentation]    Kiểm tra nhận lại case từ CS và chạy SLA Type Ecom_Khiếu nại/Đổi trả_Working
    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_ECOM}    ${pwdACFC_lab_ECOM}
    Click Login Button

TC04_CS tiếp nhận lại case từ ECOM có status = Waiting for Internal CS và chuyển case sang Soft-close
    [Documentation]    Kiểm tra nhận lại case từ ECOM và chạy SLA Type Ecom_Khiếu nại/Đổi trả_Soft-close
    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_CS}    ${pwdACFC_lab_CS}
    Click Login Button

TC05_ECOM nhận được case từ CS có Status = Working và thực hiện chuyển case về lại cho CS xử lý
    [Documentation]    Kiểm tra nhận lại case từ ECOM và chạy SLA Type Ecom_Khiếu nại/Đổi trả_Working
    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_ECOM}    ${pwdACFC_lab_ECOM}
    Click Login Button

TC06_CS tiếp nhận lại case từ ECOM có status = Waiting for Internal CS và chuyển case sang Waiting Internal ECOM
    [Documentation]    Kiểm tra nhận lại case từ ECOM và chạy SLA Type Ecom_Khiếu nại/Đổi trả_Waiting for Internal ECOM
    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_CS}    ${pwdACFC_lab_CS}
    Click Login Button

TC07_ECOM nhận lại case từ CS có Status = Waiting for Internal ECOM và chuyển case sang Soft-close
    [Documentation]    Kiểm tra nhận lại case từ CS và chạy SLA Type Ecom_Khiếu nại/Đổi trả_Soft-close

    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_ECOM}    ${pwdACFC_lab_ECOM}
    Click Login Button

TC08_ECOM nhận lại case từ CS có Status = Waiting for Internal ECOM và chuyển case sang Waiting for customer CS
    [Documentation]    Kiểm tra nhận lại case từ CS và chạy SLA Type Ecom_Khiếu nại/Đổi trả_Waiting for Customer CS
    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_ECOM}    ${pwdACFC_lab_ECOM}
    Click Login Button

TC09_CS nhận lại case từ ECOM có Status = Waiting for Customer CS và chuyển case sang Waiting for customer ECOM
    [Documentation]    Kiểm tra nhận lại case từ ECOM và chạy SLA Type Ecom_Khiếu nại/Đổi trả_Waiting for Customer ECOM
    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_CS}    ${pwdACFC_lab_CS}
    Click Login Button

TC10_ECOM nhận lại case từ CS có Status = Waiting for Customer ECOM và chuyển case sang Soft-close
    [Documentation]    Kiểm tra nhận lại case từ CS và chạy SLA Type Ecom_Khiếu nại/Đổi trả_Soft-close
    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_ECOM}    ${pwdACFC_lab_ECOM}
    Click Login Button

TC11_CS nhận lại case từ ECOM có Status = Soft-close và đóng case
    [Documentation]    Kiểm tra nhận lại case từ ECOM
    Open Login CRM2    ${urlACFC_lab}
    Login With Credentials    ${emailACFC_lab_CS}    ${pwdACFC_lab_CS}
    Click Login Button
