*** Settings ***
Library     RPA.Browser.Selenium
Resource    ../../../../PageObject/Resource/Locators/BaseApp_Locators/SettingsCRM_Locators.robot


*** Keywords ***
Click User
    RPA.Browser.Selenium.Click Element    ${User}

Click Role
    RPA.Browser.Selenium.Click Element    ${Role}

Click Profile
    RPA.Browser.Selenium.Click Element    ${Profile}

Click Group
    RPA.Browser.Selenium.Click Element    ${Group}

Click Sharing
    RPA.Browser.Selenium.Click Element    ${Sharing}

Click CriteriaSharing
    RPA.Browser.Selenium.Click Element    ${CriteriaSharing}

Click BrandName&Theme
    RPA.Browser.Selenium.Click Element    ${BrandName&Theme}

Click AssignmentRule
    RPA.Browser.Selenium.Click Element    ${AssignmentRule}

Click ObjectManagement
    RPA.Browser.Selenium.Wait Until Element Is Visible    locator=${ObjectManagement}    timeout=30s
    RPA.Browser.Selenium.Click Element    ${ObjectManagement}

Click Object&Layout
    RPA.Browser.Selenium.Click Element    ${Object&Layout}

Click CreateTempRecord
    RPA.Browser.Selenium.Click Element    ${CreateTempRecord}

Click FormSetting
    RPA.Browser.Selenium.Click Element    ${FormSetting}

Click RelatedObject
    RPA.Browser.Selenium.Click Element    ${RelatedObject}

Click PickListDependency
    RPA.Browser.Selenium.Click Element    ${PickListDependency}

Click DisplayKanban
    RPA.Browser.Selenium.Click Element    ${DisplayKanban}

Click HighlightSetting
    RPA.Browser.Selenium.Click Element    ${HighlightSetting}

Click CampaignSetting
    RPA.Browser.Selenium.Click Element    ${CampaignSetting}

Click DuplicateRules
    RPA.Browser.Selenium.Click Element    ${DuplicateRules}

Click KNB
    RPA.Browser.Selenium.Click Element    ${KNB}

Click DroplistSetting
    RPA.Browser.Selenium.Click Element    ${DroplistSetting}

Click WorkFlow
    RPA.Browser.Selenium.Click Element    ${WorkFlow}

Click SLASetting
    RPA.Browser.Selenium.Click Element    ${SLASetting}

Click DynamicButton
    RPA.Browser.Selenium.Click Element    ${DynamicButton}

Click ApprovalProcess
    RPA.Browser.Selenium.Click Element    ${ApprovalProcess}

Click ActionLog
    RPA.Browser.Selenium.Click Element    ${ActionLog}

Click EmailTemplate
    RPA.Browser.Selenium.Click Element    ${EmailTemplate}

Click EmailIncom
    RPA.Browser.Selenium.Click Element    ${EmailIncom}

Click EmailOut
    RPA.Browser.Selenium.Click Element    ${EmailOut}

Click Consolidatedview
    RPA.Browser.Selenium.Click Element    ${Consolidatedview}

Click Object SideBar
    RPA.Browser.Selenium.Wait Until Element Is Visible    ${Object}    timeout=20s
    RPA.Browser.Selenium.Click Element    ${Object}

Change to English
    RPA.Browser.Selenium.Wait Until Element Is Visible    locator=${selectLang}    timeout=20s
    RPA.Browser.Selenium.Click Element    ${selectLang}
    RPA.Browser.Selenium.Wait Until Element Is Visible    locator=${ENG}    timeout=20s
    RPA.Browser.Selenium.Click Element    ${ENG}