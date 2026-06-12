*** Settings ***
# Bibliotecas e Configurações
Library    RequestsLibrary
Resource    ../resources/common.resource

*** Variables ***
# Objetos, Atributos e Variáveis
${url}    https://petstore.swagger.io/v2/user

${id}    28081984  
${username}    beca2808                 
${firstName}    Rebeca
${lastName}    Assis
${email}    rebecasandraassis@caporal.biz
${password}    tNrqARiZam
${phone}    99308-8270
${userStatus}    1

*** Test Cases ***
# Descritivo de Negócio + Passos de Automação
Post user
    ${body}    Create Dictionary    id=${id}    username=${username}    firstName=${firstName}    lastName=${lastName}
    ...                             email=${email}    password=${password}    phone=${phone}    userStatus=${userStatus}

    # Executar
    ${response}    POST    url=${url}    json=${body} 

    # Validar
    ${response_body}    Set Variable    ${response.json()}  
    Log To Console    ${response_body}   

    Status Should Be    200                
    Should Be Equal    ${response_body}[code]    ${{int(200)}}
    Should Be Equal    ${response_body}[type]    unknown
    Should Be Equal    ${response_body}[message]    ${id}

Get user
    # Executa
    ${response}    GET    ${{$url + '/' + $username}}

    # Valida
    ${response_body}    Set Variable    ${response.json()}
    Log To Console    ${response_body}

    Status Should Be    200
    Should Be Equal    ${response_body}[id]    ${{int($id)}}
    Should Be Equal    ${response_body}[username]    ${username}
    Should Be Equal    ${response_body}[firstName]    ${firstName}
    Should Be Equal    ${response_body}[lastName]    ${lastName}
    Should Be Equal    ${response_body}[email]    ${email}
    Should Be Equal    ${response_body}[password]    ${password}
    Should Be Equal    ${response_body}[phone]    ${phone}
    Should Be Equal    ${response_body}[userStatus]    ${{int($userStatus)}}

Put user
    ${body}    Evaluate    json.loads(open('./fixtures/json/user2.json').read())

    # Executa
    ${response}    PUT    url=${url}/${username}    json=${body}

    # Valida
    ${response_body}    Set Variable    ${response.json()}
    Log To Console    ${response_body}

    Status Should Be    200                
    Should Be Equal    ${response_body}[code]    ${{int(200)}}
    Should Be Equal    ${response_body}[type]    unknown
    Should Be Equal    ${response_body}[message]    ${id}

Delete user
    # Executa
    ${response}    DELETE    url=${url}/${username}

    # Valida
    ${response_body}    Set Variable    ${response.json()}
    Log To Console    ${response_body}

    Status Should Be    200
    Should Be Equal    ${response_body}[code]    ${{int(200)}}
    Should Be Equal    ${response_body}[type]    unknown
    Should Be Equal    ${response_body}[message]    ${username}

Post user dinamico

    ${usuarios}    Ler Arquivo CSV

    FOR    ${body}    IN    @{usuarios}

        Log To Console    Executando POST para: ${body}[username]

        ${response}    POST    url=${url}    json=${body}

        ${response_body}    Set Variable    ${response.json()}

        Log To Console    ${response_body}

        Status Should Be    200
        Should Be Equal    ${response_body}[code]    ${{int(200)}}
        Should Be Equal    ${response_body}[type]    unknown
        Should Be Equal    ${response_body}[message]    ${body}[id]

    END

Delete user dinamico

    ${usuarios}    Ler Arquivo CSV

    FOR    ${body}    IN    @{usuarios}

        Log To Console    Executando DELETE para: ${body}[username]

        ${response}    DELETE    url=${url}/${body}[username]

        ${response_body}    Set Variable    ${response.json()}

        Log To Console    ${response_body}

        Status Should Be    200
        Should Be Equal    ${response_body}[code]    ${{int(200)}}
        Should Be Equal    ${response_body}[type]    unknown
        Should Be Equal    ${response_body}[message]    ${body}[username]

    END

    
    
