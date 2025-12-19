*** Settings ***
Documentation  A resource file with reusable keywords and variables.
...
...            
Library    SeleniumLibrary    #timeout=10    implicit_wait=0    run_on_failure=Capture Page Screenshot
Library    Collections
#Test Teardown    Close Browser
#Resource


*** Variables ***
${user_name}            hnsbilling@hughes.com
${invalid_password}    Spaceway#12341
${valid_password}    Spaceway#1234
${url}                https://fcc-ext.okta.com/


*** Keywords ***
Open the browser with URL
    Open Browser     ${url}    Chrome
    Maximize Browser Window
#    Wait Until Page Contains Element    //body    timeout=10s
    Wait For Condition    return document.readyState == "complete"
    Wait Until Element Is Visible    id=input28    timeout=10s

Close Browser Session
    Close Browser