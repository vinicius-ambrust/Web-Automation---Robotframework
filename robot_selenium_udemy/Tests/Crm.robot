*** Settings ***

Documentation   This is some basic info about the whole suite
Library         SeleniumLibrary

*** Variables ***

*** Test Cases ***

Should be able to add new costumer
    [Documentation]  This is some basic info about the test
    [Tags]           1006   Smoke   Contacts
    
    #initialize selenium
    # Set Selenium Speed    .2s
    # Set Selenium Speed    10s

    log              Starting the testcase
    open browser     https://automationplayground.com/crm/      chrome

    Page Should Contain   text=Customers Are Priority One!

    Click Link       Sign In
    Page Should Contain    text=Login

    Input Text    id=email-id    viniambrust2003@gmail.com
    Input Text    id=password    teste
    Click Button    id=submit-id

    Page Should Contain    text=Our Happy Customers

    Click Link    id=new-customer
    Page Should Contain    text=Add Customer

    Input Text    id=EmailAddress  viniambrust2003@gmail.com
    Input Text    id=FirstName  Vinicius
    Input Text    id=LastName   Ambrust
    Input Text    id=City   Indaiatuba
    Select From List By Value    id=StateOrRegion    TX
    Select Radio Button    gender    male
    Select Checkbox    locator=promos-name
    Click Button    Submit

    Wait Until Page Contains    Success! New Costumer added.

    sleep            3s
    close browser   
    
*** Keywords ***