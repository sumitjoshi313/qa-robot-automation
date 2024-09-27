*** Settings ***
Resource    ../Resources/Keywords/NotificationsKeywords.robot
Resource    ../Resources/Variables.robot
Resource    ../Resources/Keywords/General.robot
Resource    ../Resources/Keywords/NewEventKeywords.robot
Resource    ../Resources/Keywords/SearchKeywords.robot
Resource    ../Resources/Keywords/TasksKeywords.robot
Resource    ../Resources/Keywords/DashboardKeywords.robot

Suite Setup      Open Browser And Login To Analyst App
Test Setup       Go To Home Page
Test Teardown    Stop Test Case Recording
Suite Teardown   Close Browser

*** Test Cases ***
Verify Email Notification Recieved For Event Creation
    [Documentation]    Verify if the email with a specific subject is received for event creation
    [Tags]  Gmail-Notification   Notification-Rule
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
    Verify Toast Message for Event Created Successfull
    Verify Event Created Successfully
    ${Event_Title}  Get Event Title From Detail Page
    ${Expected_Subject}  set variable  NEW INCIDENT: ${Event_Title}
    ${Expected_Subject_Only_Email}  set variable  NEW INCIDENT: ${Event_Title} - Only Email
    run keyword and continue on failure  Verify mail recieved with subject  ${Expected_Subject}
    Verify mail recieved with subject  ${Expected_Subject_Only_Email}

Verify Email Notification Recieved For Event Status Change
    [Documentation]    Verify if the email with a specific subject is received for event status change
    [Tags]  Gmail-Notification   Notification-Rule
    Navigate To Search Page
    Search For Event  AA
    Verify Search Page Elements
    View The Searched Event
    ${first_status}   Get Current Event Status In Event Detail Page
    log to console  First Event Status=${first_status}
    ${selected_status}  Change The Event Status
    ${second_status}   Get Current Event Status In Event Detail Page
    log to console  Second Event Status=${second_status}
    should be equal  ${selected_status}  ${second_status}
    should not be equal  ${first_status}  ${second_status}
    ${Event_Title}  Get Event Title From Detail Page
    ${Expected_Subject}  set variable  INCIDENT STATUS CHANGE to ${second_status} : ${Event_Title}
    ${Expected_Subject_Only_Email}  set variable  INCIDENT STATUS CHANGE to ${second_status} : ${Event_Title} - Only Email
    run keyword and continue on failure  Verify mail recieved with subject  ${Expected_Subject}
    Verify mail recieved with subject  ${Expected_Subject_Only_Email}

Verify Email Notification Recieved For Event Priority Change
    [Documentation]    Verify if the email with a specific subject is received for event priority change
    [Tags]  Gmail-Notification   Notification-Rule
    Navigate To Search Page
    Search For Event  AA
    Verify Search Page Elements
    View The Searched Event
    ${first_priority}   Get Current Event Priority In Event Detail Page
    log to console  First Event Priority=${first_priority}
    ${selected_priority}  Change The Event Priority
    ${second_priority}   Get Current Event Priority In Event Detail Page
    log to console  Second Event Priority=${second_priority}
    should be equal  ${selected_priority}  ${second_priority}
    should not be equal  ${first_priority}  ${second_priority}
    ${Event_Title}  Get Event Title From Detail Page
    ${Expected_Subject}  set variable  INCIDENT PRIORITY CHANGE to ${second_priority} : ${Event_Title}
    ${Expected_Subject_Only_Email}  set variable  INCIDENT PRIORITY CHANGE to ${second_priority} : ${Event_Title} - Only Email
    run keyword and continue on failure  Verify mail recieved with subject  ${Expected_Subject}
    Verify mail recieved with subject  ${Expected_Subject_Only_Email}

Verify Email Notification Recieved For Re-assigning Event To A User
    [Documentation]    Verify if the email with a specific subject is received for re-assigning event to a user
    [Tags]  Gmail-Notification   Notification-Rule
    Navigate To Search Page
    Search For Event  AA
    Verify Search Page Elements
    View The Searched Event
    ${first_assigned}   Get Assigned To User In Event Detail Page
    log to console  First Assigned To=${first_assigned}
    ${selected_owner}  Assign User To The Event
    ${second_assigned}   Get Assigned To User In Event Detail Page
    log to console  Second Assigned To=${second_assigned}
    should be equal  ${selected_owner}  ${second_assigned}
    should not be equal  ${first_assigned}  ${second_assigned}
    ${Event_Title}  Get Event Title From Detail Page
    ${Expected_Subject}  set variable  INCIDENT ASSIGNED TO : ${Event_Title}
    ${Expected_Subject_Only_Email}  set variable  INCIDENT ASSIGNED TO : ${Event_Title} - Only Email
    run keyword and continue on failure  Verify mail recieved with subject  ${Expected_Subject}
    Verify mail recieved with subject  ${Expected_Subject_Only_Email}

Verify Email Notification Recieved For Assigning Task To A User
    [Documentation]    Verify if the email with a specific subject is received for re-assigning task to a user
    [Tags]  Gmail-Notification   Notification-Rule
    Navigate To Tasks Module
    Go To Tasks Page In Task Module
    ${TASK_REFERENCE}   ${NEW_ASSIGNE}   Update Assigned To For Task
    ${Expected_Subject}  set variable  TASK ASSIGNED TO ${NEW_ASSIGNE}
    ${Expected_Subject_Only_Email}  set variable  TASK ASSIGNED TO ${NEW_ASSIGNE} - Only Email
    run keyword and continue on failure  Verify mail recieved with subject  ${Expected_Subject}
    Verify mail recieved with subject  ${Expected_Subject_Only_Email}
