*** Settings ***
Library           ImapLibrary2
Library           String
Library           Collections
Library           DateTime
Resource         ../Variables.robot
Library          RPA.Notifier
*** Variables ***
${GMAIL_ID}           satish.kumar@zinc.systems
${APP_PASSWORD}       lnqf ukcb eeyz jsev
${notification_wait_time}    60            #in secs
*** Keywords ***

Verify mail recieved with subject
    [Arguments]   ${expected_subject}
    Open Mailbox    host=imap.gmail.com   user=${GMAIL_ID}  password=${APP_PASSWORD}  port=993    ssl=True
    ${iterations} =    Evaluate    round(${notification_wait_time} / 5) + 1
    FOR    ${index}    IN RANGE    ${iterations}
#        ${Latest_Mail} =    Wait For Email     sender=noreply@zinc.systems   timeout=5
        ${Latest_Mail} =    Wait For Email     sender=noreply@zinc.systems  recipient=${VALID_USERNAME.${env}}  timeout=5
        ${Current_Time} =    Get Current Date    result_format=%m-%d %H:%M:%S
        log  ===========Checking mail on ${Current_Time} gave mail index "${Latest_Mail}"===============  console=True
        FOR    ${i}    IN RANGE    0    4
            ${elapsed_time}=    Evaluate    str(${LATEST_MAIL} - ${i})
            walk multipart email    ${elapsed_time}
            ${actual_subject}=    Get Multipart Field    Subject
            ${passed}  run keyword and return status    Should Be Equal As Strings    ${actual_subject}    ${expected_subject}    collapse_spaces=True
            ${subject_found}   run keyword if   ${passed}  Set Variable    True
            run keyword if   ${passed}      Set Test Message   Mail with subject:"${actual_subject}" has been recieved
            run keyword if   ${passed}    exit for loop
        END
        run keyword if  ${subject_found}    exit for loop
        sleep  2
    END
    Should Be True    ${subject_found}    msg=Mail with subject" ${expected_subject}" not found in email after waiting more than '${notification_wait_time} 'secs in "${GMAIL_ID}" account.
    Close Mailbox
