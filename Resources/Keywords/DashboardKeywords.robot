*** Settings ***
Library    Selenium2Library
Library    Collections
Library    DateTime
Resource   ../Variables.robot
Resource   General.robot

*** Keywords ***
Navigate To DashBoard Page
    wait until element is visible  ${DASHBOARDS_MODULE}  5  Dashboard mobule is not shown
    click element   ${DASHBOARDS_MODULE}

Verify Dashboard Page Elements
    [Documentation]    Verifies elements on the Dashboard page.
    Wait Until Element Is Visible    ${DASHBOARD_HEADER}  30   Dashboard header is not shown in Dashboard Page
    @{Dashboard_Locators} =     Create List    ${DASHBOARD_HAMBUGER_BUTTON}    ${DASHBOARD_ADD_PAGE_BUTTON}   ${DASHBOARD_FILTER_LIST}   ${DASHBOARD_PAGES_NAME}  ${DASHBOARD_PAGE_MENU}
                         ...      ${SELECTED_DASHBOARD_TITLE}   ${SELECTED_DASHBOARD_DESCRIPTION}   ${DASHBOARD_SELECT_TIMEFRAME_DROPDOWN}    ${DASHBOARD_FILTER_BUTTON}
#                         ...      ${DASHBOARD_3DOTS_BUTTON}
                         ...      ${DASHBOARD_REFRESH_BUTTON}  ${DASHBOARD_SHARE_BUTTON}  ${DASHBOARD_3DOTS_BUTTON}   #651 site has refresh and share options
    General.Verify_Elements_In_Page  @{Dashboard_Locators}

Add And Verify New Dashboard Page
    ${Current_Time} =    Get Current Date   increment=00:00:00  result_format=%m-%d_%H-%M-%S
    ${Name}  set variable    Automation_${Current_Time}
    ${Description}  set variable    Automation added description on ${Current_Time}
    Wait Until Element Is Visible  ${DASHBOARD_ADD_PAGE_BUTTON}  15  Add page button in dashboard is not shown
    click element  ${DASHBOARD_ADD_PAGE_BUTTON}
    Wait Until Element Is Visible  ${DASHBOARD_ADD_PAGE_TITLE}  15  Add page slideout form is not shown
    Wait Until Element Is Visible  ${DASHBOARD_NAME_FIELD}  15  Name field is not shown in slideout
    Input Text    ${DASHBOARD_NAME_FIELD}    ${Name}
    sleep  1
    Wait Until Element Is Visible  ${DASHBOARD_DESCRIPTION_FIELD}  5  Description field is not shown in slideout
    Input Text    ${DASHBOARD_DESCRIPTION_FIELD}    ${Description}
    Wait Until Element Is Visible  ${DASHBOARD_ICON_FIELD}  15  Dashboard icon is not shown
    click element  ${DASHBOARD_ICON_FIELD}
    Wait Until Element Is Visible  ${DASHBOARD_ICON_SEARCH_BOX}  5  Name field is not shown in slideout
#    sleep  1
#    Input Text    ${DASHBOARD_ICON_SEARCH_BOX}    Auto
    Wait For Condition    return document.readyState == 'complete'    timeout=10s
    Wait Until Element Is Visible  ${DASHBOARD_ICON_RESULT_ITEM}  5  Dashboard icon not shown
    click element  ${DASHBOARD_ICON_RESULT_ITEM}
    run keyword and continue on failure  Wait Until Element Is Visible  ${DASHBOARD_CLOSE_BUTTON}  2  Close button is not shown
    sleep  2
    click element  ${DASHBOARD_SAVE_BUTTON}
    sleep  10
    wait until page contains element   ${DASHBOARD_PAGE1_NAME}   15
    scroll element into view  ${DASHBOARD_PAGE1_NAME}
    run keyword and continue on failure  wait until element contains   ${DASHBOARD_PAGE1_NAME}   ${Name}   15
    run keyword and continue on failure  wait until element contains   ${SELECTED_DASHBOARD_TITLE}   ${Name}   3
    run keyword and continue on failure  wait until element contains   ${SELECTED_DASHBOARD_DESCRIPTION}   ${Description}   3
    set suite variable  ${Created_DashboardPage_Name}  ${Name}
    set suite variable  ${Created_DashboardPage_Description}  ${Description}
    log to console  Added Dashboard page with title "${Name}" and description "${Description}"

Edit Added Dashboard Page
    wait until element is visible  //*[text()='${Created_DashboardPage_Name}']/parent::div/span/button  5  Dashboard doesnot conatian page with name '${Created_DashboardPage_Name}'
    click element  //*[text()='${Created_DashboardPage_Name}']/parent::div/span/button
    wait until element is visible  ${DASHBOARD_EDIT_PAGE_OPTION}  5  Delete option is not shown
    click element   ${DASHBOARD_EDIT_PAGE_OPTION}
    wait until page contains element  ${DASHBOARD_SLIDEOUT_TITLE}  10  Dashboard edit page Slideout not shown
    element should contain  ${DASHBOARD_SLIDEOUT_TITLE}  ${Created_DashboardPage_Name}

Delete Dashboard Page
    ${status}  run keyword and return status  wait until element is visible  ${DASHBOARD_CLOSE_BUTTON}  1
    run keyword if    '${status}'=='True'       click element  ${DASHBOARD_CLOSE_BUTTON}
    wait until element is visible  //*[text()='${Created_DashboardPage_Name}']/parent::div/span/button  5  Dashboard doesnot conatian page with name '${Created_DashboardPage_Name}'
    click element  //*[text()='${Created_DashboardPage_Name}']/parent::div/span/button
    wait until element is visible  ${DASHBOARD_DELETE_PAGE_OPTION}  5  Delete option is not shown
    click element   ${DASHBOARD_DELETE_PAGE_OPTION}
    run keyword and continue on failure  wait until element contains   ${DASHBOARD_DELETE_CONFIRMATION}   ${Created_DashboardPage_Name}   5
    run keyword and continue on failure  Wait Until Element Is Visible  ${DASHBOARD_DELETE_CANCEL}  2  Cancel button is not shown
    click element  ${DASHBOARD_DELETE_CONFIRM}
    wait until page contains  Deleted  10  'Deleted' toast message is not shown
    sleep  2
    run keyword and continue on failure  wait until page does not contain  ${Created_DashboardPage_Name}   15
    run keyword and continue on failure  wait until element does not contain   ${SELECTED_DASHBOARD_TITLE}   ${Created_DashboardPage_Name}   3
    log to console  Deleted Dashboard page with title "${Created_DashboardPage_Name}"

Add Incidents List Widget In DashBoard Page
    ${Current_Time} =    Get Current Date   increment=00:00:00  result_format=%m-%d_%H-%M-%S
    ${Name}  set variable    AutomationWidget${Current_Time}
    wait until element is visible  ${DASHBOARD_ADD_WIDGET_BUTTON}  5  Add widget button is not shown
    click element   ${DASHBOARD_ADD_WIDGET_BUTTON}
    sleep  2
    wait until element is visible  ${DASHBOARD_LIST_WIDGET_OPTION}  5  List widget option is not shown
    click element   ${DASHBOARD_LIST_WIDGET_OPTION}
    sleep  2
    wait until element is visible  ${DASHBOARD_ADD_WIDGET_SLIDEOUT}  5  Add widget slideout is not shown
    wait until element is visible  ${DASHBOARD_WIDGET_TYPE_SELECTED}  5   widget Type is not shown
    element should contain  ${DASHBOARD_WIDGET_TYPE_SELECTED}   List Widget
    Input Text    ${DASHBOARD_WIDGET_TITLE_FIELD}    ${Name}
    wait until element is visible  ${DASHBOARD_DATA_SOURCE}
    click element  ${DASHBOARD_DATA_SOURCE}
    wait until element is visible  ${DASHBOARD_INCIDENTS_OPTION}
    click element  ${DASHBOARD_INCIDENTS_OPTION}
    sleep  1
    wait until element is visible     ${DASHBOARD_WIDGET_SIZE}
    click element     ${DASHBOARD_WIDGET_SIZE}
    sleep  1
    wait until element is visible   ${DASHBOARD_100_WIDGET_SIZE}
    click element    ${DASHBOARD_100_WIDGET_SIZE}
    scroll element into view  ${DASHBOARD_FIRST_NEXT_BUTTON}
    wait until element is visible    ${DASHBOARD_FIRST_NEXT_BUTTON}
    click element    ${DASHBOARD_FIRST_NEXT_BUTTON}
    wait until element is visible   ${DASHBOARD_QUERY_BUILDER_TOGGLE}  15
    click element    ${DASHBOARD_QUERY_BUILDER_TOGGLE}
    scroll element into view  ${DASHBOARD_SECOND_NEXT_BUTTON}
    wait until element is visible    ${DASHBOARD_SECOND_NEXT_BUTTON}
    click element    ${DASHBOARD_SECOND_NEXT_BUTTON}
    wait until element is visible    ${DASHBOARD_SUBMIT_BUTTON}
    click element    ${DASHBOARD_SUBMIT_BUTTON}
    wait until element is visible    ${DASHBOARD_SAVE_BUTTON}
    click element    ${DASHBOARD_SAVE_BUTTON}
    sleep  10
    ${status}  run keyword and return status  wait until element is visible  xpath=//h3[@class="m-portlet__head-text" and contains(text(),'${Name}')]   15
    run keyword if    '${status}'=='False'       Reload Page And Allow Location Access
    scroll element into view  //*[text()='${Created_DashboardPage_Name}']
    wait until page contains element  //*[text()='${Created_DashboardPage_Name}']
    click element  //*[text()='${Created_DashboardPage_Name}']
    wait until page contains element  xpath=//h3[@class="m-portlet__head-text" and contains(text(),'${Name}')]   20
    scroll element into view   xpath=//h3[@class="m-portlet__head-text" and contains(text(),'${Name}')]
    wait until element is visible  xpath=//h3[@class="m-portlet__head-text" and contains(text(),'${Name}')]   5
    capture page screenshot
    set suite variable  ${Created_ListWidget_Name}  ${Name}
    log to console  Added List widget with name "${Name}"

Update Dashboard Page Name And Title
    ${Current_Time}    Get Current Date   increment=00:00:00  result_format=%m-%d_%H-%M-%S
    ${Name}  set variable    Automation_${Current_Time}
    ${Description}  set variable    Automation updated description on ${Current_Time}
    Wait Until Element Is Visible  ${DASHBOARD_NAME_FIELD}  5  Name field is not shown in slideout
    Input Text    ${DASHBOARD_NAME_FIELD}    ${Name}
    sleep  1
    Wait Until Element Is Visible  ${DASHBOARD_DESCRIPTION_FIELD}  5  Description field is not shown in slideout
    Input Text    ${DASHBOARD_DESCRIPTION_FIELD}    ${Description}
    click element  ${DASHBOARD_SAVE_BUTTON}
    sleep  2
    scroll element into view    ${DASHBOARD_PAGE1_NAME}
    run keyword and continue on failure  wait until element contains   ${DASHBOARD_PAGE1_NAME}   ${Name}   15
    run keyword and continue on failure  wait until element contains   ${SELECTED_DASHBOARD_TITLE}   ${Name}   3
    run keyword and continue on failure  wait until element contains   ${SELECTED_DASHBOARD_DESCRIPTION}   ${Description}   3
    set suite variable  ${Created_DashboardPage_Name}  ${Name}
    set suite variable  ${Created_DashboardPage_Description}  ${Description}
    log to console  Updated Dashboard page with title "${Name}" and description "${Description}"


Edit
    click element  xpath=//h3[@class="m-portlet__head-text" and contains(text(),'${Created_ListWidget_Name}')]/ancestor::div[@class="m-portlet__head"]//button
    wait until element is visible  ${DASHBOARD_ADD_WIDGET_SLIDEOUT}  5  Add widget slideout is not shown

Add A Global Incident Filter In Dashboard Page
    ${Current_Time}    Get Current Date   increment=00:00:00  result_format=%m-%d_%H-%M-%S
    ${Name}  set variable    Automated_Filter${Current_Time}
    ${status}  run keyword and return status  element should be visible  ${ADD_FILTER_BUTTON}
    run keyword if    '${status}'=='False'       Reload Page And Allow Location Access
    wait until element is visible  ${ADD_FILTER_BUTTON}  20  Query Builder option not shown after waiting for 20 secs
    click element     ${ADD_FILTER_BUTTON}
    wait until element is visible  ${FILTER_NAME_TEXTBOX}  15  Failed to load query builder form in 15 secs
    element should contain   ${QUERY_BUILDER_SLIDEOUT_HEADER}    Query Builder
    wait until element is visible  ${FILTER_NAME_TEXTBOX}  15
    Input Text    ${FILTER_NAME_TEXTBOX}    ${Name}
    wait until element is visible   ${GROUP_PLEASE_SELECT_DROPDOWN}
    click element     ${GROUP_PLEASE_SELECT_DROPDOWN}
    click element     ${OR_OPTION}
    click element     ${GROUP_BUTTON}
    click element     ${FILTER_BUTTON}
    scroll element into view  ${FIELD_PLEASE_SELECT_DROPDOWN}
    click element     ${FIELD_PLEASE_SELECT_DROPDOWN}
    click element     ${FILTER_SEARCH_TEXTBOX}
    ${value}  get text   ${FILTER_QUESTION_OPTIONS}
    input text  ${FILTER_SEARCH_TEXTBOX}   ${value}
    wait until element is visible     ${FILTER_QUESTION_OPTIONS}  5
    click element     ${FILTER_QUESTION_OPTIONS}
    scroll element into view  ${VALUE_PLEASE_SELECT_DROPDOWN}
    click element     ${VALUE_PLEASE_SELECT_DROPDOWN}
    click element     ${FILTER_SEARCH_TEXTBOX}
    ${value}  get text   ${FILTER_QUESTION_OPTIONS}
    input text  ${FILTER_SEARCH_TEXTBOX}   ${value}
    wait until element is visible     ${FILTER_QUESTION_OPTIONS}  5
    click element     ${FILTER_QUESTION_OPTIONS}
    Wait Until Element Is Visible    ${QUERY_BUILDER_CLOSE_BUTTON}
    Wait Until Element Is Visible    ${QUERY_BUILDER_RUN_BUTTON}
    Wait Until Element Is Visible    ${QUERY_BUILDER_GLOBAL_FILTER_TOGGLE}
    capture page screenshot
    sleep  3
    click element  ${QUERY_BUILDER_SAVE_AND_RUN_BUTTON}
    sleep  3
    set suite variable  ${Created_Global_Incident_Filter_Name}  ${Name}
    set suite variable  ${Selected_Global_Incident_Filter_Value}  ${value}
    wait until page does not contain element  ${AG_LOADING}   30
    wait until element is visible  ${QUERY_BUILDER_CHIP}  15
    element should contain  ${QUERY_BUILDER_CHIP}  ${value}


Verify Added Filter In Query Builder
    [Arguments]   ${Name}  ${value}
    ${status}  run keyword and return status  element should be visible  ${ADD_FILTER_BUTTON}
    run keyword if    '${status}'=='False'       Reload Page And Allow Location Access
    wait until element is visible  ${ADD_FILTER_BUTTON}  20  Query Builder option not shown after waiting for 20 secs
    click element     ${ADD_FILTER_BUTTON}
    wait until element is visible  ${FILTER_NAME_TEXTBOX}  15  Failed to load query builder form in 15 secs
    element should contain   ${QUERY_BUILDER_SLIDEOUT_HEADER}    Query Builder
    wait until element is visible  ${FILTER_NAME_TEXTBOX}  5
    click element  ${QUERY_BUILDER_SAVED_FILTER_DROPDOWN}
    input text  ${FILTER_SEARCH_TEXTBOX}   ${Name}
    sleep  3
    capture page screenshot
    wait until element is visible     ${FILTER_QUESTION_OPTIONS}  5
    element should contain     ${FILTER_QUESTION_OPTIONS}  ${Name}
    click element  ${FILTER_QUESTION_OPTIONS}
    scroll element into view  ${QUERY_BUILDER_VALUE_DROPDOWN}
    get value  ${QUERY_BUILDER_VALUE_DROPDOWN}
    click element  ${QUERY_BUILDER_VALUE_DROPDOWN}
    sleep  2
    wait until page contains element    ${QUERY_BUILDER_VALUE_SELECTED_OPTION}   10
    element should contain     ${QUERY_BUILDER_VALUE_SELECTED_OPTION}    ${value}
    capture page screenshot
    press keys    None     ESC
    click element  ${DASHBOARD_CLOSE_BUTTON}

Select Events Page
    wait until element is visible  ${DASHBOARD_EVENTS_PAGE}  5  All Records page is not shown
    click element   ${DASHBOARD_EVENTS_PAGE}

Add A Query Builder To Filter Event Reference
    [Arguments]  ${reference}
    ${Current_Time}    Get Current Date   increment=00:00:00  result_format=%m-%d_%H-%M-%S
    ${Name}  set variable    Run_Filter${Current_Time}
    ${status}  run keyword and return status  element should be visible  ${ADD_FILTER_BUTTON}
    run keyword if    '${status}'=='False'       Reload Page And Allow Location Access
    wait until element is visible  ${ADD_FILTER_BUTTON}  20  Query Builder option not shown after waiting for 20 secs
    click element     ${ADD_FILTER_BUTTON}
    wait until element is visible  ${FILTER_NAME_TEXTBOX}  15  Failed to load query builder form in 15 secs
    element should contain   ${QUERY_BUILDER_SLIDEOUT_HEADER}    Query Builder
    wait until element is visible  ${FILTER_NAME_TEXTBOX}  5
    Input Text    ${FILTER_NAME_TEXTBOX}    ${Name}
    wait until element is visible   ${GROUP_PLEASE_SELECT_DROPDOWN}
    click element     ${GROUP_PLEASE_SELECT_DROPDOWN}
    click element     ${OR_OPTION}
    click element     ${GROUP_BUTTON}
    click element     ${FILTER_BUTTON}
    scroll element into view  ${FIELD_PLEASE_SELECT_DROPDOWN}
    click element     ${FIELD_PLEASE_SELECT_DROPDOWN}
    click element     ${FILTER_SEARCH_TEXTBOX}
    input text  ${FILTER_SEARCH_TEXTBOX}   Incident Reference
    sleep  2
    wait until element is visible     ${FILTER_QUESTION_OPTIONS}  5
    click element     ${FILTER_QUESTION_OPTIONS}
    scroll element into view  ${VALUE_PLEASE_ANSWER_DROPDOWN}
    click element     ${VALUE_PLEASE_ANSWER_DROPDOWN}
    input text  ${VALUE_PLEASE_ANSWER_DROPDOWN}   ${reference}
    capture page screenshot
    Wait Until Element Is Visible    ${QUERY_BUILDER_CLOSE_BUTTON}
    Wait Until Element Is Visible    ${QUERY_BUILDER_RUN_BUTTON}
    Wait Until Element Is Visible    ${QUERY_BUILDER_GLOBAL_FILTER_TOGGLE}
    capture page screenshot
    click element  ${QUERY_BUILDER_RUN_BUTTON}
    wait until page does not contain element  ${AG_LOADING}   30
    wait until element is visible  ${QUERY_BUILDER_CHIP}  15
    element should contain  ${QUERY_BUILDER_CHIP}  ${reference}
    capture page screenshot

Delete All Automation Dashboard Page
    FOR    ${index}    IN RANGE    20
        sleep  2
        ${status}  run keyword and return status  wait until element is visible  ${DASHBOARD_ALL_AUTOMATED_PAGES_MENU}  1
        run keyword if    '${status}'=='False'      log to console  No automation dashboards found
        run keyword if    '${status}'=='False'       exit for loop
        scroll element into view  ${DASHBOARD_ALL_AUTOMATED_PAGES_MENU}
        run keyword and ignore error      click element  ${DASHBOARD_CLOSE_BUTTON}
        wait until element is visible  ${DASHBOARD_ALL_AUTOMATED_PAGES_MENU}  5  Dashboard doesnot conatian page with name 'Automation_'
        click element  ${DASHBOARD_ALL_AUTOMATED_PAGES_MENU}
        wait until element is visible  ${DASHBOARD_DELETE_PAGE_OPTION}  5  Delete option is not shown
        sleep  0.5
        click element   ${DASHBOARD_DELETE_PAGE_OPTION}
        run keyword and continue on failure  wait until element contains   ${DASHBOARD_DELETE_CONFIRMATION}   Automation_   5
        run keyword and continue on failure  Wait Until Element Is Visible  ${DASHBOARD_DELETE_CANCEL}  2  Cancel button is not shown
        click element  ${DASHBOARD_DELETE_CONFIRM}
        wait until page contains  Deleted  10  'Deleted' toast message is not shown
        navigate to dashboard page
    END

