*** Settings ***
Resource    ../Resources/Variables.robot
Resource    ../Resources/Keywords/General.robot
Resource    ../Resources/Keywords/NewEventKeywords.robot


Suite Setup      Open Browser And Login To Analyst App
Test Setup       Go To Home Page
Suite Teardown   Close Browser

*** Test Cases ***
Verify Elements In Add New Event Page
    [Documentation]    Test the Dashboard page elements
    [Tags]  Add-Event
    Navigate To New Event Page
    Verify New Event Page Elements

Verify Elements In Map While Adding A New Event Page
    [Documentation]    Test the Map elements
    [Tags]  Add-Event
     Navigate To New Event Page
    Select Event Category  Alarm Activations
    Select Event Outcome  Activated Alarms
    Select Event Type   Alarm Not Set
    Click On Next Button
    Select Locate Me Option And Verify Map Elements

Verify Adding A Alarm Activations Event
    [Documentation]    Test to add a event of 'Alarm Activations' category, 'Activated Alarms' Outcome and 'Alarm Not Set' Type
    [Tags]  Add-Event
    Navigate To New Event Page
    Select Event Category  Alarm Activations
    Select Event Outcome  Activated Alarms
    Verify Alarm Outcome Types
    Select Event Type   Alarm Not Set
    Verify Save Button is shown
    Go To Who Is Reporter Question And Verify Options
    Verify Reporter Step Is Completed
    Click On Next Button
    Verify Investigate Stage Title And Count Is Shown
    Verify Detail Step Title Is Shown
    Select Locate Me Option In Map
    Go To Describe Specific Location And Answer
    Verify Location Step Is Completed
    Click On Next Button
    Verify Specific Details Group Title
    Verify Detail Step Is Completed
    Click On Next Button
    Go To Add People To Incident And Select No Option
    Verify Involved Entities Step Is Completed
    Click On Submit Button
    Verify Confirmation Popup And Select Proceed Option
    Verify Event Created Successfully

Verify Elements In Event Overview Page after Adding A New Event
    [Documentation]    Test to Verify Event overview page elements after adding a new event
    [Tags]  Add-Event
    Navigate To New Event Page
    Select Event Category  Alarm Activations
    Select Event Outcome  Activated Alarms
    Select Event Type   Alarm Not Set
    Verify Reporter Step Is Completed
    Click On Next Button
    Select Locate Me Option In Map
    Verify Location Step Is Completed
    Click On Next Button
    Verify Detail Step Is Completed
    Click On Next Button
    Verify Involved Entities Step Title Is Shown
    Verify Associated With Group Title
    Go To Add People To Incident And Select No Option
    Verify Involved Entities Step Is Completed
    Click On Submit Button
    Verify Confirmation Popup And Select Proceed Option
    Verify Event Created Successfully
    Verify Elements In Event Overview Page

Verify Adding A New Event Without Adding Any Event Cost
    [Documentation]    Test to Verify adding a new event without adding event cost and verify the elements in Add cost slideout form
    [Tags]  Add-Event1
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
    Go To Add Cost Question And Select Yes Option
    Verify Cost Slideout And Its Elements
    Click On Cancel Button In Add Cost Slideout
    Verify Popup And Select Yes Leave Option
    Go To Add Cost Question And Select No Option
    Click On Submit Button
    Verify Confirmation Popup And Select Proceed Option
    Verify Event Created Successfully
