*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${USERNAME}    standard_user
${PASSWORD}    secret_sauce

*** Test Cases ***
Login do eshopu

    Open Browser  https://www.saucedemo.com      chrome
    Wait Until Element Is Visible    xpath=//*[contains(@id, 'root')]  10s
    Input Text  id=user-name    ${USERNAME}
    Input Text  id=password     ${PASSWORD}

    Click Button  id=login-button
    Wait Until Element Is Visible    xpath=//*[contains(@id, 'inventory_container')]
    Sleep     2s
    Close All Browsers