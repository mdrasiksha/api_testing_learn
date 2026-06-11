*** Settings ***
Library    RequestsLibrary
Library    Collections

*** Test Cases ***
Validate User JSON Response

    # Send GET Request
    ${response}=    GET    https://jsonplaceholder.typicode.com/users/1

    # Validate Status Code
    Should Be Equal As Integers
    ...    ${response.status_code}
    ...    200

    # Convert Response to JSON
    ${json}=    Set Variable
    ...    ${response.json()}

    Log To Console    ${json}

    # Validate Key Exists
    Dictionary Should Contain Key
    ...    ${json}
    ...    name

    Dictionary Should Contain Key
    ...    ${json}
    ...    email

    Dictionary Should Contain Key
    ...    ${json}
    ...    username

    # Extract Values
    ${id}=    Get From Dictionary
    ...    ${json}
    ...    id

    ${name}=    Get From Dictionary
    ...    ${json}
    ...    name

    ${email}=    Get From Dictionary
    ...    ${json}
    ...    email

    # Print Values
    Log To Console    ID=${id}
    Log To Console    Name=${name}
    Log To Console    Email=${email}

    # Validate Values
    Should Be Equal As Integers
    ...    ${id}
    ...    1

    Should Be Equal
    ...    ${name}
    ...    Leanne Graham

    Should Contain
    ...    ${email}
    ...    @