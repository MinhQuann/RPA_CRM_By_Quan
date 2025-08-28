*** Settings ***
Library     RPA.Browser.Selenium
Library     Collections
Library     RequestsLibrary
Library     SeleniumLibrary


*** Keywords ***
LoginCRMVTB
    RPA.Browser.Selenium.Open Browser   https://portal.pcce3basebs.com/sso-fe/dashboard    chrome

    RPA.Browser.Selenium.Wait Until Element Is Visible    //button[@id="details-button"]    timeout=20s
    RPA.Browser.Selenium.Click Element    //button[@id="details-button"]
    RPA.Browser.Selenium.Wait Until Element Is Visible    //a[@id='proceed-link']    timeout=20s
    RPA.Browser.Selenium.Click Element    //a[normalize-space(text())='Proceed to portal.pcce3basebs.com (unsafe)']
    RPA.Browser.Selenium.Wait Until Element Is Visible    //input[@name="Username"]    timeout=20s
    RPA.Browser.Selenium.Input Text    //input[@name="Username"]    contact@vietinbank.vn    
    RPA.Browser.Selenium.Input Text    //input[@placeholder="Password"]    xb\"VAnUf|ulFg|i1s"Q1@
    RPA.Browser.Selenium.Click Element    //button[@value="login"]
    RPA.Browser.Selenium.Wait Until Element Is Visible    (//span[@class="txt-service-name" and contains(text(), 'CRM')])[1]    timeout=20s
    RPA.Browser.Selenium.Click Element    (//span[@class="txt-service-name" and contains(text(), 'CRM')])[1]
    ${all_handles}=    RPA.Browser.Selenium.Get Window Handles
    ${new_handle}=    Get From List    ${all_handles}    1
    RPA.Browser.Selenium.Switch Window    ${new_handle}
   
