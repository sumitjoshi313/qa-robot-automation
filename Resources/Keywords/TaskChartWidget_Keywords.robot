*** Settings ***
Library    Selenium2Library
Library    String
Library    BuiltIn
Resource   Resources/Task_Chart_Widget_variables.robot

*** Keywords ***

Creating New Dashboard Page
    Wait Until Element Is Visible    ${Add_new_Page}    30    Page not loaded
    Click Element    ${Add_new_Page}
    Wait Until Element Is Visible    ${New_page_Name}    30    Cannot give name for page
    ${Current_Time}    Get Time    result_format=%m-%d_%H-%M-%S
    ${page_name}    Set Variable    ${Current_Time}
    Input Text    ${New_page_Name}    page_${page_name}
    Log To Console    Created page name is page_${page_name}

    Wait Until Element Is Visible    ${New_page_description}    5    Not able to enter description
    ${page_description}    Set Variable    ${Current_Time}
    Input Text    ${New_page_description}    Testing Charts using data source as task ${page_description}
    Wait Until Element Is Visible    ${click_Icon_button}    5    Icon button is not available
    Click Element    ${click_Icon_button}
    Wait Until Element Is Visible    ${Select_icon}    5    Icons list not displayed
    Click Element    ${Select_icon}
    Wait Until Element Is Visible    ${Close_Icons_dropdown}    20    Unable to close icons list dropdown
    Click Element    ${Close_Icons_dropdown}
    Sleep    5
    Log    Page saved

Dashboard Search
    Wait Until Element Is Visible    ${Dashboard_page_search}
    Input Text    ${Dashboard_page_search}    page_
    Sleep    2
    Click Element    id:left-panel-dynamic-page-title1
    Sleep    3

Editing Dashboard Page
    Dashboard Search
    Sleep    2
    Wait Until Element Is Visible    ${page_menu}    30    Can't access page menu
    Click Element    ${page_menu}
    Wait Until Element Is Visible    ${Editing_Page}    10    Editing option not available
    Click Element    ${Editing_Page}

Adding First Widget
    Wait Until Element Is Visible    ${add_first_widget}    20    Not able to add widget
    Click Element    ${add_first_widget}

Adding Chart Widget
    Wait Until Element Is Visible    ${chart_widget}    30    Cannot find chart widget
    sleep  1
    scroll element into view  ${chart_widget}
    Click Element    ${chart_widget}
    Sleep    5
    Click Element    ${type_Of_chart}

Adding Bar Type Chart Widget
    Sleep    1
    Click Element    ${bar_chart}
    Sleep    1

Enter Chart Widget Name
    ${Current_Time}    Get Current Date    increment=00:00:00    result_format=%m-%d_%H-%M-%S
    ${Widget_name}    Set Variable    chart widget_${Current_Time}
    Input Text    ${widget_title}    ${Widget_name}
    Log To Console    Widget title is chart widget ${Widget_name}
    Wait Until Element Is Visible    ${Data_source}    30    Data source not displayed
    Click Element    ${Data_source}
    ${Task_datasource}    Get Text    ${Data_source_Task}
    Log To Console    ${Task_datasource} is present in data source
    [Return]    ${Widget_name}

Assigning Task as Data Source to Widget
    Wait Until Element Is Visible    ${Data_source_Task}    10    Task is not displaying in data source
    Click Element    ${Data_source_Task}

Configuring Task Chart Widget
    Wait Until Element Is Visible    ${Widget_saved_filter}    10    Widget filter is not opened
    Click Element    ${Widget_saved_filter}
    Sleep    2
    Input Text    ${saved_filter_search}    Task
    Wait Until Element Is Visible    ${task_filter_assign}    10    Searched saved filter not found
    Click Element    ${task_filter_assign}
    Sleep    2
    Click Element    ${x_axis_button}
    Sleep    1
    Click Element    ${X_axis_option}
    Sleep    2
    Click Element    ${Widget_size}
    Sleep    1
    Click Element    ${widget_size_large}
    Sleep    2

Navigating to Configuration Page of Widget
    Click Element    ${first_next_button}
    Sleep    2

Navigating to Final Page
    Click Element    ${second_next_button}
    Sleep    5

Saving Widget
    Wait Until Element Is Enabled    ${submit_button}    90    Not able to click on submit button
    Click Element    ${submit_button}
    Sleep    5

Verifying Added Task Chart Widget
    [Arguments]    ${Added_widget_name}
    Wait Until Element Is Visible    ${newly_added_widget_name}    15
    ${title_widget}    Get Text    ${newly_added_widget_name}
    Log To Console    Added widget name is ${title_widget}
    Should Be Equal As Strings    ${Added_widget_name}    ${title_widget}

Saving Page
    Wait Until Element Is Visible    ${Page_save_button}    30    Page not able to save
    Click Element    ${Page_save_button}
    Sleep    5

Accessing Events
    Click Element    id:navbar-li-Tasks
    Wait Until Element Is Enabled    ${Main_Event_module}    90    Event module not clickable
    Log To Console    Now clicking Events button
    Click Element    ${Main_Event_module}
    Sleep    5

Security & Crime Event Category
    Wait Until Element Is Visible    ${Security & crime records}    30    Security & Crime module is displayed
    Click Element    ${Security & crime records}
    Sleep    10

Event View Page
    Execute Javascript    window.scrollTo(0,200)
    Click Element    ${Event reference}
    Sleep    10

Link Source in Event View Page
    Wait Until Element Is Visible    ${Link_resource_button}    30    Link source page not clicked
    Click Element    ${Link_resource_button}
    Sleep    5

Verifying Ability to Add People Form
    Click Element    ${add_people_button}
    Sleep    10
    Wait Until Element Is Visible    ${Add_people_verification}

Adding Suspect People to Event
    Get Selenium Implicit Wait    30
    Click Element    ${incremental_button}
    Click Element    ${Involvement_drop_down}
    Click Element    ${Suspect_people}
    Click Element    ${Add_people_details}
    Input Text    ${first_next_button}    Suspect
    Input Text    ${people_middle_name}    Suspect2
    Input Text    ${people_last_name}    Suspect3
    Click Element    ${person_date_of_birth}
    Click Element    ${birth_year}
    Sleep    2
    Click Element    ${Gender}
    Click Element    ${Male}
    Click Element    ${suspect information}
    Click Element    ${suspect info option}
    Click Element    ${Page_save_button}
    Sleep    5

Adding Victim People to Event
    Get Selenium Implicit Wait    30
    Click Element    ${incremental_button}
    Click Element    ${Involvement_drop_down}
    Click Element    ${Victim_people}
    Click Element    ${Add_people_details}
    Input Text    ${first_next_button}    Vic1
    Input Text    ${people_middle_name}    Vic2
    Input Text    ${people_last_name}    Vic3
    Click Element    ${person_date_of_birth}
    Click Element    ${birth_year}
    Sleep    2
    Click Element    ${Gender}
    Click Element    ${Male}
    Click Element    ${Page_save_button}
    Sleep    5

Adding Witness People to Event
    Get Selenium Implicit Wait    30
    Click Element    ${incremental_button}
    Click Element    ${Involvement_drop_down}
    Click Element    ${witness_people}
    Click Element    ${Add_people_details}
    Input Text    ${first_next_button}    Witness1
    Input Text    ${people_middle_name}    Witness2
    Input Text    ${people_last_name}    Witness3
    Click Element    ${person_date_of_birth}
    Click Element    ${birth_year}
    Sleep    2
    Click Element    ${Gender}
    Sleep    2
    Click Element    ${Male}
    Click Element    ${Page_save_button}
    Sleep    5
