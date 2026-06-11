*** Settings ***
Resource    ../resources/keywords/common_keywords.robot

*** Test Cases ***
Validate Account Details

    Create Banking Session

    ${response}=    GET On Session
    ...    banking
    ...    /accounts/13344

    Log To Console    ${response.text}

    Should Be Equal As Integers
    ...    ${response.status_code}
    ...    200

    Should Contain
    ...    ${response.text}
    ...    balance

    Should Contain
    ...    ${response.text}
    ...    account