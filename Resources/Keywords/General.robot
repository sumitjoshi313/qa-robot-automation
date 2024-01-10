*** Settings ***
Library  OperatingSystem
Library  String
Library  Collections
Library  Selenium2Library
Library  DateTime
Library           random
Library  ../MyLibrary.py
Resource   ../Variables.robot
Resource   LoginKeywords.robot

*** Keywords ***
Open Browser And Navigate To Analyst Login Page
    [Arguments]    ${url}
    ${option}=     run keyword    chrome_open  headless=${HEADLESS}
    ${path}=       run keyword    get_chromedriver_path
#   ${path}  set variable  ${EXECDIR}/Resources/Driver/chromedriver
    log to console  "====${path}"
    open browser    ${url}    ${BROWSER}  options=${option}  executable_path=${path}
    run keyword if    '${HEADLESS}'=='True'  Set Dummy Geolocation
    maximize browser window
    set selenium implicit wait  5

Set Dummy Geolocation  # This keyword is used to add geolocation manually to run on headless mode as chromeoption "profile.default_content_setting_values.geolocation": 1 wont work in headless mode
    ${latitude}=    Set Variable    37.7749
    ${longitude}=    Set Variable    -122.4194
    Execute JavaScript    navigator.geolocation.getCurrentPosition = function(success){var position = {coords: {latitude: ${latitude}, longitude: ${longitude}}};success(position);}

Go To Home Page
    set selenium implicit wait  1
    press keys    None     ESC
    go to     ${DASHBOARD_PAGE_URL}
    ${status}=    run keyword and return status    element should be visible   ${DASHBOARD_CLOSE_BUTTON}
    run keyword if    '${status}'=='True'       Execute JavaScript    document.evaluate("//*[@id='btn-slide-out-close']", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click()
    ${dstatus}=    run keyword and return status    element should be visible    ${DISCARD_BUTTON}
    run keyword if    '${dstatus}'=='True'        Execute JavaScript    document.evaluate("//button[normalize-space()='Discard']", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click()
    ${dstatus}=    run keyword and return status    element should be visible    ${YES_LEAVE_OPTION}
    run keyword if    '${dstatus}'=='True'        Execute JavaScript    document.evaluate("//button[text()='Yes, Leave']", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click()
    WAIT UNTIL ELEMENT IS VISIBLE  ${DASHBOARD_HEADER}  30  Failed to go to dashboard page after 30 secs
    set selenium implicit wait  5

#Go To Home Page
#    set selenium implicit wait  1
#    press keys    None     ESC
#    ${status}=    run keyword and return status    element should be visible   ${DASHBOARD_CLOSE_BUTTON}
#    run keyword if    '${status}'=='True'       click element    ${DASHBOARD_CLOSE_BUTTON}
#    ${status}=    run keyword and return status    element should be visible     ${HOME_BUTTON}
#    run keyword if    '${status}'=='True'       click element    ${HOME_BUTTON}
#    run keyword if    '${status}'=='False'      go to     ${DASHBOARD_PAGE_URL}
#    ${dstatus}=    run keyword and return status    element should be visible    ${DISCARD_BUTTON}
#    run keyword if    '${dstatus}'=='True'       click element    ${DISCARD_BUTTON}
##    run keyword if    '${dstatus}'=='False'      go to     ${DASHBOARD_PAGE_URL}
#    WAIT UNTIL ELEMENT IS VISIBLE  ${DASHBOARD_HEADER}  30  Failed to go to dashboard page after 30 secs
#    set selenium implicit wait  5

Verify_Elements_In_Page                 #Can pass any list as argument or multiple variables
    [Arguments]    @{All_Locators}
    FOR  ${locators}  IN  @{All_Locators}
        log to console   Verifying "${locators}" is present or not
        run keyword and continue on failure     Wait Until Page Contains Element   ${locators}   3    ${locators} is not shown
    END

Open Browser And Login To Analyst App
     Open Browser And Navigate To Analyst Login Page  ${LOGIN_PAGE_URL}
     Login With Valid Credentials
     Verify Login Successful

Get Random Value From Dropdown
     [Arguments]  ${platform}
     sleep  5
     Wait Until Page Contains Element    ${platform}  5  Search Result not shown
     @{results}    Get Webelements    ${platform}
     ${first_six_options}=  get slice from list   ${results}  end=-5
     ${element}=  Evaluate  random.choice($first_six_options)
     ${value}  get text  ${element}
     FOR  ${v}  IN  @{results}
               ${actual} =   get text    ${v}
               log to console  Value='${actual}'
    END
     log to console  Random Selected Value='${element}'
     [Return]  ${value}

Get Cost Without Currency Code
    [Arguments]  ${Cost}
    ${numeric_part}    Replace String  ${Cost}  ,  ${EMPTY}
    ${numeric_part}  extract number   ${numeric_part}
    ${converted_number}=    Convert To Number    ${numeric_part}
    [Return]  ${converted_number}

Reload Page And Allow Location Access
    reload page
    sleep  2
    ${element_present}=    Run Keyword And Return Status    Page Should Contain Element    ${ALLOW_BUTTON}
    RUN KEYWORD IF    ${element_present}   click element    ${ALLOW_BUTTON}