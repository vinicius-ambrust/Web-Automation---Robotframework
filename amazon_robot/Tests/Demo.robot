*** Settings ***

Documentation    This is some basic info about the whole suite

Library    SeleniumLibrary

*** Test Cases ***
User must sign in to check out
    Begin Web Test (common)
    Search for products
    Select product from search results
    Insert your Email
    End the test

*** Keywords ***

Begin Web Test (common)
    Open Browser    about:blank    Chrome

Search for products
    Go To    https://www.amazon.com    
    Click Button    Continue shopping
    Input Text    //*[@id="twotabsearchtextbox"]    Coffee
    Click Button    //*[@id="nav-search-submit-button"]
    Wait Until Page Contains    Resultados

Select product from search results
    Click Link    //*[@id="a-autoid-1-announce"]
    Wait Until Page Contains    Adicionar à Lista
    Click Link    //*[@id="wishListMainButton"]/span/a
    Wait Until Page Contains    Faça login ou crie uma conta

Insert your Email
    Input Text    //*[@id="ap_email_login"]    viniambrust2003@gmail.com
    Click Button    //*[@id="continue"]/span/input

End the test
    Close Browser