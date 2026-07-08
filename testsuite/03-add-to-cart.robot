*** Settings ***
Library           Browser
Resource          ../resource/locator.robot
Suite Setup       Open Browser    ${URL}    chromium

*** Variables ***
@{PRODUCTS}    Dior J'adore    Gucci Bloom Eau de

*** Test Cases ***
Login with invalid credentials
    Wait For Elements State    ${LOGIN_HEADER}    visible    10s
    Fill Text    ${EMAIL}    admin@admin.com
    Fill Text    ${PASSWORD}    admin123
    Browser.Click    ${LOGIN_BUTTON}
   
Add item to cart
    Wait For Elements State    ${DIOR_ADD}    visible
    Browser.Click    ${DIOR_ADD}
    Browser.Click    ${GUCCI_ADD}
    Fill Text    ${DIOR_QUANTITY}    2
    Fill Text    ${GUCCI_QUANTITY}    3
    Browser.Click    ${TOTAL_COST}