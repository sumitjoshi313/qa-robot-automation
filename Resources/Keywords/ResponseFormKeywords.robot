*** Settings ***
Library    Selenium2Library
Library    Collections
Library    DateTime
Library    OperatingSystem
Library    String

Resource   ../Variables.robot
Resource   General.robot

*** Keywords ***
Go To Response Form Question And Select Option To Trigger Response Form
    scroll element into view   ${RESPONSE_FORM_QUESTION_LABEL}
    wait until element is visible  ${RESPONSE_FORM_QUESTION_LABEL}
    scroll element into view  ${VEHICLE_RESPONSE_FORM_OPTION}
    click element  ${VEHICLE_RESPONSE_FORM_OPTION}
    Wait Until Element Is Visible    ${ADD_NEW_SLIDEOUT}    10    Add new slideout is not shown

Add_Vehicle_Response_Form_Details_And_Return_Data
    [Arguments]  ${SELECT_VEHICLE_TYPE}=Other
    ${Current_Time}=    Get Current Date    increment=00:00:00    result_format=%m-%d_%H-%M-%S
    ${No_Value}=    Generate Random String    4    [NUMBERS]
    ${Vehicle_Reg_No_Value}=    Set Variable   Auto${No_Value}
    ${Vehicle_Make_Value}=    Set Variable    Automation Volkswagen ${Current_Time}
    ${Vehicle_Model_Value}=    Set Variable    Automation Golf ${Current_Time}
    ${Vehicle_Colour_Value}=    Set Variable    Automation Red ${Current_Time}
    ${Vehicle_Owner_Value}=    Set Variable    Automation Owner ${Current_Time}
    ${Vehicle_Description_Value}=    Set Variable    Automation Description ${Current_Time}
    wait until page contains element   ${VEHICLE_FORM_TITLE}    10    Vehicle form title is not shown
    scroll element into view   ${VEHICLE_FORM_TITLE}
    Wait Until Element Is Visible    ${VEHICLE_REG_NO_HINT_TEXT}    10    Vehicle Reg. No. hint text not shown
    Wait Until Element Is Visible    ${VEHICLE_REG_NO_PLACEHOLDER}    10    Vehicle Reg. No. placeholder not shown
    Input Text    ${VEHICLE_REG_NO_PLACEHOLDER}    ${Vehicle_Reg_No_Value}
    Input Text    ${VEHICLE_MAKE}    ${Vehicle_Make_Value}
    Scroll Element Into View    ${VEHICLE_COLOUR}
    Sleep    1
    Input Text    ${VEHICLE_MODEL}    ${Vehicle_Model_Value}
    Input Text    ${VEHICLE_COLOUR}    ${Vehicle_Colour_Value}
    Scroll Element Into View    ${VEHICLE_DESCRIPTION}
    Sleep    1
    Click Element    //span[text()=' Vehicle Type']/parent::mat-label/following-sibling::mat-radio-group/mat-radio-button[contains(@id,'mat-radio')]/label/span[contains(text(),'${SELECT_VEHICLE_TYPE}')]
#    Click Element    ${VEHICLE_TYPE}
    sleep  1
#    ${VEHICLE_TYPE_SELECTED}   get text  ${SELECTED_VEHICLE_TYPE}
    Input Text    ${VEHICLE_OWNER}    ${Vehicle_Owner_Value}
    Input Text    ${VEHICLE_DESCRIPTION}    ${Vehicle_Description_Value}
    Sleep    2
    ${fileuploaded}=    Run Keyword And Return Status    Browse File And Upload
    Wait Until Page Contains Element    ${VEHICLE_CLOSE_BUTTON}    10    Close button not in Response form
    Click Element    ${VEHICLE_SUBMIT_BUTTON}
#    ${vehicle_details}=    Create List    ${Vehicle_Reg_No_Value}    ${Vehicle_Make_Value}    ${Vehicle_Model_Value}    ${Vehicle_Colour_Value}    ${Vehicle_Owner_Value}    ${Vehicle_Description_Value}  ${Vehicle_Type_Selected}
    ${vehicle_details}=    Create List    ${Vehicle_Reg_No_Value}    ${Vehicle_Make_Value}    ${Vehicle_Model_Value}    ${Vehicle_Colour_Value}    ${Vehicle_Owner_Value}    ${Vehicle_Description_Value}
    [Return]    ${vehicle_details}

Verify Response Form Added Toast Message
    Wait Until Page Contains    ${RESPONSE_FORM_ADDED_TOAST_MESSAGE}    15    Failed to show "Response Form Vehicle Form added successfully"
    Capture Page Screenshot

Verify Response Form Edited Toast Message
    Wait Until Page Contains    ${RESPONSE_FORM_UPDATED_TOAST_MESSAGE}    15    Failed to show "Response Form updated successfully"
    Capture Page Screenshot

Go To Responses Page Under DOB
    wait until element is visible  ${RESPONSE_FORMS_PAGE}  10  Responses page is not shown
    click element  ${RESPONSE_FORMS_PAGE}

Select First Response Form In The Widget List
    wait until element is visible  ${LIST_WIDGET_COLUMNS_OPTION}   30  Columns option in list widget is not shown
    click element  ${RESPONSE_FORMS_FIRST_REFERENCEID}
    sleep  2

Select Second Response Form In The Widget List
    wait until element is visible  ${LIST_WIDGET_COLUMNS_OPTION}   30  Columns option in list widget is not shown
    click element  ${RESPONSE_FORMS_SECOND_REFERENCEID}
    sleep  2

Select Third Response Form In The Widget List
    wait until element is visible  ${LIST_WIDGET_COLUMNS_OPTION}   30  Columns option in list widget is not shown
    click element  ${RESPONSE_FORMS_THIRD_REFERENCEID}
    sleep  2

Verify Vehicle Response Form Data Under Preview Page
    [Arguments]    ${vehicle_details}
    ${Vehicle_Reg_No_Value}=       Set Variable  ${vehicle_details[0]}
    ${Vehicle_Make_Value}=         Set Variable  ${vehicle_details[1]}
    ${Vehicle_Model_Value}=        Set Variable  ${vehicle_details[2]}
    ${Vehicle_Colour_Value}=       Set Variable  ${vehicle_details[3]}
    ${Vehicle_Owner_Value}=        Set Variable  ${vehicle_details[4]}
    ${Vehicle_Description_Value}=  Set Variable  ${vehicle_details[5]}
#    ${Vehicle_Type_Selected}=      Set Variable  ${vehicle_details[6]}
    wait until element is visible   ${RESPONSE_FORMS_PREVIEW_SLIDEOUT_TITLE}  10   Response form preview slideout with title 'Response' is not shown
    wait until element is visible   ${RESPONSE_FORMS_PREVIEW_SLIDEOUT_CLOSE}  10   Response form preview slideout Close(X) icon is not shown
    wait until element is visible   ${RESPONSE_FORMS_PREVIEW_REFERENCE_ID}   15
    run keyword and continue on failure   element should be visible  ${RESPONSE_FORMS_PREVIEW_EVENT_REF_ID}
    run keyword and continue on failure   element should be visible  ${RESPONSE_FORMS_PREVIEW_SUBMITTED_DATE}
    run keyword and continue on failure     element text should be  ${RESPONSE_FORMS_PREVIEW_FORM_TYPES}    Vehicle Form
    run keyword and continue on failure     element text should be  ${RESPONSE_FORMS_PREVIEW_VEHICLE_REG_NO}    ${Vehicle_Reg_No_Value}
    run keyword and continue on failure     element text should be  ${RESPONSE_FORMS_PREVIEW_FULL_OR_PARTIAL}    full
    run keyword and continue on failure     scroll element into view  ${RESPONSE_FORMS_PREVIEW_VEHICLE_TYPE}
    run keyword and continue on failure     element text should be  ${RESPONSE_FORMS_PREVIEW_MAKE}    ${Vehicle_Make_Value}
    run keyword and continue on failure     element text should be  ${RESPONSE_FORMS_PREVIEW_MODEL}    ${Vehicle_Model_Value}
    run keyword and continue on failure     element text should be  ${RESPONSE_FORMS_PREVIEW_COLOUR}    ${Vehicle_Colour_Value}
    run keyword and continue on failure     scroll element into view  ${RESPONSE_FORMS_PREVIEW_DESCRIPTION}
#    run keyword and continue on failure     element text should be  ${RESPONSE_FORMS_PREVIEW_VEHICLE_TYPE}    ${Vehicle_Type_Selected}
    run keyword and continue on failure     element text should be  ${RESPONSE_FORMS_PREVIEW_VEHICLE_OWNER}    ${Vehicle_Owner_Value}
    run keyword and continue on failure     element text should be  ${RESPONSE_FORMS_PREVIEW_DESCRIPTION}    ${Vehicle_Description_Value}
    wait until page contains element  ${RESPONSE_FORMS_PREVIEW_ATTACHMENTS_DOWNLOAD_ICON}   15
    run keyword and continue on failure     scroll element into view  ${RESPONSE_FORMS_PREVIEW_ATTACHMENTS_DOWNLOAD_ICON}
    run keyword and continue on failure     element should be visible  ${RESPONSE_FORMS_PREVIEW_ATTACHMENTS_PREVIEW}
    run keyword and continue on failure     element should be visible  ${RESPONSE_FORMS_PREVIEW_ATTACHMENTS_NAME}
    run keyword and continue on failure     element should be visible  ${RESPONSE_FORMS_PREVIEW_ATTACHMENTS_TYPE}
    run keyword and continue on failure     element should be visible  ${RESPONSE_FORMS_PREVIEW_ATTACHMENTS_SIZE}
    click element  ${RESPONSE_FORMS_PREVIEW_ATTACHMENTS_DOWNLOAD_ICON}
    sleep  5
    click element  ${RESPONSE_FORMS_PREVIEW_SLIDEOUT_CLOSE}
    sleep  2

Go To Vehicle Response Form Tab
    wait until element is visible  ${RESPONSES_PAGE_VEHICLES_TAB}  20  Vehicle tab is not shown
    click element  ${RESPONSES_PAGE_VEHICLES_TAB}
    wait until element is visible  ${RESPONSES_PAGE_VEHICLES_WIDGET}   10  Vehicle widget is not shown
    wait until element is visible  ${ADD_NEW_VEHICLE_FORM}   10   Add new Vehicle form button is not shown

Verify Error Handling For Mandatory Fileds
    click element  ${ADD_NEW_VEHICLE_FORM}
    wait until element is visible  ${ADD_NEW_SLIDEOUT}  10   Add new slideout is not shown
    wait until element is visible  ${VEHICLE_REG_NO_PLACEHOLDER}  10   Vehicle Reg No Question is not shown
    click element  ${VEHICLE_REG_NO_PLACEHOLDER}
    click element  ${VEHICLE_SUBMIT_BUTTON}
    sleep  0.5
    element should be visible  //mat-error[text()='Please enter a valid registration number. is required']

Verify Error Handling For Invalid Data
    click element  ${ADD_NEW_VEHICLE_FORM}
    wait until element is visible  ${ADD_NEW_SLIDEOUT}  10   Add new slideout is not shown
    wait until element is visible  ${VEHICLE_REG_NO_PLACEHOLDER}  10   Vehicle Reg No Question is not shown
    input text  ${VEHICLE_REG_NO_PLACEHOLDER}  vhgvhg54353
    click element  ${VEHICLE_SUBMIT_BUTTON}
    sleep  0.5
    element should be visible  //mat-error[text()='Please enter a valid registration number. must have no more than 8 characters.']

Select Response Option
    wait until element is visible  ${RESPONSE_OPTION}  10  Cost(s) option is not shown in Add To Event Popup
    click element  ${RESPONSE_OPTION}

Select Plus Icon To Add New Response Form
    wait until element is visible  ${ADD_NEW_VEHICLE_FORM}   10   Add new Vehicle form button is not shown
    click element  ${ADD_NEW_VEHICLE_FORM}
    wait until element is visible  ${ADD_NEW_SLIDEOUT}  10   Add new slideout is not shown

Select Vehicle Response Form Option From Select Activity
    wait until element is visible  ${SELECT_ACTIVITY_LABEL}  15  Select Activity option is not shown
    wait until element is visible  ${SELECT_ACTIVITY_DROPDOWN}  5  Select Activity dropdown is not shown
    click element  ${SELECT_ACTIVITY_DROPDOWN}
    wait until element is visible  ${VEHICLE_FORM_OPTION}  5  Vehicle Form dropdown is not shown
    click element  ${VEHICLE_FORM_OPTION}
    Wait Until Element Is Visible    ${ADD_NEW_SLIDEOUT}    10    Add new slideout is not shown

Edit First Response Form In The Widget List
    sleep  2
    wait until element is visible  ${RESPONSE_FORMS_EDIT_ICON}   10  Edit option for response form in list widget is not shown
    click element  ${RESPONSE_FORMS_EDIT_ICON}
    sleep  2
    run keyword and continue on failure  wait until element is visible  ${EDIT_RESPONSE_SLIDEOUT_TITLE}   10  Edit Response from title for response form is not shown

Verify Vehicle Response Form Data Under Edit Page
    [Arguments]    ${vehicle_details}
    ${Vehicle_Reg_No_Value}=       Set Variable  ${vehicle_details[0]}
    ${Vehicle_Make_Value}=         Set Variable  ${vehicle_details[1]}
    ${Vehicle_Model_Value}=        Set Variable  ${vehicle_details[2]}
    ${Vehicle_Colour_Value}=       Set Variable  ${vehicle_details[3]}
    ${Vehicle_Owner_Value}=        Set Variable  ${vehicle_details[4]}
    ${Vehicle_Description_Value}=  Set Variable  ${vehicle_details[5]}
#    ${Vehicle_Type_Selected}=      Set Variable  ${vehicle_details[6]}
    wait until element is visible  ${VEHICLE_REG_NO_PLACEHOLDER}   10  Edit option for response form in list widget is not shown
    ${Vehicle_Reg_No_Value_In_EditPage}  GET VALUE  ${VEHICLE_REG_NO_PLACEHOLDER}
    run keyword and continue on failure  should be equal as strings  ${Vehicle_Reg_No_Value_In_EditPage}  ${Vehicle_Reg_No_Value}  Vehicle_Reg_No_Value='${Vehicle_Reg_No_Value_In_EditPage}' is not equal to Vehicle_Reg_No_Value='${Vehicle_Reg_No_Value}'
    wait until element is visible  ${VEHICLE_MAKE}   10  Edit option for response form in list widget is not shown
    ${VEHICLE_MAKE_In_EditPage}  GET VALUE  ${VEHICLE_MAKE}
    run keyword and continue on failure  should be equal as strings  ${VEHICLE_MAKE_In_EditPage}  ${Vehicle_Make_Value}  Vehicle_Make_Value='${VEHICLE_MAKE_In_EditPage}' is not equal to Vehicle_Make_Value='${Vehicle_Make_Value}'
    scroll element into view  ${VEHICLE_MODEL}
    wait until element is visible  ${VEHICLE_MODEL}   10  VEHICLE_MODEL field is not shown in response form page
    ${VEHICLE_MODEL_In_EditPage}  GET VALUE  ${VEHICLE_MODEL}
    run keyword and continue on failure  should be equal as strings  ${VEHICLE_MODEL_In_EditPage}  ${Vehicle_Model_Value}  Vehicle_Model_Value='${VEHICLE_MODEL_In_EditPage}' is not equal to Vehicle_Model_Value='${Vehicle_Model_Value}'
    scroll element into view  ${VEHICLE_COLOUR}
    wait until element is visible  ${VEHICLE_COLOUR}   10  Edit option for response form in list widget is not shown
    ${VEHICLE_COLOUR_In_EditPage}  GET VALUE  ${VEHICLE_COLOUR}
    run keyword and continue on failure  should be equal as strings  ${VEHICLE_COLOUR_In_EditPage}  ${Vehicle_Colour_Value}  Vehicle_Colour_Value='${VEHICLE_COLOUR_In_EditPage}' is not equal to Vehicle_Colour_Value='${Vehicle_Colour_Value}'
    scroll element into view  ${VEHICLE_OWNER}
    wait until element is visible  ${VEHICLE_OWNER}   10  Edit option for response form in list widget is not shown
    ${VEHICLE_OWNER_In_EditPage}  GET VALUE  ${VEHICLE_OWNER}
    run keyword and continue on failure  should be equal as strings  ${VEHICLE_OWNER_In_EditPage}  ${Vehicle_Owner_Value}  Vehicle_Owner_Value='${VEHICLE_OWNER_In_EditPage}' is not equal to Vehicle_Owner_Value='${Vehicle_Owner_Value}'
    scroll element into view  ${VEHICLE_DESCRIPTION}
    wait until element is visible  ${VEHICLE_DESCRIPTION}   10  Edit option for response form in list widget is not shown
    ${VEHICLE_DESCRIPTION_In_EditPage}  GET VALUE  ${VEHICLE_DESCRIPTION}
    run keyword and continue on failure  should be equal as strings  ${VEHICLE_DESCRIPTION_In_EditPage}  ${Vehicle_Description_Value}  Vehicle_Description_Value='${VEHICLE_DESCRIPTION_In_EditPage}' is not equal to Vehicle_Description_Value='${Vehicle_Description_Value}'
    wait until page contains element  ${VEHICLE_RESPONSE_FORM_ATTACHED_IMAGE}  10   Uploaded attachment is snot shown in response form edit page
    scroll element into view  ${VEHICLE_RESPONSE_FORM_ATTACHED_IMAGE_EDIT_BUTTON}
    click element  ${RESPONSE_FORM_CLOSE_BUTTON}
    sleep  2




