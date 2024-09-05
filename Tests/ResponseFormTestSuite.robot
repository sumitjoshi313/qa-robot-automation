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
RF_01_RF_02_Verify Error Handling For Incomplete Mandatory Fields In Response Form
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

RF_03_Verify response form behavior with invalid data Entered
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

RF_04_Verify Adding The Response Form In Event Detail Page And Verify The Same In Response Form List
    [Documentation]    Test to adding a new response form in eevent detail page and verify data in list widget
    [Tags]  Response-Form  Response-Form_04  sep5
    Navigate To Event Page
    Select All Records Page
    Search And Open Any Event Reference From List  DOB
    Validate Event Detail Page is opened  DOB
    sleep  15
    Go To Responses Page Under DOB
    Select Plus Icon To Add New Response Form
    Select Vehicle Response Form Option From Select Activity
    ${Form_Added_Through_List_Widget}  Add_Vehicle_Response_Form_Details_And_Return_Data
    Verify Response Form Added Toast Message
    Go To Responses Page Under DOB
    Select First Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${Form_Added_Through_List_Widget}
    Close Response Form Preview Slideout

RF_05_Verify Adding Multiple Response Form Through Workflow, Link Resource And List Widget
    [Documentation]    Test verify multplie response forms
    [Tags]  Response-Form  retest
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
    Close Response Form Preview Slideout
    Go To Responses Page Under DOB
    Select Second Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${Form_Added_Through_LinkResource}
    Close Response Form Preview Slideout
    Go To Responses Page Under DOB
    Select Third Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${Form_Added_Through_Workflow}
    Close Response Form Preview Slideout

RF_06_Verify Editing A Response Form Which Is Added Through Workflow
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
    Close Response Form Preview Slideout

RF_07_Verify Adding The Response Form In Event Workflow And Verify The Same In Response Form List
    [Documentation]    Test to adding a new response form in eevent workflow and verify data in list widget
    [Tags]  Response-Form_04  retest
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
    Close Response Form Preview Slideout

Verify Adding The Response Form In Event Workflow And Verify Viewing Editng And Deleting It Under Submitted Response Form List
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
    Navigate To Submitted Response List
    Validate_Date_Time_Shown_In_Submitted_Response_List
    Verify Added Response Form Shown Under Submitted Response List
    View Response Form From Submitted Reponse List Slideout
    Verify Vehicle Response Form Data Under Preview Page  ${vehicle_details}
    Go Back To Response Form List From View Page
    Edit Response Form From Submitted Reponse List Slideout
    Verify Vehicle Response Form Data Under Edit Page  ${vehicle_details}
    Handle Response Form Submission Cancel Popup
    Delete Response Form From Submitted Reponse List Slideout
    Verify Delete Confirmation Popup And Select Delete Option
    Close Submitted Response List Slideout

 ###This is failing due to https://zinc-digital.atlassian.net/browse/SYNAPSE-14709
#Verify Adding The Response Form In Event Workflow And Verify The Same In Submitted Response List By Searching And Editing The Event
#    [Documentation]    Test to adding a new response form in eevent workflow and verify data in list widget
#    [Tags]  Response-Form  DataExport  widget-export12345
#    Navigate To New Event Page
#    Select Event Category  Daily Occurrence Book
#    Select Event Outcome  Daily Occurrence Book
#    Select Event Type   DOB Entry
#    Verify Reporter Step Is Completed
#    Click On Next Button
#    Select Locate Me Option In Map
#    Verify Location Step Is Completed
#    Click On Next Button
#    Verify Detail Step Is Completed
#    Go To Response Form Question And Select Option To Trigger Response Form
#    ${vehicle_details}  Add_Vehicle_Response_Form_Details_And_Return_Data
#    Verify Response Form Added Toast Message
#    Click On Submit Button
#    Verify Confirmation Popup And Select Proceed Option
#    Verify Toast Message for Event Created Successfull
#    Verify Event Created Successfully
#    Navigate To Search Page
#    Search For Event  dob
#    Verify Search Page Elements
#    Edit The Searched Event
#    Go To Response Form Triggering Question While Editing Event
#    Navigate To Submitted Response List
#    Verify Added Response Form Shown Under Submitted Response List

Verify Deleting Response Form In Response Form List Widget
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
    Delete First Response Form In The Widget List
    Verify Delete Confirmation Popup And Select Delete Option

Verify Adding A Response Form Through Workflow And Submit The Event Again Edit The Event and Update the Response Form And verify the After Saving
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
    sleep  5
    Click On Edit Button In Event Overview Page
    Go To Response Form Triggering Question While Editing Event
    Navigate To Submitted Response List
    Edit Response Form From Submitted Reponse List Slideout
    ${Form_Edited_Data}  Add_Vehicle_Response_Form_Details_And_Return_Data  Company / Fleet
    Verify Response Form Edited Toast Message
    Click On Submit Button
    Verify Confirmation Popup And Select Proceed Option
    sleep  15
    Go To Responses Page Under DOB
    Select First Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${Form_Edited_Data}
    Close Response Form Preview Slideout

### This is failing due to https://zinc-digital.atlassian.net/browse/SYNAPSE-14709
#Verify Searching The Event And Adding The Response Form In Event Workflow And Verify The Same In Submitted Response List By Searching And Editing The Event
#    [Documentation]    Test to adding a new response form in eevent workflow and verify data in list widget
#    [Tags]  Response-Form  widget-export12345
#    Navigate To New Event Page
#    Select Event Category  Daily Occurrence Book
#    Select Event Outcome  Daily Occurrence Book
#    Select Event Type   DOB Entry
#    Verify Reporter Step Is Completed
#    Click On Next Button
#    Select Locate Me Option In Map
#    Verify Location Step Is Completed
#    Click On Next Button
#    Verify Detail Step Is Completed
#    Click On Submit Button
#    Verify Confirmation Popup And Select Proceed Option
#    Verify Toast Message for Event Created Successfull
#    Verify Event Created Successfully
#    Navigate To Search Page
#    Search For Event  dob
#    Verify Search Page Elements
#    Edit The Searched Event
#    Go To Response Form Triggering Question While Editing Event
#    Go To Response Form Question And Select Option To Trigger Response Form
#    ${vehicle_details}  Add_Vehicle_Response_Form_Details_And_Return_Data
#    Verify Response Form Added Toast Message
#    Navigate To Submitted Response List
#    Validate_Date_Time_Shown_In_Submitted_Response_List
#    Verify Added Response Form Shown Under Submitted Response List

Verify Adding Response Form Through Link Resource Option And Verify The Same In Response Form List
    [Documentation]    Test verify handling the error for invalid data in response form
    [Tags]  Response-Form  retest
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
    Close Response Form Preview Slideout
    Go To Responses Page Under DOB
    Select Second Response Form In The Widget List
    Verify Vehicle Response Form Data Under Preview Page  ${Form_Added_Through_LinkResource}
    Close Response Form Preview Slideout

Verify Adding Response Form Through Workflow And Validate Data In Response Form Edit Page
    [Documentation]    Test verify data added in Edit response forms
    [Tags]  Response-Form  retest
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

