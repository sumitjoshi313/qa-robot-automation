*** Variables ***

${URL}                                 https://analystuat.staging.zinc.systems/#/auth/login
${BROWSER}                             chrome
${EMAIL}                               aditya.sahay+694@zinc.systems
${PASSWORD}                            Atlassian@2412

${LOCATOR_EMAIL}                       id:email
${LOCATOR_PASSWORD}                    id:password
${LOCATOR_LOGIN_BUTTON}                id:loginButton
${LOCATOR_APP_LOGO}                    xpath://img[@id='app-logo']
${LOCATOR_ALLOW_LOCATION_BUTTON}       id:btn-allow-location
${LOCATOR_DASHBOARDS_HEADER}           xpath://h3[contains(text(), 'Dashboards')]

${LOCATOR_EVENTS_NAVBAR}               id:navbar-Events
${LOCATOR_ALL_RECORDS}                 xpath://div[text()='All Records' and contains(@id,"left-panel-dynamic-page-title")]
${LOCATOR_EXPORT_CSV_BUTTON}           id:btn-export-csv
${LOCATOR_EXPORT_NOTIFICATION}         Your data is on its way, You will be notified when it has been generated. Please do not close application
${LOCATOR_EXPORT_COMPLETE}             Your data has been generated.
${LOCATOR_VIEW_BUTTON}                 xpath://span[text()='View']
${LOCATOR_SAVED_REPORT}                xpath://h3[text()='Saved report']
${LOCATOR_TOTAL_ROW_COUNT}             xpath://div[@class='ag-status-name-value ag-status-panel ag-status-panel-total-row-count']//span[@ref="eValue"]

${LOCATOR_TASKS_NAVBAR}                id:navbar-Tasks
${LOCATOR_TASKS_PAGE_TITLE}            xpath://div[text()='Tasks' and contains(@id,'left-panel-dynamic-page-title')]
${LOCATOR_NOTIFICATIONS_PAGE_TITLE}    xpath://div[text()='Notifications' and contains(@id,'left-panel-dynamic-page-title')]

${LOCATOR_NOTIFICATIONS_NAVBAR}        id:navbar-Notifications

${LOCATOR_DASHBOARDS_NAVBAR}           id:navbar-Dashboards
#${LOCATOR_DASHBOARD_TITLE}            xpath://div[@id='left-panel-dynamic-page-title4']
${DASHBOARD_PEOPLE_PAGE}               xpath://div[contains(@id,'dashboard-collection-item')]//div[text()='People']
${PEOPLE_SUSPECT_TAB}                  xpath://mat-chip[contains(@id,'dashboard-tab-item')]//span[text()='Suspects']
${PEOPLE_VICTIM_TAB}                   xpath://mat-chip[contains(@id,'dashboard-tab-item')]//span[text()='Victim']
${PEOPLE_WITNESS_TAB}                  xpath://mat-chip[contains(@id,'dashboard-tab-item')]//span[text()='Witness']
${TESTING_SUSPECT_LIST_WIDGET}         xpath://h3[contains(text(),'Suspect')]
${TESTING_WITNESS_LIST_WIDGET}         xpath://h3[contains(text(),'Witness')]
${TESTING_VICTIM_LIST_WIDGET}          xpath://h3[contains(text(),'Victim')]
${LOCATOR_TOGGLE_LIST_WIDGET_GRID_BUTTON}  id:btn-toggle-list-widget-grid

${LOCATOR_EXPORT_CSV_WIDGET_BUTTON_VICTIM}  xpath://*[contains(text(),'testing victim')]/../../..//li//button[@id='btn-export-csv']
${LOCATOR_EXPORT_CSV_WIDGET_BUTTON_WITNESS}  xpath://*[contains(text(),'testing witness')]/../../..//li//button[@id='btn-export-csv']
${LOCATOR_EXPORT_CSV_WIDGET_BUTTON_SUSPECT}  xpath://*[contains(text(),'testing suspect')]/../../..//li//button[@id='btn-export-csv']
${SELECT_TIMEFRAME_FILTER_BUTTON}       xpath://div[@id='filter-title']
${LAST_MONTH_TIMEFRAME_FILTER}         xpath://button[contains(.,'Last month')]
${TIMEFRAME_FILTER_APPLY_BUTTON}       xpath://button[@id='div-dynamicPages-time-filter-apply-btn']
${SELECT_DATE_RANGE_FILTER}            xpath://input[@id='select-date-range']
${FILTERED_LIST_WIDGET_NAME}           xpath://h3[text()=' filtered list widget ']
${OPEN_IN_PROGRESS_WIDGET}             xpath://h3[text()=' Open / In progress ']
${COUNT_OF_ITEMS_IN_WIDGET}            xpath://span[@ref="lbRecordCount" and not(text()='more')]

${SAVED_REPORT_FIRST_TAB_NAME}         xpath://div[@id="div-data-report-0"]/div
${SAVED_REPORT_MODULE_BREADCRUMB}      xpath://div[@class="col-md-12 breadcrumbs"]/p[text()='Home']/following-sibling::p[text()='Data']
${SAVED_REPORT_DATE_SOURCE_SELECTED}   xpath://span[contains(@class,"mat-select-value-text")]/span
${SAVED_REPORT_WIDGET_NAME}            xpath://div[@class="report-content"]/div/div/span
${SAVED_REPORT_WIDGET_DATE_TIME}       xpath://div[@class="report-content"]/div/div/div
