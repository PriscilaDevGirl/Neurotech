*** Settings ***
Documentation    Conjunto abrangente de testes automatizados para a API ViaCEP.
Resource         ../Resources/api_keywords.robot
Test Setup       Criar Sessão API
Library          Collections

*** Test Cases ***
# 1. Casos de Teste: CEP Válido
CEP Válido - Sucesso (Endereço Conhecido)
    [Documentation]    Testar com um CEP que existe e verificar se os dados retornados estão corretos.
    ${response}=    Consultar CEP    01001000  # Praça da Sé, SP
    Verificar Resposta Válida    ${response}
    ${body}=    Convert To Dictionary    ${response.json()}
    Should Be Equal    ${body['logradouro']}    Praça da Sé
    Should Be Equal    ${body['uf']}    SP

# 2. Casos de Teste: CEP Inválido (Inexistente)
CEP Inválido - Inexistente
    [Documentation]    Testar com um CEP que não existe e garantir que a resposta indique erro.
    ${response}=    Consultar CEP    99999999
    Verificar CEP Inexistente    ${response}

# 3. Casos de Teste: CEP Inválido (Formato Incorreto - Menos de 8 dígitos)
CEP Inválido - Formato Incorreto (Menos Dígitos)
    [Documentation]    Testar entrada que não segue o formato padrão (menos de 8 dígitos).
    ${response}=    Consultar CEP    1234567
    Verificar Formato Inválido    ${response}

# 4. Casos de Teste: CEP Inválido (Formato Incorreto - Mais de 8 dígitos)
CEP Inválido - Formato Incorreto (Mais Dígitos)
    [Documentation]    Testar entrada que não segue o formato padrão (mais de 8 dígitos).
    ${response}=    Consultar CEP    123456789
    Verificar Formato Inválido    ${response}
    
# 5. Casos de Teste: Caracteres Especiais
CEP Inválido - Caracteres Não Numéricos
    [Documentation]    Testar entradas que contêm caracteres não numéricos e verificar se são tratadas.
    ${response}=    Consultar CEP    1234A567
    Verificar Formato Inválido    ${response}
    
# 6. Caso Borda: CEP de Exemplo (00000000)
CEP Inválido - Todos Zeros
    [Documentation]    Testar CEP '00000000'. Deve ser tratado como inexistente/erro.
    ${response}=    Consultar CEP    00000000
    Verificar CEP Inexistente    ${response}