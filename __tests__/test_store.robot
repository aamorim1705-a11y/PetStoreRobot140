*** Settings ***
# Bibliotecas e Configurações
Library    RequestsLibrary

*** Variables ***
# Objetos, Atributos e Variáveis
${url}    https://petstore.swagger.io/v2/store/order

${id}    7864  
${petId}    1809199701                 
${quantity}    1
${shipDate}    2026-05-25T09:53:31.652+0000
${status}    approved
${complete}    True

*** Test Cases ***
# Descritivo de Negócio + Passos de Automação
Post store
    ${body}    Create Dictionary    id=${id}    petId=${petId}    quantity=${quantity}    
    ...                             shipDate=${shipDate}    status=${status}    complete=${complete}    

    # Executar
    ${response}    POST    ${url}    json=${body} 

    # Validar
    ${response_body}    Set Variable    ${response.json()}  
    Log To Console    ${response_body}   

    Status Should Be    200
    Should Be Equal    ${response_body}[id]    ${{int($id)}}
    Should Be Equal    ${response_body}[petId]    ${{int($petId)}}
    Should Be Equal    ${response_body}[quantity]    ${{int($quantity)}}
    Should Be Equal    ${response_body}[shipDate]    ${shipDate}
    Should Be Equal    ${response_body}[status]    ${status}
    Should Be Equal    ${response_body}[complete]    ${{bool($complete)}}

Get store
    # Executa
    ${response}    GET    ${{$url + '/' + $id}}

    # Valida
    ${response_body}    Set Variable    ${response.json()}
    Log To Console    ${response_body}

    Status Should Be    200
    Should Be Equal    ${response_body}[id]    ${{int($id)}}
    Should Be Equal    ${response_body}[petId]    ${{int($petId)}}
    Should Be Equal    ${response_body}[quantity]    ${{int($quantity)}}
    Should Be Equal    ${response_body}[shipDate]    ${shipDate}
    Should Be Equal    ${response_body}[status]    ${status}
    Should Be Equal    ${response_body}[complete]    ${{bool($complete)}}

Delete store
    # Executa
    ${response}    DELETE    url=${url}/${id}

    # Valida
    ${response_body}    Set Variable    ${response.json()}
    Log To Console    ${response_body}

    Status Should Be    200
    Should Be Equal    ${response_body}[code]    ${{int(200)}}
    Should Be Equal    ${response_body}[type]    unknown
    Should Be Equal    ${response_body}[message]    ${id}
