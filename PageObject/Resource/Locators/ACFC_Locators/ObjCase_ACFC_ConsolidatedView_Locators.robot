*** Variables ***
# Locator Consolidated View
${Status_SLA_locator}                       (//*[@id="ucrm_multiDetails_0"])[13]
${Status_SLA_name_locator}                  (//span[@style='color: rgb(99, 115, 129); font-size: 1.2rem;'])[1]
${NewStart_locator}                         (//*[@id="ucrm_multiDetails_2"])[2]
${CS_Close_Btn_locator}                     //button[span[text()='CS Close']]
${Status_locator}                           (//*[@id="ucrm_multiDetails_0"])[8]
${Assignto_locator}                         (//*[@id="ucrm_multiDetails_0"])[11]
${CloseDate_locator}                        (//*[@id="ucrm_multiDetails_3"])[7]
${NewEnd_locator}                           (//*[@id="ucrm_multiDetails_2"])[3]
${Submit_DynamicBTN CS Close_locator}       //button[@type='submit' and span[text()='Có']]

# Expected Case 1a
${Expected_Value_SLA Status_case1a}         Đang xử lý
${Expected_Value_SLA name}                  Ecom_Khiếu nại_New

# Expected Case 1b
${Expected_value_status}                    Closed
${Expected_Value_SLA Status_case1b_a}       Hoàn thành đúng hạn
${Expected_Value_SLA Status_case1b_b}       Hoàn thành trễ hạn
${Expected_Value_AssignTo}                  ACFC Admin

# Expected Case 2a

