*** Settings ***
Resource     ../common.resource

*** Keywords ***
Insert Items To Shopping Basket   
    [Documentation]     Add two selected items to basket.
    Click     ${first_item_web}  
    Click     ${second_item_web}  
    Click     ${third_item_web}  
    Click     ${fourth_item_web} 
    Click     ${fifth_item_web}  
    Click     ${sixth_item_web}  

Go to Basket For Finish Order 
    [Documentation]     Go to basket fill up info about customer's name, surname and ZIP and finish order.
    Click     ${basket_button} 
    Click     ${checkout_button} 


