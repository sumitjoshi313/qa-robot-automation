*** Settings ***
#Library    Selenium2Library
Library    Collections
Library           DateTime
Library           BuiltIn



Resource    ../Resources/Variables.robot
Resource    ../Resources/Keywords/General.robot
Resource    ../Resources/Keywords/NewEventKeywords.robot
Resource    ../Resources/Keywords/SearchKeywords.robot
Resource    ../Resources/Keywords/TasksKeywords.robot
Resource    ../Resources/Keywords/Noteskeywords.robot
Resource    ../Resources/Keywords/DashboardKeywords.robot
Resource    ../Resources/Keywords/DataExportKeywords.robot
Resource    ../Resources/Keywords/Dashboardownershipkeywords.robot

Suite Setup      Open Browser And Login To Analyst App
Test Setup       Go To Home Page
Test Teardown    Stop Test Case Recording
Suite Teardown   Close Browser

*** Test Cases ***

TC_DO_39Verify Dashboard Ownership Page Share With Access Level
    [Documentation]    Test The Dashboard Ownership page Share With Access Level
    [Tags]  Dashboard-Ownership
    Navigate To DashBoard Page
    Add And Verify New Dashboard Page
#    Navigate To DashBoard Page
    Click On Share Tab
    Verify Share Dashboard Page Popup
    Click On Add New Button
    Select Access Level From Dropdown
    Click On Share Button
    Verify Dashboard Shared Success Message

TC_DO_40Verify Dashboard Ownership Page Share With Individual
    [Documentation]    Test The Dashboard Ownership page Share With Individual Access
    [Tags]  Dashboard-Ownership
    Navigate To DashBoard Page
    Click On Share Tab
    Verify Share Dashboard Page popup
    Click On Add New Button
    Click On access level
    Select Share With Individual Access
    Select Individual Access Level
    Click On Share Button
    Verify Dashboard Shared Success Message


TC_DO_41Verify Creators Email id On Dashboard Ownership Page
    [Documentation]    Test The Creators Email id On Dashboard Ownership Page
    [Tags]   Dashboard-Ownership
    Navigate To DashBoard Page
#    Navigate To Creator Dashboard Page
    Click On Share Tab
    Verify Share Dashboard Page popup
    Verify Creates Email Id


TC_DO_42Verify Update Access Level As Creator Viewer To Owner
    [Documentation]    Test The Update Access Level As  Creator
    [Tags]  Dashboard-Ownership
    Navigate To DashBoard Page
    Click On Share Tab
    Verify Share Dashboard Page Popup
    Update Access Level Viewer To Owner
    Verify Update Popup
    Click Proceed Button
    Verity Updated Message
#    Click On Close Button
    Verify Owner Updated Status

TC_DO_43Verify Update Access Level As Creator Viewer to Editor
    [Documentation]    Test The Update Access Level As  Creator
    [Tags]  Dashboard-Ownership
    Navigate To DashBoard Page
    Click On Share Tab
    Verify Share Dashboard Page Popup
    Update Access Level Viewer to Editor
    Verify Update Popup
    Click Proceed Button
    Verity Updated Message
#    Click On Close Button
    Verify Editor Updated Status

TC_DO_44Verify Delete individual User As Creator
    [Documentation]    Test The Delete Individual access  Level As  Creator
    [Tags]  Dashboard-Ownership
    Navigate To DashBoard Page
    Click On Share Tab
    Verify Share Dashboard Page Popup
    Click On Delete Icon
    Verify Update Popup
    Click On Delete Button
    Verify Delete Message

TC_DO_45Verify Delete access level As Creator
    [Documentation]    Test The Delete Delete access  Level As  Creator
    [Tags]  Dashboard-Ownership
    Navigate To DashBoard Page
    Click On Share Tab
    Verify Share Dashboard Page Popup
    Delete Access Level
    Verify Update Popup
    Click On Delete Button
    Verify Delete Message
    Click On Close Button





























