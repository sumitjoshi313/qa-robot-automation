*** Settings ***
Resource    ../Resources/Variables.robot
Resource    ../Resources/Keywords/General.robot
Resource    ../Resources/Keywords/NewEventKeywords.robot
Resource    ../Resources/Keywords/SearchKeywords.robot
Resource    ../Resources/Keywords/TasksKeywords.robot
Resource    ../Resources/Keywords/DashboardKeywords.robot
Resource    ../Resources/Keywords/ResponseFormKeywords.robot

Suite Setup      Open Browser And Login To Analyst App
Test Setup       Go To Home Page
Test Teardown    Stop Test Case Recording
Suite Teardown   Close Browser

*** Test Cases ***
Verify Adding The Response Form In Event Workflow And Verify The Same In Response Form List
    [Documentation]    Test to adding a new response form in eevent workflow and verify data in list widget
    [Tags]  Response-Form
    Navigate To New Event Page
    Select Event Category  Daily Occurrence Book
    Select Event Outcome  Daily Occurrence Book
    Select Event Type   DOB Entry
    Verify Reporter Step Is Completed
    Click On Next Button
    Select Locate Me Option In Map
    Verify Location Step Is Completed
    Click On Next Button
    Verify Detail Step Is Completed
    Go To Response Form Question And Select Option To Trigger Response Form
    ${vehicle_details}  Add_Vehicle_Response_Form_Details_And_Return_Data
    Verify Response Form Added Toast Message
    Click On Submit Button
    Verify Confirmation Popup And Select Proceed Option
    Verify Toast Message for Event Created Successfull
    Verify Event Created Successfully
    Go To Responses Page Under DOB
    Select First Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${vehicle_details}

Verify Error Handling For Incomplete Mandatory Fields In Response Form
    [Documentation]    Test verify handling the error for incomplete mandatory fields in response form
    [Tags]  Response-Form
    Navigate To Search Page
    Search For Event  sec
    Verify Search Page Elements
    View The Searched Event
    sleep  15   # waiting for page to load
    Go To Responses Page
    Go To Vehicle Response Form Tab
    Verify Error Handling For Mandatory Fileds

Verify response form behavior with invalid data Entered
    [Documentation]    Test verify handling the error for invalid data in response form
    [Tags]  Response-Form
    Navigate To Search Page
    Search For Event  sec
    Verify Search Page Elements
    View The Searched Event
    sleep  15   # waiting for page to load
    Go To Responses Page
    Go To Vehicle Response Form Tab
    Verify Error Handling For Invalid Data

Verify Adding Response Form Through Link Resource Option And Verify The Same In Response Form List
    [Documentation]    Test verify handling the error for invalid data in response form
    [Tags]  Response-Form
    Navigate To Search Page
    Search For Event  dob
    Verify Search Page Elements
    View The Searched Event
    sleep  15
    Click On Link Resource Button
    Select Response Option
    Select Vehicle Response Form Option From Select Activity
    ${Form_Added_Through_LinkResource}  Add_Vehicle_Response_Form_Details_And_Return_Data
    Verify Response Form Added Toast Message
    Go To Responses Page Under DOB
    Select Plus Icon To Add New Response Form
    Select Vehicle Response Form Option From Select Activity
    ${Form_Added_Through_List_Widget}  Add_Vehicle_Response_Form_Details_And_Return_Data
    Verify Response Form Added Toast Message
    Go To Responses Page Under DOB
    Select First Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${Form_Added_Through_List_Widget}
    Go To Responses Page Under DOB
    Select Second Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${Form_Added_Through_LinkResource}

Verify Adding Multiple Response Form Through Workflow, Link Resource And List Widget
    [Documentation]    Test verify multplie response forms
    [Tags]  Response-Form
    Navigate To New Event Page
    Select Event Category  Daily Occurrence Book
    Select Event Outcome  Daily Occurrence Book
    Select Event Type   DOB Entry
    Verify Reporter Step Is Completed
    Click On Next Button
    Select Locate Me Option In Map
    Verify Location Step Is Completed
    Click On Next Button
    Verify Detail Step Is Completed
    Go To Response Form Question And Select Option To Trigger Response Form
    ${Form_Added_Through_Workflow}  Add_Vehicle_Response_Form_Details_And_Return_Data
    Verify Response Form Added Toast Message
    Click On Submit Button
    Verify Confirmation Popup And Select Proceed Option
    Verify Toast Message for Event Created Successfull
    Verify Event Created Successfully
    Click On Link Resource Button
    sleep  5
    Select Response Option
    Select Vehicle Response Form Option From Select Activity
    ${Form_Added_Through_LinkResource}  Add_Vehicle_Response_Form_Details_And_Return_Data
    Verify Response Form Added Toast Message
    Go To Responses Page Under DOB
    Select Plus Icon To Add New Response Form
    Select Vehicle Response Form Option From Select Activity
    ${Form_Added_Through_List_Widget}  Add_Vehicle_Response_Form_Details_And_Return_Data
    Verify Response Form Added Toast Message
    Go To Responses Page Under DOB
    Select First Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${Form_Added_Through_List_Widget}
    Go To Responses Page Under DOB
    Select Second Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${Form_Added_Through_LinkResource}
    Go To Responses Page Under DOB
    Select Third Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${Form_Added_Through_Workflow}

Verify Adding Response Form Through Workflow And Validate Data In Response Form Edit Page
    [Documentation]    Test verify data added in Edit response forms
    [Tags]  Response-Form
    Navigate To New Event Page
    Select Event Category  Daily Occurrence Book
    Select Event Outcome  Daily Occurrence Book
    Select Event Type   DOB Entry
    Verify Reporter Step Is Completed
    Click On Next Button
    Select Locate Me Option In Map
    Verify Location Step Is Completed
    Click On Next Button
    Verify Detail Step Is Completed
    Go To Response Form Question And Select Option To Trigger Response Form
    ${Form_Added_Through_Workflow}  Add_Vehicle_Response_Form_Details_And_Return_Data
    Verify Response Form Added Toast Message
    Click On Submit Button
    Verify Confirmation Popup And Select Proceed Option
    Verify Toast Message for Event Created Successfull
    Verify Event Created Successfully
    sleep  15
    Go To Responses Page Under DOB
    Edit First Response Form In The Widget List
    Verify Vehicle Response Form Data Under Edit Page  ${Form_Added_Through_Workflow}

Verify Editing A Response Form Which Is Added Through Workflow
    [Documentation]    Test verify editing response forms and validate the data
    [Tags]  Response-Form
    Navigate To New Event Page
    Select Event Category  Daily Occurrence Book
    Select Event Outcome  Daily Occurrence Book
    Select Event Type   DOB Entry
    Verify Reporter Step Is Completed
    Click On Next Button
    Select Locate Me Option In Map
    Verify Location Step Is Completed
    Click On Next Button
    Verify Detail Step Is Completed
    Go To Response Form Question And Select Option To Trigger Response Form
    ${Form_Added_Through_Workflow}  Add_Vehicle_Response_Form_Details_And_Return_Data  Company / Fleet
    Verify Response Form Added Toast Message
    Click On Submit Button
    Verify Confirmation Popup And Select Proceed Option
    Verify Toast Message for Event Created Successfull
    Verify Event Created Successfully
    sleep  15
    Go To Responses Page Under DOB
    Edit First Response Form In The Widget List
    Verify Vehicle Response Form Data Under Edit Page  ${Form_Added_Through_Workflow}
    Go To Responses Page Under DOB
    Edit First Response Form In The Widget List
    ${Form_Edited_Data}  Add_Vehicle_Response_Form_Details_And_Return_Data  Company / Fleet
    Verify Response Form Edited Toast Message
    Go To Responses Page Under DOB
    Select First Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${Form_Edited_Data}

