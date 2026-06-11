*** Settings ***
Library    DataDriver    ../testdata/account_ids.csv
Resource   ../resources/keywords/common_keywords.robot

Test Template    Verify Account

*** Test Cases ***
Verify Account Using CSV

*** Keywords ***
Verify Account
    [Arguments]    ${account_id}

    Create Banking Session

    ${response}=    GET On Session
    ...    banking
    ...    /accounts/${account_id}
    ...    expected_status=any

    Log To Console    Account ID = ${account_id}
    Log To Console    Status = ${response.status_code}