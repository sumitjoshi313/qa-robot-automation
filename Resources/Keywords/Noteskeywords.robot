*** Settings ***
Library    Selenium2Library
Library    Collections
Library    DateTime
Resource   ../Notesvariables.robot
Resource   General.robot
Resource   NewEventKeywords.robot



*** Keywords ***
Navigate To Event page for Existing Event
    Wait Until Element Is Visible         ${EVENTS_MODULE}   30
    click element     ${EVENTS_MODULE}

Navigate To Event page for view icon on list widget
    Wait Until Element Is Visible         ${EVENTS_MODULE}   30
    click element     ${EVENTS_MODULE}

Navigate To Event page for EventTimeline
    Wait Until Element Is Visible         ${EVENTS_MODULE}   30
    click element     ${EVENTS_MODULE}

Click on Event All Record Page
    Wait Until Element Is Visible    ${EVENT_ALL_RECORDS_PAGE}  20  All Records page is not shown
    click element   ${EVENT_ALL_RECORDS_PAGE}

Verify Event Reference Number
    Wait Until Element Is Visible        ${EVENT_REFERENCE_NUMBERS}  30  Event reference numbers is not shown

Click on Notes Button
    Click Element   ${Notes Button Action List}

Add Notes
    ${Current_Time} =    Get Current Date   increment=00:00:00  result_format=%d_%H-%M-%S
    ${Notes}  set variable    Automated Notes ${Current_Time}
    Wait Until Element Is Visible   ${Notes Textarea}    15
    Input Text   ${Notes Textarea}    ${Notes}
    Click Element    ${Notes Send Button}
    sleep  2
    ${Notes Added Time}=    Get Current Date    result_format=Note added on %d/%m/%Y at %H:%M
    log to console   Notes added DateTime: ${Notes Added Time}
    [Return]  ${Notes}  ${Notes Added Time}

Verify Toast Message for Event notes added successfully
    Wait Until Page Contains    Note Added Successfully by     15

Close Notes Slideout Page
    Wait Until Element Is Visible   ${Notes Slideout Close Button}    15
    Click Element    ${Notes Slideout Close Button}
    sleep  1

Click on view Button
    WAIT UNTIL ELEMENT IS VISIBLE   ${view Button Action List}    15
    scroll element into view  ${view Button Action List}
    Click Element   ${view Button Action List}

Verify Event and click on Notes icon
    sleep  5
    Wait Until Element Is Visible    ${Notes Icon On Event}    30
    Click Element    ${Notes Icon On Event}

Click on Event Timeline Icon
    Wait Until Element Is Visible    ${Event Timeline Icon}    30
    Click Element    ${Event Timeline Icon}

Click on Edit Button
    Click Element    ${Edit Button Action list}    10
    Sleep    5

Click on Reference Id
    Wait Until Element Is Visible    ${Reference Id}     15
    Click Element    ${Reference Id}

Click on Notes Id
    Wait Until Element Is Visible    ${Notes Id}    10
    Click Element    ${Notes Id}

Add Notes with special character
    Wait Until Element Is Visible   ${Notes Textarea}    15
    Input Text   ${Notes Textarea}      @#${DFG12/*
    Click Element    ${Notes Send Button}

Validate Event TimeLine For Notes Added
    wait until element is visible  ${EVENT_TIMELINE_ICON}  5  Event Timeline Icon is not shown
    click element   ${EVENT_TIMELINE_ICON}
    wait until element is visible  ${EVENT_TIMELINE_HEADER}  15  Event Timeline Header is not shown
    General.Verify_Elements_In_Page  ${EVENT_TIMELINE_CLOSE_BUTTON}    ${EVENT_TIMELINE_DATE_COLOUMN}  ${EVENT_TIMELINE_EVENTS_COLOUMN}
    sleep  2
    ${Events}  GET TEXT  ${EVENT_TIMELINE_EVENTS}
    run keyword and continue on failure  should contain  ${Events}  A note has been added by - ${LOGGED_IN_USERNAME.${env}}
    ${time}  GET TEXT  ${EVENT_TIMELINE_TIME}
    Validate Time with Tolerance  ${time}
    ${date}  GET TEXT  ${EVENT_TIMELINE_DATE}
    ${current_utc_date}    Get Current Date   time_zone=UTC   result_format=%d
    log to console   Comparing date: ${date} with current UTC date: ${current_utc_date}
    run keyword and continue on failure  Run Keyword If    '${date}' != '${current_utc_date}'    FAIL   date: ${date} with current UTC date: ${current_utc_date} is not matching
    ${monthyear}  GET TEXT  ${EVENT_TIMELINE_MONTH_YEAR}
    ${current_utc_monthyear}    Get Current Date   time_zone=UTC   result_format=%b %y
    log to console    Comparing date: ${monthyear} with current UTC date: ${current_utc_monthyear}
    run keyword and continue on failure  should be equal as strings  ${monthyear}  ${current_utc_monthyear}  ignore_case=True  msg=Month and year is shown are not correct
    capture page screenshot

Validate Notes Added And Time Under Notes Section
    [Arguments]  ${Notes Added}  ${Notes Added Time}
    sleep  3
    wait until element is visible      ${Notes Added On}   30   Failed to see incident id, hence failed to create new event
    ${Notes Added Shown Time} =   get text   ${Notes Added On}
    ${Split}    Split String    ${Notes Added Shown Time}    ${SPACE}at${SPACE}
    LOG TO CONSOLE  Date and Time Of Event in Detail page=${Split}[0]              # This will have "Note added on 22/07/2024"
    LOG TO CONSOLE  Date and Time Of Event in Detail page=${Split}[1][0:5]         # This will have "12:06"
    run keyword and continue on failure  Validate Time with Tolerance  ${Split}[1][0:5]
    run keyword and continue on failure  should contain  ${Notes Added Shown Time}  ${Split}[0]
    ${Notes Added Shown} =   get text    ${Notes Text Added}
    run keyword and continue on failure  should contain  ${Notes Added Shown}  ${Notes Added}

Verify Time And Text In Toast Message for Event notes added successfully
    ${Notes Added Date}=    Get Current Date    result_format=%d-%m-%Y
    Wait Until Page Contains    Note Added Successfully by     15    #Note Added Successfully by Satish Kumar on 22-07-2024 at 06:55
    ${Toast Message} =   get text   //*[contains(text(),'Note Added Successfull')]
    ${Split}    Split String    ${Toast Message}    ${SPACE}at${SPACE}
    LOG TO CONSOLE  Date and Time Of Event in Detail page=${Split}[0]              # This will have "Note Added Successfully by Satish Kumar on 22-07-2024"
    LOG TO CONSOLE  Date and Time Of Event in Detail page=${Split}[1][0:5]         # This will have "12:06"
    run keyword and continue on failure  Validate Time with Tolerance  ${Split}[1][0:5]
    run keyword and continue on failure  should contain  Note Added Successfully by ${LOGGED_IN_USERNAME.${env}} on ${Notes Added Date}  ${Split}[0]
#    Sleep    5
