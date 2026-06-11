*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource   ../resources/keywords/common_keywords.robot

*** Test Cases ***
Verify Account Balance

    Create Banking Session

    ${response}=    GET On Session
    ...    banking
    ...    /accounts/13344

    ${json}=    Set Variable
    ...    ${response.json()}

    Log To Console    ${json}