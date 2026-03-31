*** Settings ***
Library  SeleniumLibrary

*** Test Cases ***
Kontrola loga na login page
    Open Browser  https://www.saucedemo.com      chrome
    Maximize Browser Window
    Wait Until Element Is Visible    xpath=//*[contains(@id, 'root')]  10s
    Close All Browsers
