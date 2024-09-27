*** Settings ***
Library  Selenium2Library
Library           String
Library           Collections
Library           DateTime
Resource         ../Variables.robot

*** Keywords ***
Get All Pages Name In Order
    [Documentation]    This keyword returns the text of all the tabs in a list.
    ${Page_Names}    Create List
    # Loop to get all tab texts (replace with actual locators for your tabs)
    @{All_Pages}    Get Webelements    ${PAGES_NAME}
     FOR  ${Pages}  IN  @{All_Pages}   # Assuming there are 4 tabs, adjust as needed
        ${Page_Name}    Get Text    ${Pages}   # Adjust the locator as per your tabs
        Append To List    ${Page_Names}    ${Page_Name}
    END
    log to console   ${Page_Names}
    [Return]    ${Page_Names}

Drag And Drop Tab
    [Arguments]     ${src}  ${tgt}
    Wait Until Keyword Succeeds      10s    1s     Mouse Down   ${src}
    Wait Until Keyword Succeeds      10s    1s     Mouse Over    ${src}
    Capture Page Screenshot
    Wait Until Keyword Succeeds      10s    1s     Mouse Over   ${tgt}
    Wait Until Keyword Succeeds      10s    1s     Mouse Up     ${tgt}
    sleep  1
    Capture Page Screenshot

Edit People Dashboard Page
    scroll element into view  ${PEOPLE_DASHBOARD_PAGE_EDIT}
    wait until element is visible  ${PEOPLE_DASHBOARD_PAGE_EDIT}    5  Dashboard doesnot contain page with name People
    click element  ${PEOPLE_DASHBOARD_PAGE_EDIT}
    wait until element is visible  ${DASHBOARD_EDIT_PAGE_OPTION}  5  Edit option is not shown
    click element   ${DASHBOARD_EDIT_PAGE_OPTION}
    wait until page contains element  ${DASHBOARD_SLIDEOUT_TITLE}  10  Dashboard edit page Slideout not shown
    element should contain  ${DASHBOARD_SLIDEOUT_TITLE}  People

Edit All Records Event Page
    scroll element into view  ${ALL_RECORDS_EVENT_PAGE_EDIT}
    wait until element is visible  ${ALL_RECORDS_EVENT_PAGE_EDIT}    5  Events doesnot contain page with name All Records
    click element  ${ALL_RECORDS_EVENT_PAGE_EDIT}
    wait until element is visible  ${DASHBOARD_EDIT_PAGE_OPTION}  5  Edit option is not shown
    click element   ${DASHBOARD_EDIT_PAGE_OPTION}
    wait until page contains element  ${DASHBOARD_SLIDEOUT_TITLE}  10  Event edit page Slideout not shown
    element should contain  ${DASHBOARD_SLIDEOUT_TITLE}  All Records

Edit Tasks Page Under Task Module
    scroll element into view  ${TASKS_PAGE_EDIT}
    wait until element is visible  ${TASKS_PAGE_EDIT}    5  Tasks doesnot contain page with name Tasks
    click element  ${TASKS_PAGE_EDIT}
    sleep  2
    wait until element is visible  ${DASHBOARD_EDIT_PAGE_OPTION}  5  Edit option is not shown
    click element   ${DASHBOARD_EDIT_PAGE_OPTION}
    wait until page contains element  ${DASHBOARD_SLIDEOUT_TITLE}  10  Dashboard edit page Slideout not shown
    element should contain  ${DASHBOARD_SLIDEOUT_TITLE}  Tasks

Select Tabs Reorder Button
    sleep  5
    wait until element is visible  ${REORDER_TABS_BUTTON}  10
    click element  ${REORDER_TABS_BUTTON}
    wait until element is visible  ${REORDER_TABS_POPUP_HEADER}  10
    sleep  2

Get All Tabs Name In Order
    [Documentation]    This keyword returns the text of all the tabs in a list.
    ${Tab_Names}    Create List
    # Loop to get all tab texts (replace with actual locators for your tabs)
    @{All_Tabs}    Get Webelements    ${TABS_NAME}
     FOR  ${Tabs}  IN  @{All_Tabs}   # Assuming there are 4 tabs, adjust as needed
        ${Tab_Name}    Get Text    ${Tabs}   # Adjust the locator as per your tabs
        Append To List    ${Tab_Names}    ${Tab_Name}
    END
    log to console   ${Tab_Names}
    [Return]    ${Tab_Names}
