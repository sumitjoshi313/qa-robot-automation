*** Settings ***
Library    Selenium2Library
Resource    ../Resources/Keywords/TaskChartWidget_Keywords.robot
Resource    ../Resources/Keywords/General.robot
Resource    ../Resources/Keywords/DashboardKeywords.robot

Suite Setup      Open Browser And Login To Analyst App
Test Setup       Go To Home Page
Test Teardown    Stop Test Case Recording
Suite Teardown   Close Browser

*** Test Cases ***
verifyChartWidgetContainsTaskAsDataSource
    [Documentation]    Verifies that the chart widget includes the task as its data source by performing a series of actions including adding and configuring widgets.
    [Tags]    task-chart-widget
    Navigate To Dashboard Page
    Add And Verify New Dashboard Page
    Edit Added Dashboard Page
    Adding First Widget
    Adding Chart Widget
    Adding Bar Type Chart Widget
    ${Widget_name}    Enter Chart Widget Name
    Assigning Task As Data Source To Widget
    Configuring Task Chart Widget
    Navigating To Configuration Page Of Widget
    Navigating To Final Page
    Saving Widget
    Saving Page
    Verifying Added Task Chart Widget    ${Widget_name}
    [Teardown]    Run Keywords    Stop Test Case Recording    AND    Delete Dashboard Page
