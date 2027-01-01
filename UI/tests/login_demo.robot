*** Settings ***
Library    DataDriver   file=../data/data_ddt.csv   encoding=UTF-8   dialect=excel    
Library    Browser
Test Template    Login Keyword
Test Teardown    Close Browser

*** Variables ***
${URL}    https://www.saucedemo.com/
${main_login_input}    xpath=//*[@id="user-name"]
${main_password_input}    xpath=//*[@id="password"]
${main_login_button}     xpath=//*[@id="login-button"]
${Inventory_1st_Item_verify}    xpath=//*[@id="add-to-cart-sauce-labs-bike-light"]


*** Test Cases ***
Login with more then one user credentials ${username} and pass ${password}  default_user    default_pass  


*** Keywords ***
Login Keyword
    [Arguments]    ${username}    ${password}   ${expected}=${EMPTY}    
    New Page    url=${URL}    wait_until=networkidle
    Fill Text    ${main_login_input}    ${username}
    Fill Text    ${main_password_input}    ${password}
    Click    ${main_login_button}   
    IF    '${expected}' == 'success'
        Wait For Elements State     ${Inventory_1st_Item_verify}    timeout=7s    state=visible
    ELSE
        Get Url     contains    https://www.saucedemo.com
    END



