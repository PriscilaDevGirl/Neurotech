*** Settings ***
Documentation       Teste automatizado no site da Kabum
Library             SeleniumLibrary
Library             String
Library             Collections

*** Variables ***
${BROWSER}          chrome
${KABUM_URL}        https://www.kabum.com.br
${SEARCH_TERM}      notebook
${CEP}              01001000
${TIMEOUT}          45s

# Seletor robusto para o link do primeiro produto na página de busca
${LINK_PRODUTO_XPATH}    xpath=(//a[contains(@class,"productLink") or contains(@class,"product-card__link")])[1]

*** Test Cases ***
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
    Wait Until Element Is Visible    ${LINK_PRODUTO_XPATH}
    
    # Fecha possíveis pop-ups de cookies ou banners
    Run Keyword And Ignore Error    Click Element    xpath=//button[contains(@class, 'area-modal-fechar') or contains(@class, 'close-button')]
    Run Keyword And Ignore Error    Click Element    xpath=//button[contains(text(), 'Aceitar e Fechar')]
    Sleep    1s

Selecionar Primeiro ProdutoSelecionar Primeiro Produto
    # Tenta clicar no primeiro produto por até 30s, tentando a cada 2s
    Wait Until Keyword Succeeds    30s    2s    Click Element    xpath=(//a[contains(@class,"productLink") or contains(@class,"product-card__link")])[1]


Inserir CEP E Validar Frete
    Wait Until Element Is Visible    id=inputCalcularFrete
    Input Text    id=inputCalcularFrete    ${CEP}
    Click Element    id=botaoCalcularFrete
    Wait Until Page Contains Element    css:.cep--prazo
    ${fretes}=    Get WebElements    css:.cep--prazo
    ${qtd}=      Get Length         ${fretes}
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
