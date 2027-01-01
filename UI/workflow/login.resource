*** Settings ***
Resource          ../page/login_page.resource

*** Keywords ***
Open App And Login As Standard User
    [Arguments]    ${url_page}    ${browser}    ${width}    ${height}    ${username}    ${password}
    Open Browser Set Window Verify Texts    ${url_page}    ${browser}    ${width}    ${height}
    Login As User    ${username}    ${password}
    Verify Login To Products Page

Open App And Attempt Invalid Login
    [Arguments]    ${url_page}    ${browser}    ${width}    ${height}    ${username}    ${password}    ${expected_error}
    Open Browser Set Window Verify Texts    ${url_page}    ${browser}    ${width}    ${height}
    Login As User    ${username}    ${password}
    Verify Presence On Page    css=[data-test="error"]    ${expected_error}
 