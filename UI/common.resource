*** Settings ***
Library      Browser
Library      FakerLibrary
Resource     global_variable.resource
Resource     locators/login_locators.resource
Resource     page/login_page.resource
Resource     locators/main_locators.resource
Resource     locators/basket_locators.resource
Resource     page/main_page.resource
Resource     page/basket_page.resource


*** Keywords ***

Clicking
    [Documentation]    Click to Element and Custom Error messages
    [Arguments]    ${selector}    ${context_name}=${EMPTY} 
    TRY
        Click    ${selector} 
    EXCEPT    AS    ${err}        
        Fail   FAILURE_1: '${context_name}' | selector='${selector}' | ${err}      
    END     

Fill Up Text Field      
    [Documentation]    Fill up text with error message
    [Arguments]    ${selector}    ${text}    ${context_name}=${EMPTY}    
    TRY
        Fill Text    ${selector}     ${text} 
    EXCEPT    AS    ${err}
        Fail   FAILURE_2: '${context_name}' | selector='${selector}' | ${err} 
    END 

Verify Presence On Page
    [Documentation]    Verify whether is element on the page
    [Arguments]    ${selector}    ${context_name}=${EMPTY}
    TRY
        Wait For Elements State     ${selector}     state=visible     timeout=10s 
    EXCEPT    AS    ${err}
        Fail   FAILURE__3: '${context_name}' | selector='${selector}' | ${err} 
    END



