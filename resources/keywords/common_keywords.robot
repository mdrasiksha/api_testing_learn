*** Settings ***
Library    RequestsLibrary

*** Keywords ***
Create Banking Session

    Create Session
    ...    banking
    ...    https://parabank.parasoft.com/parabank/services/bank
    ...    verify=${False}