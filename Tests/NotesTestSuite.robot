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

Suite Setup      Open Browser And Login To Analyst App
Test Setup       Go To Home Page
Test Teardown    Stop Test Case Recording
Suite Teardown   Close Browser


*** Variables ***
${EVENTS_MODULE}    id=navbar-li-Events
${EVENT_ALL_RECORDS_PAGE}    xpath=//div[text()='All Records' and contains(@id,"left-panel-dynamic-page-title")]
${DASHBOARDS_MODULE}   id=navbar-Dashboards
*** Test Cases ***

Verify Event Creation and Note Addition Workflow in Security & Crime Category
    [Documentation]    This test case verifies the complete workflow of creating an event under the 'Security & Crime' category and adding a note to the event.
    [Tags]  Notes
    Navigate To New Event Page
    Select Event Category  Security & Crime
    Select Event Outcome  Violence
    Select Event Type   Verbal Abuse
    Verify Reporter Step Is Completed
    Click On Next Button
    Select Locate Me Option In Map
    Verify Location Step Is Completed
    Click On Next Button
    Verify Detail Step Is Completed
    Click On Next Button
    Verify Assessment Step Title Is Shown
    Go To Invoved Entities Step
    Go To Add People To Incident And Select No Option
    Go To Add Cost Question And Select No Option
    Click On Submit Button
    Verify Confirmation Popup And Select Proceed Option
    Verify Toast Message for Event Created Successfull
    Verify Event Created Successfully
    Verify Event and click on Notes icon
    Add Notes
    Verify Toast Message for Event notes added successfully
    Validate Event TimeLine For Notes Added

Verify Adding Notes For An Event Through List Widget Actions Notes Icon And The Event Timeline
    [Documentation]    This test case verifies the process of adding notes to an event from List widget Actions Notes Icon and ensuring the event timeline is updated accordingly.
    [Tags]  Notes
    Navigate To Event page
    Click on Event All Record Page
    Verify Event Reference Number
    Click on Notes Button
    Add Notes
    Verify Toast Message for Event notes added successfully
    Close Notes Slideout Page
    Click on view Button
    sleep  5
    Validate Event TimeLine For Notes Added

Verify Adding Notes For An Event Through List Widget Actions View Icon Verifying The Event Timeline
    [Documentation]    This test case verifies the process of adding notes to an event from List widget Actions View Icon and ensuring the event timeline is updated accordingly.
    [Tags]  Notes
    Navigate To Event page
    Click on Event All Record Page
    Verify Event Reference Number
    Click on view Button
    Verify Event and click on Notes icon
    Add Notes
    Verify Toast Message for Event notes added successfully
    Validate Event TimeLine For Notes Added

Verify Adding Notes For An Searched Event Verifying The Event Timeline
    [Documentation]    This test case verifies the process of adding notes to an Searched event and ensuring the event timeline is updated accordingly.
    [Tags]  Notes
    Navigate To Search Page
    Search For Event  sec
    Verify Search Page Elements
    View The Searched Event
    Verify Event and click on Notes icon
    Add Notes
    Verify Toast Message for Event notes added successfully
    Validate Event TimeLine For Notes Added

#Validate Date and Time In Toast Message and Notes Section After Adding A Notes To AN Eent
#    [Documentation]    This test case verifies the process of adding notes to an Searched event and ensuring date and time is shown accordingly in toast message and Notes section.
#    [Tags]  Notes  retest1
#    Navigate To Search Page
#    Search For Event  sec
#    Verify Search Page Elements
#    View The Searched Event
#    Verify Event and click on Notes icon
#    ${Notes}  ${Notes Added Time}  Add Notes
#    Verify Time And Text In Toast Message for Event notes added successfully
#    Validate Notes Added And Time Under Notes Section  ${Notes}  ${Notes Added Time}







