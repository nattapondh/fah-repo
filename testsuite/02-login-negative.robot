*** Settings ***
Library           Browser
Resource          ../resource/locator.robot
Suite Setup       Open Browser    ${URL}    chromium

*** Test Cases ***
Login with invalid credentials
    Wait For Elements State    ${LOGIN_HEADER}    visible
    Fill Text    ${EMAIL}    abc
    Fill Text    ${PASSWORD}    def
    Browser.Click    ${LOGIN_BUTTON}
    Wait For Elements State    ${ERROR_MESSAGE}    visible