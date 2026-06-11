*** Settings ***
Resource    ../resources/keywords/common_keywords.robot

*** Test Cases ***
Get Customer Accounts

    Create Banking Session

    ${customer_id}=    Set Variable    12212

    ${response}=    GET On Session
    ...    banking
    ...    /customers/${customer_id}/accounts

    Log To Console    Status Code: ${response.status_code}
    Log To Console    Response: ${response.text}

    Should Be Equal As Integers
    ...    ${response.status_code}
    ...    200