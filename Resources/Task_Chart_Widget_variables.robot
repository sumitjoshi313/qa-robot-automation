*** Settings ***
Library    Selenium2Library

*** Variables ***
# URLs
${UAT_login_URL}                      https://analystuat.staging.zinc.systems/#/auth/login
${UAT_dashboard_page_URL}             uat=https://analystuat.staging.zinc.systems/#/analyst/dashboard

# Login Page Credentials
${Login_page}                         xpath=//img[@class="login-product-img"]
${Username_textField}                 id=email
${Password_textField}                 name=password
${Login_button}                       xpath=//button[@class="mat-focus-indicator mat-raised-button mat-button-base mat-primary"]
${Location_allow}                     xpath=//button[text()="Allow"]

# Variables for Page Creation
${Dashboard_button}                   id=navbar-li-Dashboards
${Add_new_Page}                       id=btn-add-page
${New_page_Name}                      xpath=//input[@aria-label="Please enter a title name"]
${New_page_description}               xpath=//input[@aria-label="Please Enter Description"]
${Click_Icon_button}                  xpath=//span[text()="Please Select Icon"]
${Select_icon}                        id=icon-collection-item-1
${Close_Icons_dropdown}               xpath=//div[@class="add-icon-header"]
${Dashboard_page1}                    xpath=//div[@id="left-panel-dynamic-page-title1"]
${Dashboard_page_Title}                    id=dashboard-title
${Share_page}                         xpath=//i[@id="btn-dynamicPages-share"]
${Adding_people_to_share}             xpath=//button[text()="Add New"]
${Page_save_button}                   id=btn-slide-out-confirm

# Variables for Adding Widget
${Add_first_widget}                   xpath=//span[@class="add-widget-txt" and text()=" Add your first widget "]
${Chart_widget}                       id=widget-chart
${Type_of_chart}                      xpath=//input[@id="chartType_dummy"]
${Page_menu}                          xpath=//button[@id="dashboard-collection-item-menu"]
${Editing_Page}                       xpath=//span[text()="Edit Page"]
${Bar_chart}                          xpath=//div[text()="Bar Chart"]
${Widget_title}                       id=widgetTitle
${Title_name}                         testing_task_chart

${Data_source}                        id=DataSource_dummy
${Data_source_Task}                   xpath=//div[@role="option" and text()="Task"]
${Widget_saved_filter}                xpath=//*[@id="select-widget-filter"]/div/label/span/span[1]
${Saved_filter_search}                xpath=//input[@placeholder="Search"]
${Dashboard_page_search}              id=left-panel-search-box
${Task_filter_assign}                 xpath=//div[text()="Task Filter Visibility Test1 "] | //div[@class="zd-select-option" and contains(text(),"Task")]
${X_axis_button}                      id=chartXAxis_dummy
${X_axis_option}                      xpath=//div[@role="option" and text()="Assigned To"]
${Widget_size}                        xpath=//*[@id="widgetSize_dummy"]
${Widget_size_large}                  xpath=//div[@role="option" and text()="Large (50%)"]
${First_next_button}                  id=btnStepFirst
${Second_next_button}                 id=btnStepTwo
${Submit_button}                      xpath=//*[@id="btnSubmit"]

# Event Module Variables
${Main_Event_module}                  id="navbar-Events"
${Security_and_crime_records}         xpath=//div[text()="Security & Crime"]
${Link_resource_button}               id="action-link"
${Add_people_button}                  xpath=//span[text()="Add people to an event"]
${Incremental_button}                 id=increment-individuals-details
${Involvement_drop_down}              id=category-0input
${Suspect_people}                     xpath=//div[text()="Suspect "]
${Victim_people}                      xpath=//div[text()="Victim "]
${Witness_people}                     xpath=//div[text()="Witness "]
${Add_people_details}                 id=add-person-details-btn-0
${People_first_name}                  id=txt-people-detail-first-name
${People_middle_name}                 id=txt-people-detail-middle-name
${People_last_name}                   id=txt-people-detail-last-name
${Person_date_of_birth}               id=txt-people-detail-dob
${Birth_year}                         xpath=//div[@role="option" and text()="2024"]
${Suspect_information}                xpath=//div[text()="Asked to leave "]
${Gender}                             id=people-detail-person-genderinput
${Male}                               xpath=//div[text()="Male "]
${Suspect_info_option}                xpath=//div[text()="Released for safety "]
${Filter_event_category}              xpath=//div[@id="ag-95500-label"]
${Security_and_crime_filter_from_event_category}  xpath=//div[@id="ag-103786-label" and text()="Security & Crime"]
${Close_category_filter}              xpath=//*[@id="myGrid"]/div/div[6]/div/div[2]/span
${Event_reference}                    xpath=//div[@comp-id="103822"]
${Add_people_verification}            xpath=//span[text()="Add People"]
${newly_added_widget_name}            xpath= //h3[@class="m-portlet__head-text"]
