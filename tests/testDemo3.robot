*** Settings ***
Documentation  To validate the Login form
Library    SeleniumLibrary    timeout=10    implicit_wait=0    run_on_failure=Capture Page Screenshot
Test Setup        Open the browser with URL
#Test Teardown    Close Browser Session
Resource    resource.robot

*** Variables ***
${Error_Message_Login}    xpath=//*[@id="form20"]/div[1]/div[2]/div/div/p
${Error_Message}    Unable to sign in
${Service_Now_Block}    xpath=//*[@id="main-content"]/section/section/section/div/section/div/a


*** Test Cases ***
#Validate UnSuccessful Login
#    Fill in the login form    ${user_name}    ${invalid_password}
#    wait until Element is located in the page    ${Error_Message_Login}
#    verify error message is correct

Validate Child Window
    Fill in the login form    ${user_name}    ${valid_password}
    wait until Element is located in the page    ${Service_Now_Block}
    verify Tile sections
    Select the tile    ServiceNow
    verify user switched to child window
    get welcome text

*** Keywords ***

Fill in the login form
    [Arguments]        ${username}    ${password}
    Input Text        id:input28    ${username}
    Input Password    id:input36    ${password}
    Click Button        xpath://*[@id="form20"]/div[2]/input
#    Sleep    20

wait until Element is located in the page
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}    timeout=10s
#    Sleep    10


verify error message is correct
#    ${result}=    Get Text    ${Error_Message_Login}
#    Should Be Equal As Strings    ${result}    ${Error_Message}
    Element Text Should Be    ${Error_Message_Login}    ${Error_Message}


verify Tile sections
    @{expected_list} =    Create List    ServiceNow
    ${elements}=    Get Webelements    css:.chiclet--footer
    @{actual_list} =    Create List
    FOR     ${element}     IN     @{elements}
        Log    ${element.text}
        Append To List    ${actual_list}    ${element.text}
    END

    Lists Should Be Equal    ${expected_list}    ${actual_list}


Select the tile
    [Arguments]    ${tile_name}
    Click Link    xpath://*[@id="main-content"]/section/section/section/div/section/div/a
    Sleep    5

verify user switched to child window
    ${title}=     Get Title
    Log    Page title is: ${title}
    Switch Window    NEW
    Sleep    5
    ${title}=     Get Title
    Log    New Page title is: ${title}
    Sleep    5
    Capture Element Screenshot    id:header-logo-image
    Log To Console    Element Visible


get welcome text
    ${text} =     Get Text    xpath://tbody//tr//p[1]
    Log    ${text}
    Sleep    5
