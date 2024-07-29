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
    Wait Until Element Is Visible    ${DASHBOARD_PEOPLE_PAGE}  15  People page is not present in Dashboard Module
    Click Element    ${DASHBOARD_PEOPLE_PAGE}

Navigate to Suspect List Widget
    Wait Until Element Is Visible    ${PEOPLE_SUSPECT_TAB}  15  Suspects tab is not present in People Dashboard page
    Click Element    ${PEOPLE_SUSPECT_TAB}
    Wait Until Element Is Visible    ${TESTING_SUSPECT_LIST_WIDGET}
    Click Element    ${LOCATOR_TOGGLE_LIST_WIDGET_GRID_BUTTON}
    Sleep    3

Navigate to Witness List Widget
    Wait Until Element Is Visible    ${PEOPLE_WITNESS_TAB}  15  Witness tab is not present in People Dashboard page
    Click Element    ${PEOPLE_WITNESS_TAB}
    Wait Until Element Is Visible    ${TESTING_WITNESS_LIST_WIDGET}
    Click Element    ${TESTING_WITNESS_LIST_WIDGET}
    Sleep    3

Navigate to Victim List Widget
    Wait Until Element Is Visible    ${PEOPLE_VICTIM_TAB}  15  Victim tab is not present in People Dashboard page
    Click Element    ${PEOPLE_VICTIM_TAB}
    Wait Until Element Is Visible    ${TESTING_VICTIM_LIST_WIDGET}  10   Victims widget is not present in the Victim tab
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
