*** Settings ***
Library           Browser
Library           Collections
Library           String

*** Keywords ***
Calculate Cart Total
    [Arguments]    @{products}
    ${total}=    Set Variable    ${0}
    FOR    ${product}    IN    @{products}
        ${price_text}=    Get Text    xpath=//*[text()="${product}"]/following::span[@class='cart-price cart-column'][1]
        ${price}=    Remove String    ${price_text}    $
        ${qty}=    Get Property    xpath=//*[text()="${product}"]/following::input[@class='cart-quantity-input'][1]    value
        ${subtotal}=    Evaluate    float(${price}) * int(${qty})
        Log    ${product}: ${price} x ${qty} = ${subtotal}
        ${total}=    Evaluate    ${total} + ${subtotal}
    END
    RETURN    ${total}