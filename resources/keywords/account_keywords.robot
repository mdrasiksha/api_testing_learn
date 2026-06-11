*** Settings ***
Library    RequestsLibrary

*** Keywords ***

Get Account Details

    [Arguments]    ${account_id}

    ${response}=    GET On Session
    ...    banking
    ...    /accounts/${account_id}

    RETURN    ${response}