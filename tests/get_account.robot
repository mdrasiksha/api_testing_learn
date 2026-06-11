*** Settings ***
Resource    ../resources/keywords/common_keywords.robot

*** Test Cases ***
Verify Banking Site Reachable
    Create Banking Session

    ${response}=    GET On Session
    ...    banking
    ...    /parabank/services/bank/accounts/13344

    Log To Console    ${response.status_code}
    Log To Console    ${response.text}