*** Settings ***
Library           Browser

*** Variables ***
${URL}                 https://qa-practice.razvanvancea.ro/auth_ecommerce.html
${LOGIN_HEADER}        //div[@id='loginSection']
${EMAIL}               //input[@id='email']
${PASSWORD}            //input[@id='password']
${LOGIN_BUTTON}        //button[@id='submitLoginBtn']
${ERROR_MESSAGE}       //div[contains(text(),'Bad credentials')]

${DIOR_ADD}            //div[@class='shop-item'][.//span[text()="Dior J'adore"]]//button  
${GUCCI_ADD}           //div[@class='shop-item'][.//span[text()="Gucci Bloom Eau de"]]//button
${DIOR_QUANTITY}       //*[text()="Dior J'adore"]/following::input[@class='cart-quantity-input'][1]
${GUCCI_QUANTITY}      //*[text()="Gucci Bloom Eau de"]/following::input[@class='cart-quantity-input'][1]
${TOTAL_COST}          //*[contains(text(),"Total")]/following::*[1]
# ${TOTAL_COST}          //span[@class='cart-total-price']
${CHECKOUT_BUTTON}     //button[text()="PROCEED TO CHECKOUT"]

${SHIPPING_HEADER}     //h2[text()='Shipping Details']
${PHONE_INPUT}         //input[@id='phone']
${STREET_INPUT}        //input[@name='street']
${CITY_INPUT}          //input[@name='city']
${COUNTRY_DROPDOWN}    //select[@id='countries_dropdown_menu']
${SUBMIT_ORDER_BTN}    //button[@id='submitOrderBtn']