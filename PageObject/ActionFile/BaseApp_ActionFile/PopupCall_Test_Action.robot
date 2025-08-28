*** Settings ***
Library     RPA.Browser.Selenium
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/ObjectManagement_Keywords.robot
Resource    ../../../PageObject/Resource/Keywords/BaseApp_Keywords/LoginPage_Keywords.robot
Resource    ../../Data/Data.robot
Resource    ../../Resource/Keywords/BaseApp_Keywords/SettingsCRM_Keywords.robot
Resource    ../../Resource/Keywords/BaseApp_Keywords/CallCenter_Keywords.robot
Suite Setup     Open Login CRM   https://lab.connect247.vn/ucrm-ver3/call-center    phanhung.demo@gmail.com   12345678x@X   
Suite Teardown  RPA.Browser.Selenium.Close Browser


*** Test Cases ***

TC_001_Verify popup displays correctly before and after answering 
    [Documentation]    Kiểm tra Popup có hiển thị sau khi nhân tín hiệu cuộc gọi
    Verify Popup displays        0906453332
    
TC_003_Create new UCRM contact for inbound call when no records exist in UCRM and CORE
    [Documentation]    Chưa có UCRM & Chưa có CORE
    Verify Contact Popup with NewCustomer And Agent Update Information with phone number:     0904578223

# TC_004_Create UCRM contact automatically and synchronize with single CORE contact
#     [Documentation]    Chưa có UCRM & Có 1 CORE

# TC_005_Create new UCRM contact and manually synchronize when multiple CORE contacts exist
#     [Documentation]    Chưa có UCRM & Có nhiều CORE:

# TC_006_Popup existing single UCRM contact without CORE data
#     [Documentation]    1 UCRM & No CORE

# TC_007_Automatically synchronize single UCRM contact with single CORE contact
#     [Documentation]   1 UCRM & 1 CORE

# TC_008_Manual synchronization of single UCRM contact with selected CORE contact
#     [Documentation]    1 UCRM & Many CORE

# TC_009_Popup UCRM contact selection list for multiple UCRM contacts (no CORE contacts)
#     [Documentation]    Many UCRM & No CORE

# TC_010_Synchronize selected UCRM contact from multi-match list with single CORE contact
#     [Documentation]    Many UCRM & 1 CORE

# TC_011_Manual synchronization of multiple available UCRM contacts with multiple CORE contacts
#     [Documentation]    Many UCRM & Many CORE

# TC_012_Validate Transfer Call
#     [Documentation]    Scenario: Mở 2 trình duyệt, login 2 agent,
#     ...                gọi API tạo cuộc gọi user1, transfer sang user2,
#     ...                check trạng thái user2 nhận được cuộc gọi.
    
        


