*** Settings ***
Resource    ../Resources/Variables.robot
Resource    ../Resources/Keywords/General.robot
Resource    ../Resources/Keywords/DataExportKeywords.robot


Suite Setup      Open Browser And Login To Analyst App
Test Setup       Go To Home Page
Test Teardown    Stop Test Case Recording
Suite Teardown   Close Browser

*** Variables ***

${TEMPLATES}   ${empty}

*** Test Cases ***

Generate and Export The Saved Event Template From Data Module
    [Documentation]    Test for generating the downloading the saved template
    [Tags]  DataExport  test123
    Navigate To Data Module
    Select Saved Template  Events
    Generate And View Report  Events
    Export CSV And Wait For File To Download


#Generate and Export The Saved Template
#    [Documentation]    Test for generating the downloading the saved template
#    [Tags]
#    Navigate To Data Module
#    wait until element is visible  xpath=//a[@id='navbar-Data']/i
#    click element  xpath=//a[@id='navbar-Data']/i
#    wait until element is visible  id=btn-csv-import  15
#    click element  id=btn-csv-import
#    sleep  15
##    choose file  xpath=//input[@type='file']   /home/seveen/Downloads/651_db.csv
#    sleep  10
#    capture page screenshot
#    wait until element is visible  xpath=//zd-button[@id='btn-data-import-mapper-navigation']/button  10
#    sleep  3
##    scroll element into view  //button[text()='Next']
##    sleep  2
#    click element     //button[text()='Next']
#    wait until element is visible  /h3[text()=' Mapping Fields ']/parent::div
#    waitForElementPresent    xpath=//as-split-area[@id='main-split-area']/div/div/zs-csv-import/div/div[2]/div[2]/div/div/zs-csv-mapper/div/div/h3
#    verifyText    xpath=//as-split-area[@id='main-split-area']/div/div/zs-csv-import/div/div[2]/div[2]/div/div/zs-csv-mapper/div/div/h3    Mapping Fields
#    assertText    xpath=//as-split-area[@id='main-split-area']/div/div/zs-csv-import/div/div[2]/div[2]/div/div/zs-csv-mapper/div/div/h3    Mapping Fields

