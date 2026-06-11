*** Settings ***
Library    RequestsLibrary
Library    Collections

Resource    ../resources/keywords/common_keywords.robot

*** Test Cases ***
Validate Account JSON Response

    Create Banking Session

    ${response}=    GET On Session
    ...    banking
    ...    /accounts/13344

    Should Be Equal As Integers
    ...    ${response.status_code}
    ...    200

    ${json}=    Set Variable
    ...    ${response.json()}

    Log To Console    ${json}