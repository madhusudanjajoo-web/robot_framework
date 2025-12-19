*** Settings ***
Documentation  To validate the Login form
Library    SeleniumLibrary    timeout=10    implicit_wait=0    run_on_failure=Capture Page Screenshot
Test Teardown    Close Browser
#Resource

*** Variables ***
${Error_Message_Login}    xpath=//*[@id="form20"]/div[1]/div[2]/div/div/p
${Error_Message}    Unable to sign in


*** Test Cases ***
Validate UnSuccessful Login
    Open the browser with URL
    Fill in the login form
    wait until it checks and display error message
    verify error message is correct


*** Keywords ***
#Wait Until Element Is Visible    id:input28    20s
Open the browser with URL
    Open Browser     https://fcc-ext.okta.com/    Chrome
    Maximize Browser Window
#    Wait Until Page Contains Element    //body    timeout=10s
    Wait For Condition    return document.readyState == "complete"
    Wait Until Element Is Visible    id=input28    timeout=10s
    
    #    Go To     https://fcc-ext.okta.com/

Fill in the login form
    Input Text        id:input28    hnsbilling@hughes.com
    Input Password    id:input36    Spaceway#12341
    Click Button        xpath://*[@id="form20"]/div[2]/input
#    Sleep    20

wait until it checks and display error message
    Wait Until Element Is Visible    ${Error_Message_Login}    timeout=10s
#    Sleep    10


verify error message is correct
#    ${result}=    Get Text    ${Error_Message_Login}
#    Should Be Equal As Strings    ${result}    ${Error_Message}
    Element Text Should Be    ${Error_Message_Login}    ${Error_Message}
