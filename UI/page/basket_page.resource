*** Settings ***
Resource     ../common.resource


*** Keywords ***
Fill Up Name, Surname And ZIP During Order In Basket
    [Documentation]     Fill name, surname, zip before order in basket section.
    [Arguments]       ${customer_name}      ${customer_surname}       ${customer_zip} 
    Fill Text     ${name}               ${customer_name} 
    Fill Text     ${surname}            ${customer_surname}
    Fill Text     ${ZIP}                ${customer_zip} 

Click For Continue in Purchase
    [Documentation]    Click to button for purchase continue.
    Click     ${continue_button} 
    Click     ${finish_button} 

Verify For Finish Order
    ${text_for_verify}    Get Text     ${text_end_order} 
    Should Be Equal   ${text_for_verify}     Thank you for your order!
    