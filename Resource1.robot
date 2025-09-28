*** Settings ***
Documentation       Teste automatizado no site da Kabum
Library             SeleniumLibrary
Library             String
Library             Collections
# Se existia um 'Resource', ele foi removido para evitar o erro de estrutura.

*** Variables ***
${BROWSER}          chrome
${KABUM_URL}        https://www.kabum.com.br
${SEARCH_TERM}      notebook
${CEP}              01001000
${TIMEOUT}          45s

# Seletor robusto para o link do primeiro produto na página de busca
${LINK_PRODUTO_XPATH}    xpath=(//a[contains(@class,"productLink") or contains(@class,"product-card__link")])[1]


Fluxo Completo De Compra
    Abrir Navegador E Acessar Kabum
    Pesquisar Produto    ${SEARCH_TERM}
    Selecionar Primeiro Produto
    Inserir CEP E Validar Frete
    Adicionar Ao Carrinho
    Validar Produto No Carrinho
    Fechar Navegador

*** Keywords ***
Abrir Navegador E Acessar Kabum
    Open Browser    ${KABUM_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    ${TIMEOUT}
    Wait Until Page Contains Element    css:input[name="query"]

Pesquisar Produto
    [Arguments]    ${termo}
    Input Text    css:input[name="query"]    ${termo}
    Press Keys    css:input[name="query"]    RETURN
    
    # 1. Espera o produto aparecer
    Wait Until Element Is Visible    ${LINK_PRODUTO_XPATH}
    
    # 2. Tenta fechar pop-ups de cookies (Ajuste para o erro de interceptação)
    # Usamos seletores genéricos e ignoramos o erro para garantir o fluxo.
    Run Keyword And Ignore Error    Click Element    xpath=//button[contains(@class, 'area-modal-fechar') or contains(@class, 'close-button')]
    Run Keyword And Ignore Error    Click Element    xpath=//button[contains(text(), 'Aceitar e Fechar')]
    
    Sleep    1s



Selecionar Primeiro Produto
    # 🚨 CORREÇÃO DA SINTAXE JAVASCRIPT: Não use chaves ({}) no comando.
    # O comando recebe o elemento como arguments[0] e clica nele.
    Execute Javascript    arguments[0].click();    ${LINK_PRODUTO_XPATH}



Inserir CEP E Validar Frete
    Wait Until Element Is Visible    id=inputCalcularFrete
    Input Text    id=inputCalcularFrete    ${CEP}
    Click Element    id=botaoCalcularFrete
    
    # Aguarda o elemento de prazo/valor do frete
    Wait Until Page Contains Element    css:.cep--prazo
    
    # Validação
    ${fretes}=    Get WebElements    css:.cep--prazo
    ${qtd}=    Get Length    ${fretes}
    Should Be True    ${qtd} > 0
    Log    Encontradas ${qtd} opções de frete

Adicionar Ao Carrinho
    Wait Until Element Is Visible    css:button[class*="buy-button"]
    Click Button    css:button[class*="buy-button"]
    Wait Until Page Contains Element    css:.cart

Validar Produto No Carrinho
    Click Element    xpath=//a[contains(@href, '/checkout/cart')]
    Wait Until Page Contains Element    css:.product-name
    ${produto}=    Get Text    css:.product-name
    Should Not Be Empty    ${produto}
    Log    Produto no carrinho: ${produto}

Fechar Navegador
    Close Browser