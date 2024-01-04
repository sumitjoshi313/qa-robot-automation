*** Settings ***
Library    Selenium2Library
Library    Collections
Library    DateTime
Resource   ../Variables.robot
Resource   General.robot

*** Keywords ***
Navigate To New Event Page
    wait until element is visible  ${ADD_EVENT_BUTTON}  5  Add button is not shown
    click element   ${ADD_EVENT_BUTTON}
    Validate New Event Page Is Shown

Validate New Event Page Is Shown
    wait until element is visible  ${NEW_EVENT_BREADCRUMBS}  10  Failed to open add new event page

Verify New Event Page Elements
    [Documentation]    Verifies elements on the new event page.
    Wait Until Element Is Visible    ${EVENT_HEADER}  30   Event header is not shown in Add new event Page
    @{New_Event_Locators} =     Create List    ${REPORT_STAGE_TITLE}    ${REPORT_STAGE_COUNT}   ${REPORT_STEP_TITLE}   ${REPORT_STEP_COUNT}  ${LOCATION_STEP_TITLE}
                         ...      ${LOCATION_STEP_COUNT}   ${CATEGORISATION_GROUP_TITLE}   ${CATEGORY_LABEL}    ${CATEGORY_DROPDOWN}
                         ...      ${SUBCATEGORY_LABEL}  ${SUBCATEGORY_DROPDOWN}  ${TYPE_LABEL}  ${DATETIME_GROUP_TITLE}  ${REPORTED_BY_TITLE}
                         ...      ${DATETIME_OF_EVENT_LABEL}  ${DATETIME_OF_EVENT_DROPDOWN}  ${LOGGED_BY_LABEL}  ${NEXT_BUTTON}  ${UPLOAD_ICON}
#                         ...      ${DASHBOARD_REFRESH_BUTTON}  ${DASHBOARD_SHARE_BUTTON}  ${DASHBOARD_3DOTS_BUTTON}   #651 site has refresh and share options
    General.Verify_Elements_In_Page  @{New_Event_Locators}

Verify Elements In Event Overview Page
    [Documentation]    Verifies elements on the new event page.
    sleep  40
    Wait Until Element Is Visible    ${EVENT_LOCATION_WIDGET}  30   Event header is not shown in Add new event Page
    sleep  10
    @{Event_Overview_Locators} =     Create List    ${HAMBURGER_BUTTON}    ${EVENT_NUMBER}    ${EVENT_FILTER_LIST}    ${EVENT_OVERVIEW_MODULE}
         ...      ${EVENT_LOCATIONS_MODULE}    ${EVENT_INVOLVED_ENTITIES_MODULE}    ${EVENT_FILES_MODULE}
         ...      ${EVENT_TASKS_MODULE}    ${EVENT_RESPONSES_MODULE}    ${EVENT_LINKED_REPORTS_MODULE}
         ...      ${EVENT_NOTIFICATIONS_MODULE}    ${EVENT_HOME_BREADCRUMB}    ${EVENT_EVENTS_BREADCRUMB}
         ...      ${EVENT_ID_BREADCRUMB}    ${EVENT_DATE_TIME_FIELD}    ${EVENT_LAST_UPDATED_FIELD}
         ...      ${EVENT_STATUS_FIELD}    ${EVENT_STATUS_VALUE}    ${EVENT_SEVERITY_FIELD}    ${EVENT_SEVERITY_VALUE}
         ...      ${EVENT_PRIORITY_FIELD}    ${EVENT_PRIORITY_VALUE}    ${EVENT_ASSIGNED_TO_FIELD}    ${EVENT_ASSIGNED_TO_VALUE}
         ...      ${EVENT_SUMMARY_TAB}    ${EVENT_REPORT_TAB}    ${EVENT_INVESTIGATE_TAB}    ${EVENT_ANALYSE_TAB}
         ...      ${EVENT_LINK_RESOURCES_BUTTON}    ${EVENT_REFRESH_BUTTON}    ${EVENT_EDIT_BUTTON}    ${EVENT_MEDIA_UPLOAD_BUTTON}
         ...      ${EVENT_3DOTS_BUTTON}    ${EVENT_LOCATION_WIDGET}    ${EVENT_SUMMARY_WIDGET}
         ...      ${EVENT_WRITTEN_SUMMARY_WIDGET}    ${EVENT_PINNED_LOCATION}    ${EVENT_SEARCH_LOCATION_BOX}  ${EVENT_SEARCH_LABEL}
         ...      ${SUMMARY_CATEGORY_LABEL}    ${SUMMARY_OUTCOME_LABEL}    ${SUMMARY_TYPE_LABEL}    ${SUMMARY_STATUS_LABEL}
         ...      ${SUMMARY_STATUS_VALUE}    ${SUMMARY_PRIORITY_LABEL}    ${SUMMARY_PRIORITY_VALUE}    ${SUMMARY_SEVERITY_LABEL}
         ...      ${SUMMARY_SEVERITY_VALUE}    ${SUMMARY_REPORT_DATE_TIME_LABEL}    ${SUMMARY_REPORT_DATE_TIME_VALUE}
         ...      ${SUMMARY_CREATED_DATE_TIME_LABEL}    ${SUMMARY_CREATED_DATE_TIME_VALUE}    ${SUMMARY_REPORTED_BY_LABEL}
         ...      ${SUMMARY_REPORTED_BY_VALUE}    ${SUMMARY_ASSIGNED_TO_LABEL}    ${SUMMARY_ASSIGNED_TO_VALUE}
         ...      ${SUMMARY_WRITTEN_SUMMARY_LABEL}    ${SUMMARY_WRITTEN_SUMMARY_VALUE}
    General.Verify_Elements_In_Page  @{Event_Overview_Locators}
    capture page screenshot

Select Event Category
    [Arguments]  ${category}=Alarm Activations
    Wait Until Element Is Visible    ${EVENT_HEADER}  30   Event header is not shown in Add new event Page
    Wait Until Element Is Visible    ${CATEGORY_DROPDOWN}  30   Category dropdown is not shown in Add new event Page
    click element  ${CATEGORY_DROPDOWN}
    sleep  0.5
    scroll element into view    xpath=//div[@role='option' and text()='${category}']
    wait until element is visible    xpath=//div[@role='option' and text()='${category}']        10       Risk Register Category option not shown
    click element    xpath=//div[@role='option' and text()='${category}']

Select Event Outcome
    [Arguments]  ${outcome}=Activated Alarms
    Wait Until Element Is Visible    ${SUBCATEGORY_DROPDOWN}  30   Category dropdown is not shown in Add new event Page
    click element  ${SUBCATEGORY_DROPDOWN}
    sleep  0.5
    scroll element into view  //div[@role='option' and contains(text(),'${outcome}')]
    wait until element is visible  //div[@role='option' and contains(text(),'${outcome}')]
    click element  //div[@role='option' and contains(text(),'${outcome}')]

Select Event Type
    [Arguments]  ${type}=Alarm Not Set
    wait until element is visible    //span[text()='${type}']  5
    scroll element into view   ${DATETIME_GROUP_TITLE}
    sleep  1
    click element  //span[text()='${type}']//parent::p/input

Verify Alarm Outcome Types
    Wait Until Element Is Visible    ${SUBCATEGORY_DROPDOWN}  30   Category dropdown is not shown in Add new event Page
    click element  ${SUBCATEGORY_DROPDOWN}
    wait until element is visible  //div[@role='option' and contains(text(),'Alarm')]
    ${elements}    Get WebElements     //div[@role='option' and contains(text(),'Alarm')]
    ${actual_options}=    Create List
    FOR    ${element}    IN    @{elements}
         ${option}=    Get Text    ${element}
         Append To List    ${actual_options}    ${option}
    END
    ${expected_options}=    Create List  Activated Alarms  Alarm Reports  Test Alarms
    list should contain sub list   ${actual_options}  ${expected_options}
    press keys    None     ESC
    press keys    None     ESC

Go To Who Is Reporter Question And Verify Options
    SCROLL ELEMENT INTO VIEW  ${WHO_IS_REPORTER_LABEL}
    wait until element is visible  ${WHO_IS_REPORTER_LABEL}  5  Save button not visible after selecting the event type
    wait until element is visible  ${IM_REPORTER_OPTION}  5  'I am the reporter' not visible after selecting the event type
    wait until element is visible  ${INTERNAL_OPTION}  5  'Internal' not visible after selecting the event type
    wait until element is visible  ${EXTERNAL_OPTION}  5  'External/Contractor' not visible after selecting the event type
    wait until element is visible  ${MEMBER_OPTION}  5  'Member of the Public' not visible after selecting the event type

Verify Save Button is shown
    wait until element is visible  ${SAVE_BUTTON}  5  Save button not visible after selecting the event type

Verify Reporter Step Is Completed
    scroll element into view  ${REPORTER_STEP_TICKMARK}
    wait until element is visible  ${REPORTER_STEP_TICKMARK}

Click On Next Button
    wait until element is visible  ${NEXT_BUTTON}
    click element  ${NEXT_BUTTON}

Verify Investigate Stage Title And Count Is Shown
    wait until element is visible  ${INVESTIGATE_STAGE_TITLE}
    wait until element is visible  ${INVESTIGATE_STAGE_COUNT}

Verify Detail Step Title Is Shown
    wait until element is visible  ${DETAILS_STEP_TITLE}

Go To Describe Specific Location And Answer
    scroll element into view  ${DESCRIBE_SPECIFIC_LOCATION_TEXTBOX}
    ${Current_Time} =    Get Current Date   increment=00:00:00  result_format=%m-%d_%H-%M-%S
    ${Specified_Location}  set variable    Automation specified location @ ${Current_Time}
    set suite variable  ${Specified_Location}  ${Specified_Location}
    wait until element is visible  ${DESCRIBE_SPECIFIC_LOCATION_LABEL}
    input text  ${DESCRIBE_SPECIFIC_LOCATION_TEXTBOX}  ${Specified_Location}

Verify Location Step Is Completed
    scroll element into view  ${LOCATION_STEP_TICKMARK}
    wait until element is visible  ${LOCATION_STEP_TICKMARK}

Verify Detail Step Is Completed
    scroll element into view  ${DETAILS_STEP_TICKMARK}
    wait until element is visible  ${DETAILS_STEP_TICKMARK}

Verify Specific Details Group Title
    wait until element is visible  ${SPECIFIC_DETAILS_GROUP_TITLE}

Verify Involved Entities Step Title Is Shown
    wait until element is visible  ${INVOLVED_ENTITIES_TITLE}

Go To Invoved Entities Step
    wait until element is visible  ${INVOLVED_ENTITIES_TITLE}
    click element  ${INVOLVED_ENTITIES_TITLE}

Verify Assessment Step Title Is Shown
    wait until element is visible  ${ASSESSMENT_TITLE}

Verify Associated With Group Title
    wait until element is visible  ${ASSOCIATED_WITH_GROUP_TITLE}

Go To Add People To Incident And Select No Option
    scroll element into view   ${ADD_PEOPLE_TO_INCIDENT_LABEL}
    wait until element is visible  ${ADD_PEOPLE_TO_INCIDENT_LABEL}
    scroll element into view  ${PEOPLE_NO_OPTION}
    click element  ${PEOPLE_NO_OPTION}

Go To Add Cost Question And Select Yes Option
    scroll element into view   ${ADD_COST_TO_INCIDENT_LABEL}
    wait until element is visible  ${ADD_COST_TO_INCIDENT_LABEL}
    scroll element into view  ${COST_YES_OPTION}
    click element  ${COST_YES_OPTION}

Go To Add Cost Question And Select No Option
    scroll element into view   ${ADD_COST_TO_INCIDENT_LABEL}
    wait until element is visible  ${ADD_COST_TO_INCIDENT_LABEL}
    scroll element into view  ${COST_NO_OPTION}
    click element  ${COST_NO_OPTION}

Verify Involved Entities Step Is Completed
    scroll element into view  ${INVOLVED_ENTITIES_STEP_TICKMARK}
    wait until element is visible  ${INVOLVED_ENTITIES_STEP_TICKMARK}

Click On Submit Button
    capture page screenshot
    wait until element is visible   ${SUBMIT_BUTTON}
    click element  ${SUBMIT_BUTTON}

Verify Confirmation Popup And Select Proceed Option
    wait until element is visible  ${EVENT_SUBMIT_CONFIRMATION_POPUP}
    wait until element is visible  ${CANCEL_BUTTON}
    click element  ${PROCEED_BUTTON}

Verify Event Created Successfully
    sleep  3
    run keyword and continue on failure  wait until page contains  has been submitted   20   Toast message not shown after submitting event creation
    capture page screenshot
    wait until element is visible      ${EVENT_ID}   30   Failed to see incident id, hence failed to create new event
    ${ID} =   get text   ${EVENT_ID}
    log to console  Created event id '${ID}'
    set suite variable  ${Created_Event_ID}  ${ID}
    Set Test Message   Created event id '${ID}'
    capture page screenshot

Select Locate Me Option In Map
    Wait Until Element Is Visible    ${LOCATION_TITLE}  30   Location header is not shown in Location Page
    Wait Until Element Is Visible    ${GOOGLE_LOGO}  30  Google logo is not shown in Location Page
    scroll element into view  ${GOOGLE_LOGO}
    scroll element into view  ${GOOGLE_LOGO}
    CLICK ELEMENT  ${LOCATE_ME_OPTION}
    capture page screenshot
    WAIT UNTIL ELEMENT IS VISIBLE  ${MY_LOCATION_CHIP}

Select Locate Me Option And Verify Map Elements
    Wait Until Element Is Visible    ${LOCATION_TITLE}  30   Location header is not shown in Location Page
    Wait Until Element Is Visible    ${GOOGLE_LOGO}  30  Google logo is not shown in Location Page
    scroll element into view  ${GOOGLE_LOGO}
    CLICK ELEMENT  ${LOCATE_ME_OPTION}
    @{New_Event_Locators} =     Create List    ${SELECT_EVENT_LOCATION_LABEL}    ${LOCATE_HEADER}   ${LOCATE_ICON}   ${ADD_HEADER}  ${ADD_LOCATION_ICON}
                         ...      ${ZOOM_HEADER}   ${ZOOM_IN_ICON}   ${ZOOM_OUT_ICON}    ${TOOLS_HEADER}  ${MAP_BUTTON}  ${SATELLITE_BUTTON}
                         ...      ${EXPORT_ICON}  ${FULL_SCREEN_ICON}  ${CHOOSE_LOCATION_OPTION}  ${LOCATE_ME_OPTION}  ${NEW_LOCATION_OPTION}
                         ...      ${PLEASE_SELECT_LOCATION_DROPDOWN}  ${MAPS_COLLAPSE_ICON}   ${MY_LOCATION_CHIP}  ${LOCATION_CLEAR_ICON}
#                         ...      ${DASHBOARD_REFRESH_BUTTON}  ${DASHBOARD_SHARE_BUTTON}  ${DASHBOARD_3DOTS_BUTTON}   #651 site has refresh and share options
    capture page screenshot
    WAIT UNTIL ELEMENT IS VISIBLE  ${MY_LOCATION_CHIP}
    General.Verify_Elements_In_Page  @{New_Event_Locators}

Verify Cost Slideout And Its Elements
    [Documentation]    Verifies elements on the cost slideout.
    Wait Until Element Is Visible    ${ADD_COST_SLIDEOUT_TITLE}  10   Add Cost slideout is not shown
    CLICK ELEMENT  ${PRODUCT_COUNT_INCREMENT}
    sleep  0.5
    @{Add_Cost_Locators} =     Create List    ${HOW_MANY_PRODUCTS_QUESTIONS}    ${PRODUCT_COUNT_DECREMENT}   ${PRODUCT_COUNT}
                         ...      ${PRODUCT_COUNT_INCREMENT}   ${TOTAL_AMOUNT}   ${TOTAL_RECOVERED}    ${TOTAL_DAMAGED}
                         ...      ${COST_CANCEL_BUTTON}   ${COST_CONFIRM_BUTTON}   ${COST_CATEGORY_DROPDOWN}   ${COST_BRAND_TEXT_BOX}
                         ...      ${COST_NAME_TEXT_BOX}   ${COST_CODE_TEXT_BOX}   ${COST_VALUE_TEXT_BOX}   ${COST_QUANTITY_TEXT_BOX}
                         ...      ${COST_RECOVERED_TEXT_BOX}   ${COST_DAMAGED_TEXT_BOX}   ${COST_REMOVE_BUTTON}   ${COST_COPY_BUTTON}
                         ...      ${COST_SUBTOTAL_LABEL}   ${COST_SUBTOTAL_VALUE}   ${COST_SUB_RECOVERED_VALUE}   ${COST_SUB_DAMAGED_VALUE}
    capture page screenshot
    General.Verify_Elements_In_Page  @{Add_Cost_Locators}

Click On Confirm Button In Add Cost Slideout
    capture page screenshot
    wait until element is visible   ${COST_CONFIRM_BUTTON}
    click element  ${COST_CONFIRM_BUTTON}

Click On Cancel Button In Add Cost Slideout
    capture page screenshot
    wait until element is visible   ${COST_CANCEL_BUTTON}
    click element  ${COST_CANCEL_BUTTON}

Verify Popup And Select Yes Leave Option
    wait until element is visible  ${SURE_TO_EXIT_POPUP}
    wait until element is visible  ${UNSAVED_CHANGES_MESSAGE}
    click element  ${YES_LEAVE_OPTION}
