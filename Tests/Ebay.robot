*** Settings ***
Library    SeleniumLibrary

*** Variables ***

${First Item}   xpath=(//*[@class="s-card__link image-treatment"])[3]
${Add to Cart}    xpath=//*[@id="atcBtn_btn_1"]
${See in cart}    xpath=(//*[text()="See in cart"])[2]
${items in cart}    xpath=(//*[@aria-label="Your shopping cart contains 1 items"])[2]

*** Test Cases ***
Validate item can be added to Cart
    open the browser with URl
    Search For Book items
    Click on first item
    Wait and click on Add to cart
    verify the cart has been updated 

*** Keywords ***
open the browser with URl
     Create Webdriver    Chrome
     Go To    https://www.ebay.com/

Search For Book items
    Input Text    id:gh-ac    Book
    Click Button    id:gh-search-btn
    Sleep    5s

Click on first item
    Click Element    ${First Item}
    Switch Window    NEW

Wait and click on Add to cart
    Wait Until Element Is Visible    ${Add to Cart}    5s
    Click Element    ${Add to Cart}
    Wait Until Element Is Visible    ${See in cart}    5s
    Click Element    ${See in cart}
    
verify the cart has been updated
    Wait Until Element Is Visible    ${items in cart}    5s
    Page Should Contain Element    ${items in cart}
    Close Browser
    
