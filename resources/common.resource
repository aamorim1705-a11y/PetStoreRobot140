*** Settings ***
Library    OperatingSystem
Library    String
Library    Collections

*** Keywords ***
Ler Arquivo CSV
    ${arquivo}    Get File    ./fixtures/csv/users.csv

    ${linhas}    Split To Lines    ${arquivo}

    ${usuarios}    Create List

    FOR    ${linha}    IN    @{linhas}[1:]

        ${dados}    Split String    ${linha}    ,

        ${usuario}    Create Dictionary
        ...    id=${dados}[0]
        ...    username=${dados}[1]
        ...    firstName=${dados}[2]
        ...    lastName=${dados}[3]
        ...    email=${dados}[4]
        ...    password=${dados}[5]
        ...    phone=${dados}[6]
        ...    userStatus=${dados}[7]

        Append To List    ${usuarios}    ${usuario}

    END

    RETURN    ${usuarios}