*** Settings ***
Resource    ../Resources/Keywords/PageAndTabReorderingKeywords.robot
Resource    ../Resources/Variables.robot
Resource    ../Resources/Keywords/General.robot
Resource    ../Resources/Keywords/NewEventKeywords.robot
Resource    ../Resources/Keywords/SearchKeywords.robot
Resource    ../Resources/Keywords/DashboardKeywords.robot
Resource    ../Resources/Keywords/WidgetExportKeywords.robot

Suite Setup      Open Browser And Login To Analyst App
Test Setup       Go To Home Page
Test Teardown    Stop Test Case Recording
Suite Teardown   Close Browser

*** Test Cases ***
Verify Reordering of Pages in Dashboard Module
    [Documentation]    This test retrieves the text of all tabs, performs drag-and-drop, refreshes the page, and compares the new order of the tabs.
    [Tags]  Reordering
    Navigate To DashBoard Page
    ${tabs_before_drag}    Get All Pages Name In Order
    Drag And Drop Tab     xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_before_drag}[0]']   xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_before_drag}[1]']
        Sleep       5
    ${tabs_after_drag}    Get All Pages Name In Order
    should not be equal  ${tabs_before_drag}    ${tabs_after_drag}   Failed to change the page order by drag and drop
    Reload Page And Allow Location Access
    ${tabs_after_refresh}    Get All Pages Name In Order
    Should Be Equal    ${tabs_after_refresh}    ${tabs_after_drag}
    Drag And Drop Tab     xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_after_refresh}[0]']   xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_after_refresh}[1]']
    Sleep       5

Verify Reordering of Pages in Events Module
    [Documentation]    This test retrieves the text of all tabs, performs drag-and-drop, refreshes the page, and compares the new order of the tabs.
    [Tags]  Reordering
    Navigate To Event Page
    ${tabs_before_drag}    Get All Pages Name In Order
    Drag And Drop Tab     xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_before_drag}[0]']   xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_before_drag}[1]']
    Sleep       5
    ${tabs_after_drag}    Get All Pages Name In Order
    should not be equal  ${tabs_before_drag}    ${tabs_after_drag}   Failed to change the page order by drag and drop
    Reload Page And Allow Location Access
    ${tabs_after_refresh}    Get All Pages Name In Order
    Should Be Equal    ${tabs_after_refresh}    ${tabs_after_drag}
    Drag And Drop Tab     xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_after_refresh}[0]']   xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_after_refresh}[1]']
    Sleep       5

Verify Reordering of Pages in Tasks Module
    [Documentation]    This test retrieves the text of all tabs, performs drag-and-drop, refreshes the page, and compares the new order of the tabs.
    [Tags]  Reordering
    Navigate To Tasks Module
    ${tabs_before_drag}    Get All Pages Name In Order
    Drag And Drop Tab     xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_before_drag}[0]']   xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_before_drag}[1]']
    Sleep       5
    ${tabs_after_drag}    Get All Pages Name In Order
    should not be equal  ${tabs_before_drag}    ${tabs_after_drag}   Failed to change the page order by drag and drop
    Reload Page And Allow Location Access
    ${tabs_after_refresh}    Get All Pages Name In Order
    Should Be Equal    ${tabs_after_refresh}    ${tabs_after_drag}
    Drag And Drop Tab     xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_after_refresh}[0]']   xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_after_refresh}[1]']
    Sleep       5

Verify Reordering of Pages in Notifications Module
    [Documentation]    This test retrieves the text of all tabs, performs drag-and-drop, refreshes the page, and compares the new order of the tabs.
    [Tags]  Reordering
    Navigate To Notifications module
    ${tabs_before_drag}    Get All Pages Name In Order
    Drag And Drop Tab     xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_before_drag}[0]']   xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_before_drag}[1]']
    Sleep       5
    ${tabs_after_drag}    Get All Pages Name In Order
    should not be equal  ${tabs_before_drag}    ${tabs_after_drag}   Failed to change the page order by drag and drop
    Reload Page And Allow Location Access
    ${tabs_after_refresh}    Get All Pages Name In Order
    Should Be Equal    ${tabs_after_refresh}    ${tabs_after_drag}
    Drag And Drop Tab     xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_after_refresh}[0]']   xpath=//i/following-sibling::div[contains(@id,'dynamic-page-title') and text()='${tabs_after_refresh}[1]']
    Sleep       5

Verify Reordering of Tabs in Dashboard Module
    [Documentation]    This test retrieves the text of all tabs, performs drag-and-drop, refreshes the page, and compares the new order of the tabs.
    [Tags]  Reordering
    Navigate To DashBoard Page
    Edit People Dashboard Page
    Select Tabs Reorder Button
    ${tabs_before_drag}   Get All Tabs Name In Order
    Drag And Drop Tab     xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_before_drag}[0]')]   xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_before_drag}[1]')]
    ${tabs_after_drag}    Get All Tabs Name In Order
    sleep  1
    click element  id:btn-dynamic-page-tab-reorder-save
    sleep  1
    click element  ${DASHBOARD_SAVE_BUTTON}
    Sleep  5
    run keyword and continue on failure  should not be equal  ${tabs_before_drag}    ${tabs_after_drag}   Failed to change the page order by drag and drop
    Reload Page And Allow Location Access
    Navigate To DashBoard Page
    Edit People Dashboard Page
    Select Tabs Reorder Button
    ${tabs_after_refresh}    Get All Tabs Name In Order
    run keyword and continue on failure  Should Be Equal    ${tabs_after_refresh}    ${tabs_after_drag}
    Drag And Drop Tab     xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_after_refresh}[0]')]   xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_after_refresh}[1]')]
    sleep  1
    click element  id:btn-dynamic-page-tab-reorder-save
    sleep  1
    click element  ${DASHBOARD_SAVE_BUTTON}
    Sleep  5

Verify Reordering of Tabs in Event Module
    [Documentation]    This test retrieves the text of all tabs, performs drag-and-drop, refreshes the page, and compares the new order of the tabs.
    [Tags]  Reordering
    Navigate To Event Page
    Edit All Records Event Page
    Select Tabs Reorder Button
    ${tabs_before_drag}    Get All Tabs Name In Order
    Drag And Drop Tab     xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_before_drag}[0]')]   xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_before_drag}[1]')]
    ${tabs_after_drag}     Get All Tabs Name In Order
    sleep  1
    click element  id:btn-dynamic-page-tab-reorder-save
    sleep  1
    click element  ${DASHBOARD_SAVE_BUTTON}
    Sleep  5
    run keyword and continue on failure  should not be equal  ${tabs_before_drag}    ${tabs_after_drag}   Failed to change the page order by drag and drop
    Reload Page And Allow Location Access
    Navigate To Event Page
    Edit All Records Event Page
    Select Tabs Reorder Button
    ${tabs_after_refresh}    Get All Tabs Name In Order
    run keyword and continue on failure  Should Be Equal    ${tabs_after_refresh}    ${tabs_after_drag}
    Drag And Drop Tab     xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_after_refresh}[0]')]   xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_after_refresh}[1]')]
    sleep  1
    click element  id:btn-dynamic-page-tab-reorder-save
    sleep  1
    click element  ${DASHBOARD_SAVE_BUTTON}
    Sleep  5


Verify Reordering of Tabs in Tasks Module
    [Documentation]    This test retrieves the text of all tabs, performs drag-and-drop, refreshes the page, and compares the new order of the tabs.
    [Tags]  Reordering1
    Navigate To Tasks Module
    Edit Tasks Page Under Task Module
    Select Tabs Reorder Button
    ${tabs_before_drag}    Get All Tabs Name In Order
    Drag And Drop Tab     xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_before_drag}[0]')]   xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_before_drag}[1]')]
    ${tabs_after_drag}     Get All Tabs Name In Order
    sleep  1
    click element  id:btn-dynamic-page-tab-reorder-save
    sleep  1
    click element  ${DASHBOARD_SAVE_BUTTON}
    Sleep  5
    run keyword and continue on failure  should not be equal  ${tabs_before_drag}    ${tabs_after_drag}   Failed to change the page order by drag and drop
    Reload Page And Allow Location Access
    Navigate To Tasks Module
    Edit Tasks Page Under Task Module
    Select Tabs Reorder Button
    ${tabs_after_refresh}    Get All Tabs Name In Order
    run keyword and continue on failure  Should Be Equal    ${tabs_after_refresh}    ${tabs_after_drag}
    Drag And Drop Tab     xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_after_refresh}[0]')]   xpath=//*[@id='order-page-tabs']/div/div[contains(text(),'${tabs_after_refresh}[1]')]
    sleep  1
    click element  id:btn-dynamic-page-tab-reorder-save
    sleep  1
    click element  ${DASHBOARD_SAVE_BUTTON}
    Sleep  5

