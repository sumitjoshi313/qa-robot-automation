*** Settings ***
Documentation    this is a demo testing file
Library    Selenium2Library
Resource    ../WidgetExportVariables.robot

*** Keywords ***

Navigate To Event Module
     Wait Until Element Is Visible    ${LOCATOR_EVENTS_NAVBAR}
     Click Element    ${LOCATOR_EVENTS_NAVBAR}

Go To All Records Page Under Event Module
    Wait Until Element Is Visible    ${LOCATOR_ALL_RECORDS}    10
    Click Element      ${LOCATOR_ALL_RECORDS}
    sleep  5

Get Count Of Items In Widget
    Sleep    3
    wait until page contains element   ${COUNT_OF_ITEMS_IN_WIDGET}   40
    scroll element into view  ${COUNT_OF_ITEMS_IN_WIDGET}
    sleep  0.5s
    ${count}    Get Text    ${COUNT_OF_ITEMS_IN_WIDGET}
    [Return]  ${count}

Verify Total Count Under Saved Report
    [Arguments]  ${count}
    sleep  3
    capture page screenshot
    ${incident_row_count}    Get Text    ${LOCATOR_TOTAL_ROW_COUNT}
    run keyword and continue on failure  Should Be Equal  ${incident_row_count}    ${count}
    Log To Console    ${incident_row_count}

Navigate To Tasks Module
    scroll element into view  ${LOCATOR_TASKS_NAVBAR}
    Wait Until Element Is Visible    ${LOCATOR_TASKS_NAVBAR}
    Click Element    ${LOCATOR_TASKS_NAVBAR}

Go To Tasks Page Under Tasks Module
    Wait Until Element Is Visible      ${LOCATOR_TASKS_PAGE_TITLE}
    Click Element      ${LOCATOR_TASKS_PAGE_TITLE}

Navigate To Notifications module
    Scroll Element Into View    ${LOCATOR_NOTIFICATIONS_NAVBAR}
    Wait Until Element Is Visible    ${LOCATOR_NOTIFICATIONS_NAVBAR}
    Click Element    ${LOCATOR_NOTIFICATIONS_NAVBAR}

Go To Notifications Page Under Notifications Module
    Wait Until Element Is Visible      ${LOCATOR_NOTIFICATIONS_PAGE_TITLE}
    Click Element      ${LOCATOR_NOTIFICATIONS_PAGE_TITLE}
    sleep  5

Navigate To Dashboard Module
    Wait Until Element Is Visible    ${LOCATOR_DASHBOARDS_NAVBAR}
    Click Element    ${LOCATOR_DASHBOARDS_NAVBAR}

Go To People Page Under Dashboard Module
    scroll element into view  ${DASHBOARD_PEOPLE_PAGE}
    Wait Until Element Is Visible    ${DASHBOARD_PEOPLE_PAGE}  15  People page is not present in Dashboard Module
    Click Element    ${DASHBOARD_PEOPLE_PAGE}
    sleep  2

Navigate to Suspect List Widget
    Wait Until Element Is Visible    ${PEOPLE_SUSPECT_TAB}  15  Suspects tab is not present in People Dashboard page
    Click Element    ${PEOPLE_SUSPECT_TAB}
    sleep  2
    Wait Until Element Is Visible    ${TESTING_SUSPECT_LIST_WIDGET}
    Click Element    ${LOCATOR_TOGGLE_LIST_WIDGET_GRID_BUTTON}
    Sleep    3

Navigate to Witness List Widget
    Wait Until Element Is Visible    ${PEOPLE_WITNESS_TAB}  15  Witness tab is not present in People Dashboard page
    Click Element    ${PEOPLE_WITNESS_TAB}
    sleep  2
    Wait Until Element Is Visible    ${TESTING_WITNESS_LIST_WIDGET}  10   Witness widget is not present in the Witness tab
    Click Element    ${TESTING_WITNESS_LIST_WIDGET}
    Sleep    3

Navigate to Victim List Widget
    Wait Until Element Is Visible    ${PEOPLE_VICTIM_TAB}  15  Victim tab is not present in People Dashboard page
    Click Element    ${PEOPLE_VICTIM_TAB}
    sleep  2
    Wait Until Element Is Visible    ${TESTING_VICTIM_LIST_WIDGET}  10   Victims widget is not present in the Victim tab
    wait until element is visible  ${LOCATOR_TOGGLE_LIST_WIDGET_GRID_BUTTON}
    Click Element    ${LOCATOR_TOGGLE_LIST_WIDGET_GRID_BUTTON}
    Sleep    3

#After applying time frame filter and performing export
Select Time Frame Filter And Perform Widget Export
    Wait Until Element Is Visible   ${SELECT_TIMEFRAME_FILTER_BUTTON}    10
    Click Element    ${SELECT_TIMEFRAME_FILTER_BUTTON}
    Click Element    ${LAST_MONTH_TIMEFRAME_FILTER}
    Click Element    ${TIMEFRAME_FILTER_APPLY_BUTTON}

Export Widget And View The Report
    scroll element into view  ${LOCATOR_EXPORT_CSV_BUTTON}
    wait until element is visible  ${LOCATOR_EXPORT_CSV_BUTTON}  10  Export CSV button is not visible
    click element  ${LOCATOR_EXPORT_CSV_BUTTON}
    run keyword and warn on failure  wait until page contains  ${LOCATOR_EXPORT_NOTIFICATION}  15  Failed to show "${LOCATOR_EXPORT_NOTIFICATION}" after clicking on Generate Report button
    ${elapsed_time}=    Set Variable    0
    FOR    ${i}    IN RANGE    0    ${GENERATE_WAIT_TIME}/${CHECK_INTERVAL}
        ${element_present}=    Run Keyword And Return Status    wait until page contains   ${LOCATOR_EXPORT_COMPLETE}  5
        Run Keyword If    '${element_present}'=='True'    Exit For Loop
        ${elapsed_time}=    Evaluate    ${elapsed_time} + ${CHECK_INTERVAL}
    END
    Run Keyword If    '${elapsed_time}'=='${GENERATE_WAIT_TIME}'   Run Keyword And Continue On Failure   Fail    Failed to show "${LOCATOR_EXPORT_COMPLETE}" after waiting for ${GENERATE_WAIT_TIME} seconds
    click element  ${LOCATOR_VIEW_BUTTON}
    sleep  1
    Wait Until Element Is Visible    ${LOCATOR_SAVED_REPORT}  15

Verify Downloading The Exported Report
    wait until element is visible  ${LOCATOR_EXPORT_CSV_BUTTON}  10  Export CSV button is not visible
    run keyword and ignore error  Create Directory  ${DOWNLOAD_PATH}
    ${initial_file_count}=    Count Files In Directory    ${DOWNLOAD_PATH}
    click element  ${LOCATOR_EXPORT_CSV_BUTTON}
    ${elapsed_time}=    Set Variable    0
    FOR    ${i}    IN RANGE    0    ${DOWNLOAD_WAIT_TIME}/${CHECK_INTERVAL}
        ${current_file_count}=    Count Files In Directory    ${DOWNLOAD_PATH}
        Run Keyword If    ${current_file_count} > ${initial_file_count}    Log    New file detected
        Run Keyword If    ${current_file_count} > ${initial_file_count}    Return From Keyword
        Sleep    ${CHECK_INTERVAL}
        ${elapsed_time}=    Evaluate    ${elapsed_time} + ${CHECK_INTERVAL}
    END
    Fail    No new file found in directory "${DOWNLOAD_PATH}" after ${DOWNLOAD_WAIT_TIME} seconds

Apply a event query filter and perform event widget export
     Navigate To Event Module
     Go To All Records Page Under Event Module
     Wait Until Element Is Visible    ${OPEN_IN_PROGRESS_WIDGET}    10
     Wait Until Element Is Visible    xpath://mat-chip[@id='add-query']
     Click Element    xpath://mat-chip[@id='add-query']
     Wait Until Element Is Visible    xpath://input[@id='query-name']
     Click Element    xpath://input[@id='query-name']
     Input Text    xpath://input[@id='query-name']    new_testing
     Wait Until Element Is Visible    xpath://input[@placeholder='Please select']
     Click Element    xpath://input[@placeholder='Please select']
     Click Element    xpath://div[text()='Or ']
     Click Element    xpath://button[contains(text(),'+ Group')]
     Click Element    xpath://query-builder[@class='ng-star-inserted']//button[@class='filter-btn ng-star-inserted'][normalize-space()='+ Filter']
     Click Element    xpath://*[@name="queryBuilderValueField"]//input[@placeholder="Please select"]
     Click Element    xpath://div[contains(text(),'Reporter')]
     #to be done further

Task Widget Export
    Wait Until Element Is Visible   ${LOCATOR_EXPORT_CSV_BUTTON}    15
    Sleep    3
    Click Element    ${LOCATOR_EXPORT_CSV_BUTTON}
#    ${Current_Time}=    Get Current Date    result_format= %d/%m/%Y %H:%M
#    log to console   date and time of task export:${Current_Time}
    Wait Until Page Contains    ${LOCATOR_EXPORT_NOTIFICATION}    15
    Wait Until Page Contains    ${LOCATOR_EXPORT_COMPLETE}   20
    Click Element    ${LOCATOR_VIEW_BUTTON}
    Wait Until Element Is Visible    ${LOCATOR_SAVED_REPORT}    10
    Wait Until Element Is Visible    ${LOCATOR_EXPORT_CSV_BUTTON}    10
#    ${Task_exported_time}=    Get Current Date    result_format=Note added on %d/%m/%Y at %H:%M
#    Log To Console    date and time on task export page:${Task_exported_time}
    Click Element    ${LOCATOR_EXPORT_CSV_BUTTON}
    Sleep    3
#    [Return]  ${Current_Time}    ${Task_exported_time}

Apply a task query filter and perform Export
    [Documentation]    Apply query builder and perform task widget export
    Navigate To Tasks Module
    Go To Tasks Page Under Tasks Module
    Wait Until Element Is Visible    ${TASKS_PAGE_Task_WIDGET}   10    widget named as tasks was not visible
    Sleep    3
    Wait Until Element Is Visible    ${Add query}    5    add query button was not visible
    Click Element    ${Add query}
    Wait Until Element Is Visible    ${SELECT_SAVED_FILTER}    10    select saved filter was not visible
    Click Element    ${SELECT_SAVED_FILTER}
    Click Element    ${SEARCH_SELECT_SAVED_FILTER}
    Input Text    ${SEARCH_SELECT_SAVED_FILTER}    Automation
    Sleep    2
    Click Element    ${SAVED_FILTER_SELECTED_OPTION}
    Sleep     1
    Wait Until Element Is Visible    ${SAVE_AND_RUN_BUTTON}    10    save and run button was not visible
    Click Element   ${SAVE_AND_RUN_BUTTON}
    Wait Until Element Is Visible    ${OVERWRITE_BUTTON}     10    overwrite button is not visible
    Click Element     ${OVERWRITE_BUTTON}
    sleep  5
    Wait Until Element Is Visible   ${APPLIED_QUERY_CHIP}    5    applied query chip was not visible
    Scroll Element Into View    ${TASK_WIDGET_ROW_COUNT}
    Wait Until Element Is Visible    ${TASK_WIDGET_ROW_COUNT}    10    task widget row count was not visible
    Sleep    5
    ${query_applied_task_row_count}    Get Text     ${TASK_WIDGET_ROW_COUNT}
    Task Widget Export
    ${query_applied_task_export_row_count}    Get Text    ${EXPORTED_TASK_ROW_COUNT}
    Should Be Equal As Numbers    ${query_applied_task_row_count}    ${query_applied_task_export_row_count}

Select overdue Query chip and perform task export
    [Documentation]    Apply overdue filter and perform task widget export
    Navigate To Tasks Module
    Go To Tasks Page Under Tasks Module
    Wait Until Element Is Visible    ${OVERDUE_QUERY_CHIP}    5    overdue query chip is not visible
    Click Element    ${OVERDUE_QUERY_CHIP}
    Wait Until Element Is Visible    ${TASK_REFERENCE_WIDGET_HEADER}    10    task reference header is not visible
    Scroll Element Into View     ${OVERDUE_TASK_WIDGET_ROW_COUNT}
    Sleep    3
    Scroll Element Into View     ${OVERDUE_TASK_WIDGET_ROW_COUNT}
    Wait Until Element Is Visible     ${OVERDUE_TASK_WIDGET_ROW_COUNT}     10    overdue record count is not visible
    ${overdue_chip_applied_count}    Get Text    ${OVERDUE_TASK_WIDGET_ROW_COUNT}
    Task Widget Export
    ${overdue_chip_applied_export_count}    Get Text    ${EXPORTED_TASK_ROW_COUNT}
    Should Be Equal As Numbers    ${overdue_chip_applied_count}    ${overdue_chip_applied_export_count}    the row count is not equal when overdue query is applied

Perform Task widget export and verify the data source in the export page
    [Documentation]    Verify the data source on the task export page
    Navigate To Tasks Module
    Go To Tasks Page Under Tasks Module
    Task Widget Export
    Wait Until Element Is Visible    ${DATA_SOURCE_TASK_EXPORT_PAGE}    5    data source is not visible after 5 seconds

Verify deleting the report in the export page and then performing new export and verifying the naming convention
    Navigate To Tasks Module
    Go To Tasks Page Under Tasks Module
    Task Widget Export
    Wait Until Element Is Visible    ${task_widget_export_naming_convention}    5    task export csv file is not visible
    ${exported_task_csv_file_before_deletion}    Get Text    ${task_widget_export_naming_convention}
    Click Element    ${THREE_DOTS_ON_EXPORT_PAGE}
    Click Element    ${DELETE_REPORT_BUTTON}
    Wait Until Element Is Visible    ${DELETE_DIALOG_BOX}    10    dialog box is not visible
    Click Element    ${DIALOG_BOX_DELETE_BUTTON}
    Wait Until Page Contains    Deleted    5    Deleted toast message is not visible
    Sleep    2
    Navigate To Tasks Module
    Go To Tasks Page Under Tasks Module
    Task Widget Export
    Wait Until Element Is Visible    ${task_widget_export_naming_convention}    5    the naming convention is not visible
    ${exported_task_csv_file_after_deletion}    Get Text    ${task_widget_export_naming_convention}
    Should Be Equal    ${exported_task_csv_file_before_deletion}    ${exported_task_csv_file_after_deletion}    the file name validation has failed

Go to tasks widget export page
    Navigate To Tasks Module
    Go To Tasks Page Under Tasks Module
    Wait Until Element Is Visible    ${LOCATOR_EXPORT_CSV_BUTTON}   20    export csv button is not visible
    Sleep    3
    Click Element    ${LOCATOR_EXPORT_CSV_BUTTON}
    Wait Until Page Contains    ${LOCATOR_EXPORT_NOTIFICATION}     20    export toast message is not visible
    Wait Until Page Contains    ${LOCATOR_EXPORT_COMPLETE}     20    export completed toast message is not visible
    Click Element    ${LOCATOR_VIEW_BUTTON}
    Wait Until Element Is Visible    ${LOCATOR_SAVED_REPORT}    10    saved report section is not visible

verify the naming convention of the file while exporting the task widget
    [Documentation]    Verify the file name under saved reports while exporting the task widget
    Wait Until Element Is Visible    ${task_widget_export_naming_convention}    10    the naming convention is not visible
    ${extracted_task_widget_export_naming_convention}    Get Text     ${task_widget_export_naming_convention}
    Log To Console    ${extracted_task_widget_export_naming_convention}

Verify date and time of the task export
    [Documentation]    Verify the date and time while exporting the task widget
    Navigate To Tasks Module
    Go To Tasks Page Under Tasks Module
    Wait Until Element Is Visible   ${LOCATOR_EXPORT_CSV_BUTTON}    15    export csv button is not visible
    Sleep    3
    ${Exported_Time}=    Get Current Date    result_format=%d/%m/%Y %H:%M
    log to console   Widget exported DateTime: ${Exported_Time}
    Click Element    ${LOCATOR_EXPORT_CSV_BUTTON}
    Wait Until Page Contains    ${LOCATOR_EXPORT_NOTIFICATION}    15
    Wait Until Page Contains    ${LOCATOR_EXPORT_COMPLETE}   20
    Click Element    ${LOCATOR_VIEW_BUTTON}
    Wait Until Element Is Visible    ${LOCATOR_SAVED_REPORT}    5    saved report section is not visible
    Wait Until Element Is Visible    ${LOCATOR_EXPORT_CSV_BUTTON}    5     export csv button is not visible
    Wait Until Element Is Visible    ${task_export_date_and_time}    5    date and time is not visible on export page
    ${date_and_time_in_Export_Module}    Get Text    ${task_export_date_and_time}
    Log To Console    ${date_and_time_in_Export_Module}
    should be equal  ${Exported_Time}  ${date_and_time_in_Export_Module}  Date of export is not correct in export module
#    Navigate To Tasks Module
#    Go To Tasks Page Under Tasks Module
#    Go To Tasks Widget Export Page
#    Wait Until Element Is Visible    ${task_export_date_and_time}    5
#    ${extracted_task_export_date_and_time}    Get Text    ${task_export_date_and_time}
#    Log To Console    ${extracted_task_export_date_and_time}

Add a new task and perform task widget export
    [Documentation]    Adding a new task and post it performing task export
    [Arguments]  ${add_attachment}=no
    Navigate To Tasks Module
    Go To Tasks Page Under Tasks Module
    wait until element is visible  ${ADD_NEW_TASK}   10   Add new task button (+) is not shown
    sleep  1
    click element  ${ADD_NEW_TASK}
    wait until element is visible  ${ASSIGN_TASK_SLIDEOUT}   10  Assign task slideout is not shown
    wait until element is visible  ${TASK_TITLE_HEADER}   10  Task title header is not shown
    wait until element is visible  ${TASK_TITLE_TEXTBOX}   10  Task title text field is not shown
    input text   ${TASK_TITLE_TEXTBOX}    AdityaAutomatedTask
    wait until element is visible   ${TASK_TYPE_HEADER}  10  Task type header is not shown
    wait until element is visible   ${TASK_TYPE_DROPDOWN}  10  Task type drop down is not shown
    click element  ${TASK_TYPE_DROPDOWN}
    ${dropdown_options}  CREATE LIST  Audit / Review   Incident Response  Operational Task  Dispatch
    ${task_type_selected}=  Evaluate  random.choice($dropdown_options)
    log to console  ${task_type_selected}
    wait until element is visible  //div[@role='option' and contains(text(),'${task_type_selected}')]   10  Task type '${task_type_selected}' is not shown
    click element   //div[@role='option' and contains(text(),'${task_type_selected}')]
    wait until page contains element  ${TASK_ASSIGNED_TO_LABEL}  10  Assigned To label is not shown
    click element  ${TASK_ASSIGNED_TO_FIELD}
    wait until element is visible  ${TASK_ASSIGNED_TO_SEARCH_BOX}  5  Search box is not shown
    input text  ${TASK_ASSIGNED_TO_SEARCH_BOX}    ${NEW_ASSIGNE.${env}}
    wait until element is visible  ${TASK_ASSIGNED_TO_SEARCHED_RESULT}  10
    click element  ${TASK_ASSIGNED_TO_SEARCHED_RESULT}
    wait until page contains element  ${TASK_DUE_DATE_TIME_LABEL}  5
    click element  ${TASK_DUE_DATE_TIME}
    SLEEP  2
    ${Tomorrow_Date} =    Get Current Date   increment=1 Day  result_format=%d/%m/%Y %H:%M
    log to console  ${Tomorrow_Date}
    Set_Date_And_Time  ${Tomorrow_Date}
    sleep  1
    ${Due_Date_Selected}   get element attribute  ${TASK_DUE_DATE_TIME}  value
    wait until page contains element  ${TASK_INSTRUCTIONS_LABEL}  10  Instructions label is not shown
    wait until page contains element  ${TASK_INSTRUCTIONS_TEXTBOX}  10   Instructions textbox is not shown
    input text  ${TASK_INSTRUCTIONS_TEXTBOX}  This is automated instruction added
    capture page screenshot
    wait until page contains element  ${TASK_SLIDEOUT_CLOSE_BUTTON}  5  Close button not shown in Add task slideout
    wait until page contains element  ${TASK_SLIDEOUT_SAVE_BUTTON}  5  Save button not shown in Add task slideout
    click element  ${TASK_SLIDEOUT_SAVE_BUTTON}
    wait until page contains  has been added successfully  15   Toast message is not shown
    Sleep    4

Verify the task reference of newly added task
    [Documentation]    Verify task reference of the newly added task on the task export page
    Click Element    ${LOCATOR_EXPORT_CSV_BUTTON}
    Wait Until Page Contains    ${LOCATOR_EXPORT_NOTIFICATION}     30
    Wait Until Page Contains    ${LOCATOR_EXPORT_COMPLETE}     30
    Click Element    ${LOCATOR_VIEW_BUTTON}
    Wait Until Element Is Visible    ${LOCATOR_SAVED_REPORT}    10
    ${extracted_task_reference}    Get Text    xpath://div[@row-id='0']
    Log To Console    ${extracted_task_reference}

Verify Task Reference column header in task export page
    Wait Until Element Is Visible    ${TASK_REFERENCE_EXPORT_PAGE_COLUMN_HEADER}    10
    ${extracted_task_reference_column_header}    Get Text    ${TASK_REFERENCE_EXPORT_PAGE_COLUMN_HEADER}
    Log To Console    ${extracted_task_reference_column_header}
    Click Element    ${TASK_REFERENCE_CHECKBOX}

Verify Task Title column header in task export page
    Wait Until Element Is Visible    ${TASK_TITLE_EXPORT_PAGE_COLUMN_HEADER}
    ${extracted_task_title_column_header}    Get Text    ${TASK_TITLE_EXPORT_PAGE_COLUMN_HEADER}
    Log To Console    ${extracted_task_title_column_header}
    Click Element    ${TASK_TITLE_CHECKBOX}

Verify Task Type column header in task export page
    Wait Until Element Is Visible    ${TASK_TYPE_EXPORT_PAGE_COLUMN_HEADER}
    ${extracted_task_type_column_header}    Get Text    ${TASK_TYPE_EXPORT_PAGE_COLUMN_HEADER}
    Log To Console    ${extracted_task_type_column_header}
    Click Element    ${TASK_TYPE_CHECKBOX}

Verify Assigned To column header in task export page
    Wait Until Element Is Visible    ${ASSIGNED_TO_EXPORT_PAGE_COLUMN_HEADER}
    ${extracted_assigned_to_column_header}    Get Text    ${ASSIGNED_TO_EXPORT_PAGE_COLUMN_HEADER}
    Log To Console    ${extracted_assigned_to_column_header}
    Click Element    ${ASSIGNED_TO_CHECKBOX}

Verify Created By column header in task export page
    Wait Until Element Is Visible    ${CREATED_BY_EXPORT_PAGE_COLUMN_HEADER}
    ${extracted_created_by_column_header}    Get Text    ${CREATED_BY_EXPORT_PAGE_COLUMN_HEADER}
    Log To Console    ${extracted_created_by_column_header}
    Click Element    ${CREATED_BY_CHECKBOX}

Verify Created date and time column header in task export page
    Wait Until Element Is Visible    ${CREATED_DATE_AND_TIME_EXPORT_PAGE_COLUMN_HEADER}
    ${extracted_created_date_and_time_column_header}    Get Text    ${CREATED_DATE_AND_TIME_EXPORT_PAGE_COLUMN_HEADER}
    Log To Console    ${extracted_created_date_and_time_column_header}
    scroll element into view  ${CREATED_DATE_AND_TIME_CHECKBOX}
    click element  ${CREATED_DATE_AND_TIME_CHECKBOX}


Verify Due date and time column header in task export page
    Scroll Element Into View    ${DUE_DATE_AND_TIME_EXPORT_PAGE_COLUMN_HEADER}
    Wait Until Element Is Visible    ${DUE_DATE_AND_TIME_EXPORT_PAGE_COLUMN_HEADER}
    ${extracted_due_date_time_column_header}    Get Text    ${DUE_DATE_AND_TIME_EXPORT_PAGE_COLUMN_HEADER}
    Log To Console    ${extracted_due_date_time_column_header}
    scroll element into view  ${DUE_DATE_AND_TIME_CHECKBOX}
    click element  ${DUE_DATE_AND_TIME_CHECKBOX}

Verify Event Reference column header in task export page
    Wait Until Element Is Visible    ${EVENT_REFERENCE_EXPORT_PAGE_COLUMN_HEADER}    10
    ${extracted_event_reference_column_header}    Get Text    ${EVENT_REFERENCE_EXPORT_PAGE_COLUMN_HEADER}
    Log To Console    ${extracted_event_reference_column_header}

Verify Teams column header in task export page
    Wait Until Element Is Visible    ${TEAMS_EXPORT_PAGE_COLUMN_HEADER}
    ${extracted_teams_column_header}    Get Text    ${TEAMS_EXPORT_PAGE_COLUMN_HEADER}
    Log To Console    ${extracted_teams_column_header}

Verify Task Status column header in task export page
    Wait Until Element Is Visible    ${TASK_STATUS_EXPORT_PAGE_COLUMN_HEADER}
    ${extracted_task_status_column_header}    Get Text    ${TASK_STATUS_EXPORT_PAGE_COLUMN_HEADER}
    Log To Console    ${extracted_task_status_column_header}

Perform task export after performing column selection and verify the column headers in the export page
    Navigate To Tasks Module
    Go To Tasks Page Under Tasks Module
    Wait Until Element Is Visible    ${EDIT_BUTTON_LIST_WIDGET}    10
    Wait Until Element Is Visible    ${COLUMN_TOOLBOX}    10
    Click Element     ${COLUMN_TOOLBOX}
    Click Element    ${TASK_REFERENCE_CHECKBOX}
    Click Element    ${TASK_TITLE_CHECKBOX}
    Click Element    ${TASK_TYPE_CHECKBOX}
    Click Element    ${LOCATOR_EXPORT_CSV_BUTTON}
    Wait Until Page Contains    ${LOCATOR_EXPORT_NOTIFICATION}     20
    Wait Until Page Contains    ${LOCATOR_EXPORT_COMPLETE}     20
    Click Element    ${LOCATOR_VIEW_BUTTON}
    Page Should Not Contain Element    ${TASK_REFERENCE_EXPORT_PAGE_COLUMN_HEADER}     Task Reference is visible which is not correct
    Page Should Not Contain Element    ${TASK_TITLE_EXPORT_PAGE_COLUMN_HEADER}     Task Title is visible which is not correct
    Page Should Not Contain Element    ${TASK_TYPE_EXPORT_PAGE_COLUMN_HEADER}    Task Type is visible which is not correct

