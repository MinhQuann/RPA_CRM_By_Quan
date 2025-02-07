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
${Component_Contact}    //div[@class='title' and text()='Thông tin khách hàng - Popup Call']
