*** Settings ***
Library    Selenium2Library
Library    Collections
Library    DateTime
Resource   ../Variables.robot
Resource   General.robot

*** Keywords ***
Navigate To Search Page
    wait until element is visible  ${SEARCH_MODULE}  5  Search mobule is not shown
    click element   ${SEARCH_MODULE}

Verify Search Page Elements
    [Documentation]    Verifies elements on the Search page.
    Wait Until Element Is Visible    ${SEARCH_HEADER}  30   Search header is not shown in Search Page
    @{Search_Locators} =     Create List    ${SEARCH_TEXTFIELD}    ${SEARCH_BUTTON}   ${PREVIOUS_SEARCH_LABEL}   ${CLEAR_ALL_BUTTON}
                         ...      ${SEARCHED_ITEMS}
    General.Verify_Elements_In_Page  @{Search_Locators}

