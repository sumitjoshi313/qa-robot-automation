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
