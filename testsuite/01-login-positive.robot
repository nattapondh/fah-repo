*** Settings ***
Library           Browser
Resource          ../resource/locator.robot
Suite Setup       Open Browser    ${URL}    chromium

*** Test Cases ***
Login with invalid credentials
    Wait For Elements State    ${LOGIN_HEADER}    visible
    Fill Text    ${EMAIL}    admin@admin.com
    Fill Text    ${PASSWORD}    admin123
    Browser.Click    ${LOGIN_BUTTON}