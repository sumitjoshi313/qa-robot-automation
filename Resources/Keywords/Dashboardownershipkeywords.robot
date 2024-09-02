*** Settings ***
Library    Selenium2Library
Library    Collections
Library    DateTime
Resource   ../DashboardownershipFilevariables.robot
Resource   General.robot
Resource   NewEventKeywords.robot

*** Keywords ***

Click On share tab
    Wait Until Element Is Visible    ${share tab}    30
    Click Button    ${share tab}
    
Verify Share Dashboard Page popup
    Wait Until Element Is Visible    ${Add New Button}    30    Share Dashboard page is not shown
    Log To Console    Share Dashboard  Popup is shown    

Click on Add New Button
    Wait Until Element Is Visible    ${Add New Button}    30
    Click Button    ${Add New Button}
    Sleep    3



#Select Share with access level
#    Wait Until Element Is Visible    ${share with access level}    15
#    Click Element    ${share with access level}
    
Select Access Level From Dropdown
    Wait Until Element Is Visible    ${input text}    30
    Click Element    ${input text}
    Wait Until Element Is Visible    ${Select access level from dropdown }    30
    Click Element    ${Select access level from dropdown }
    Sleep    3

Click on Share Button
    press keys    None     ESC
    Wait Until Element Is Visible    ${share Button}    45
    Double Click Element    ${share Button}

Select share with individual access
    Wait Until Element Is Visible    ${share with individual}    40
    Click Element    ${share with individual}


Select Share with Access Level From Dropdown
    Wait Until Element Is Visible    ${input text}    30
    Click Element    ${input text}
    Wait Until Element Is Visible     ${share with individual}        30
    Click Element     ${share with individual}
    Sleep    3

Click on access level
    Wait Until Element Is Visible    ${Access Level}    30
    Click Element    ${Access Level}


Select Individual Access Level
    Wait Until Element Is Visible    ${input text id}   30
    Click Element    ${input text id}
    Wait Until Element Is Visible    ${search text}    30
    Click Element    ${search text}
    Input Text    ${search text}    ${NEW_ASSIGNE.${env}}
    sleep  2
    Wait Until Element Is Visible    ${user id}    40
    Click Element    ${user id}



Navigate to Creator Dashboard page
    Wait Until Element Is Visible    ${creator dashboard page}    30
    Click Element    ${creator dashboard page}

verify creates email id
    Wait Until Element Is Visible    ${creator emil id}    30

Update Access Level Viewer to Owner
    Wait Until Element Is Visible    ${update access level}    40
    Click Element    ${update access level}
    Wait Until Element Is Visible    ${Owner Access Level}    40
    Click Element    ${Owner Access Level}

Verify update popup
    Wait Until Element Is Visible    ${update pop up}    30
    
Click proceed Button  
    Wait Until Element Is Visible    ${proceed Button}    15
    Click Element    ${proceed Button}
    
Update Access Level Viewer to Editor
    Wait Until Element Is Visible    ${update access level}    40
    Click Element    ${update access level}
    Wait Until Element Is Visible    ${Editor Access Level}    15
    Click Element    ${Editor Access Level}

Verity updated message
    Wait Until Page Contains    Dashboard Ownership Updated

Click on Delete icon
    Wait Until Element Is Visible    ${remove user}    30
    Click Element    ${remove user}


Click on Delete Button
    Wait Until Element Is Visible    ${Delete Button}    30
    Click Element    ${Delete Button}
    
Verify Delete message
    Wait Until Page Contains    Deleted

Click on Three Dots
    Wait Until Element Is Visible    ${three dots}    30
    Click Element    ${three dots}
    
Click on Edit page
    Wait Until Element Is Visible    ${Edit page}    30
    Click Element    ${Edit page}

Click on save button
    Wait Until Element Is Visible    ${save button}    40
    Click Element    ${save button}

Click on delete page
    Wait Until Element Is Visible    ${delete page}    30
    Click Element    ${delete page}

Verify Dashboard Shared Success Message
    run keyword and continue on failure  Wait Until Page Contains    Dashboard shared successfully   15   Failed to show toast message as "Dashboard shared successfully"
    
Delete access level
    scroll element into view   ${access level Delete}
    Wait Until Element Is Visible    ${access level Delete}    30
    Click Element    ${access level Delete}

Click On Close Button
    Wait Until Element Is Visible    ${close button}    30
    Click Element    ${close button}

Verify Owner Updated Status
     [Documentation]    Verifies elements on the Dashboard Ownership page.
     Wait Until Element Is Visible    ${share dashboard Header}    30   Share Dashboard header is not shown in Dashboard Page
     @{Dashboard ownership Locators}      Create List    ${dashboard Title}    ${created date}     ${updated owner access}
     General.Verify_Elements_In_Page  @{Dashboard ownership Locators}

Verify Editor Updated Status
     [Documentation]    Verifies elements on the Dashboard Ownership page.
     Wait Until Element Is Visible    ${share dashboard Header}    30   Share Dashboard header is not shown in Dashboard Page
     @{Dashboard ownership Locators}       Create List    ${dashboard Title}    ${created date}    ${updated edit access}
     General.Verify_Elements_In_Page  @{Dashboard ownership Locators}
