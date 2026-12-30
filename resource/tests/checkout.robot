*** Settings ***
Resource    ../common.resource
Test Setup       Open Browser Set Window Verify Texts    ${URL}    chromium    1000    800
Test Teardown    Close Browser

*** Test Cases ***
Complete Shopping Process Flow
    ${random_user_name}=     FakerLibrary.First Name
    ${random_last_name}=     Last Name
    ${random_postal_code}=     Postcode
    Open Browser Set Window Verify Texts     ${URL}     chromium     1000     800
    Login As User     standard_user      secret_sauce       
    Verify Login to Products Page
    Insert Items To Shopping Basket
    Go to Basket For Finish Order    
    Fill Up Name, Surname And ZIP During Order In Basket     customer_name=${random_user_name}      customer_surname=${random_last_name}      customer_zip=${random_postal_code}
    Click For Continue in Purchase
    Verify For Finish Order

Negative Login With Wrong Password
    Open Browser Set Window Verify Texts    ${URL}    chromium    1000    800
    Login As User    standard_user    secret_sauc
    Verify Presence On Page    css=[data-test="error"]    context_name=When I will fill up password with wrong value secret_sauc   