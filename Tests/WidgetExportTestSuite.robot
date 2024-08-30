*** Settings ***
Documentation    Test suite for exporting data from various widgets on Synapse Analyst.
Resource    ../Resources/Keywords/General.robot
Resource    ../Resources/Keywords/WidgetExportKeywords.robot

Suite Setup      Open Browser And Login To Analyst App
Test Setup       Go To Home Page
Test Teardown    Stop Test Case Recording
Suite Teardown   Close Browser

*** Test Cases ***
Export Data From Event Widget
    [Tags]  widget-export
    [Documentation]  Export data from the Event widget, download the CSV file, and verify the count in the list widget before exporting and in the saved report.
    Navigate To Event Module
    Go To All Records Page Under Event Module
    ${count}   Get Count Of Items In Widget
    Export Widget And View The Report
    Verify Total Count Under Saved Report  ${count}
    Verify Downloading The Exported Report

Export Data From Task Widget
    [Tags]  widget-export
    [Documentation]  Export data from the Task widget, download the CSV file, and verify the count in the list widget before exporting and in the saved report.
    Navigate To Tasks Module
    Go To Tasks Page Under Tasks Module
    ${count}   Get Count Of Items In Widget
    Export Widget And View The Report
    Verify Total Count Under Saved Report  ${count}
    Verify Downloading The Exported Report

Export Data From Notification Widget
    [Tags]  widget-export
    [Documentation]  Export data from the Notification widget, download the CSV file, and verify the count in the list widget before exporting and in the saved report.
    Navigate To Notifications module
    Go To Notifications Page Under Notifications Module
    ${count}   Get Count Of Items In Widget
    Export Widget And View The Report
    Verify Total Count Under Saved Report  ${count}
    Verify Downloading The Exported Report

Export Data From Dashboard Suspect Widget
    [Tags]  widget-export
    [Documentation]  Export data from the Dashboard Suspect widget, download the CSV file, and verify the count in the list widget before exporting and in the saved report.
    Navigate To Dashboard Module
    Go To People Page Under Dashboard Module
    Navigate To Suspect List Widget
    ${count}   Get Count Of Items In Widget
    Export Widget And View The Report
    Verify Total Count Under Saved Report  ${count}
    Verify Downloading The Exported Report

Export Data From Dashboard Witness Widget
    [Tags]  widget-export
    [Documentation]  Export data from the Dashboard Witness widget, download the CSV file, and verify the count in the list widget before exporting and in the saved report.
    Navigate To Dashboard Module
    Go To People Page Under Dashboard Module
    Navigate To Witness List Widget
    ${count}   Get Count Of Items In Widget
    Export Widget And View The Report
    Verify Total Count Under Saved Report  ${count}
    Verify Downloading The Exported Report

Export Data From Dashboard Victim Widget
    [Tags]  widget-export
    [Documentation]  Export data from the Dashboard Victim widget, download the CSV file, and verify the count in the list widget before exporting and in the saved report.
    Navigate To Dashboard Module
    Go To People Page Under Dashboard Module
    Navigate to Victim List Widget
    ${count}   Get Count Of Items In Widget
    Export Widget And View The Report
    Verify Total Count Under Saved Report  ${count}
    Verify Downloading The Exported Report

Adding the Timeframe filter and performing export
    [Tags]  widget-export
    [Documentation]  Apply the timeframe filter on the Event widget, perform the export, download the CSV file, and verify the count in the list widget before exporting and in the saved report.
    Navigate To Event Module
    Go To All Records Page Under Event Module
    Select Time Frame Filter And Perform Widget Export
    sleep  5
    ${count}   Get Count Of Items In Widget
    Export Widget And View The Report
    Verify Total Count Under Saved Report  ${count}
    Verify Downloading The Exported Report

Adding a new task and the perform task widget export
    [Documentation]    Adding a new task and post it performing task export
    [Tags]    widget-export
    Add A New Task And Perform Task Widget Export
    Verify The Task Reference Of Newly Added Task

Verify all the column headers on the task export page
    [Documentation]    Verify all the columns on the task export page
    [Tags]    widget-export
    Go To Tasks Widget Export Page
    Verify Task Reference Column Header In Task Export Page
    Verify Task Title Column Header In Task Export Page
    Verify Task Type Column Header In Task Export Page
    Verify Assigned To Column Header In Task Export Page
    Verify Created By Column Header In Task Export Page
    Verify Created Date And Time Column Header In Task Export Page
    Verify Due Date And Time Column Header In Task Export Page
    Verify Event Reference Column Header In Task Export Page
    Verify Teams Column Header In Task Export Page
    Verify Task Status Column Header In Task Export Page

verify data source at the time of task widget export in the export page
    [Documentation]    Verify the data source on the task export page
    [Tags]    widget-export
    Perform Task Widget Export And Verify The Data Source In The Export Page

Verify the task export csv file name in the task export page
    [Documentation]    Verify the file name under saved reports while exporting the task widget
    [Tags]    widget-export
    Go To Tasks Widget Export Page
    Verify The Naming Convention Of The File While Exporting The Task Widget

Verify the date and time component while performing task export
    [Documentation]    Verify the date and time while exporting the task widget
    [Tags]    widget-export
    Verify Date And Time Of The Task Export

Task widget export post applying overdue query chip
    [Documentation]    Apply overdue filter and perform task widget export
    [Tags]    widget-export
    Select Overdue Query Chip And Perform Task Export


Verify task widget export column headers after performing column selection
    [Documentation]    Perform  column selection and verify the column headers
    [Tags]    widget-export
    Perform Task Export After Performing Column Selection And Verify The Column Headers In The Export Page

Task widget export post applying query filter
    [Documentation]    Apply query builder and perform task widget export
    [Tags]    widget-export
    Apply A Task Query Filter And Perform Export

Verify deleting report and perform export
    [Documentation]    Delete saved report and perform export again to verify the exported file name
    [Tags]    widget-export
    Verify deleting the report in the export page and then performing new export and verifying the naming convention


