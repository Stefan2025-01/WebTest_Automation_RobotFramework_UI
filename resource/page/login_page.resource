
*** Keywords ***
Open Browser Set Window Verify Texts
    [Documentation]    Open Browser Window And Set Size And Verify Texts
    [Arguments]    ${URL_page}     ${browser}     ${width}     ${height}  
    Open Browser   ${URL_page}               ${browser}     pause_on_failure=No   
    #New Browser      ${browser}      headless=False          
    #New Page      ${URL_page}              
    Set Viewport Size     ${width}     ${height}    
    Wait For Elements State     text=Swag Labs   visible 
    Wait For Elements State     text=Accepted usernames are:    visible
    Wait For Elements State     text=Password for all users:    visible
    

Login As User 
    [Documentation]     Login For Standard Users
    [Arguments]      ${log_name_access}      ${log_password_access}
    Fill Up Email     ${log_name_access}   
    Fill Up Password    ${log_password_access}  
    Click On Login Button 

Fill Up Email    
    [Documentation]    Fill Up Email As ${log_name_access}
    [Arguments]     ${log_name_access}      
    Fill Up Text Field     ${login_name}     ${log_name_access}    context_name=When I will fill up email from ${log_name_access}

Fill Up Password
    [Documentation]    Fill Up Email As ${log_password_access}   
    [Arguments]     ${log_password_access}         
    Fill Up Text Field     ${password}         ${log_password_access}     context_name=When I will fill up password from ${log_password_access}


Click On Login Button
    [Documentation]    Click To Login Button
    Clicking    ${login_button}    context_name=I want click On Login Button  


Verify Login to Products Page
    Get Url     contains     inventory.html
    Get Text    .title    ==     Products
    Wait For Elements State     ${menu_button}    state=visible    timeout=${TIMEOUT}
    Verify Presence On Page     ${menu_button}    context_name=When wants login as user   