*** Settings ***
Library    RequestsLibrary

*** Test Cases ***
Verify Application Reachable
    Create Session    mysession    https://jsonplaceholder.typicode.com

    ${response}=    GET On Session    mysession    /users

    Log To Console    ${response.status_code}
    Log To Console    ${response.text}