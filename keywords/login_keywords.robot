*** Settings ***
## imports selenium library to interact with the browser
Library    SeleniumLibrary
Resource   ../resources/variables.robot
## Imports variables from variables.robot

*** Keywords ***
##Keyword to open browser and navigate to url
Open Browser And Navigate
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    ##open browser and maximize browser window

##keyword to perform login using valid credentials
Login With Valid Credentials
    Input Text    id:username    ${USERNAME}
    Input Text    id:password    ${PASSWORD}
    Click Button  Log in
 ##Enters the username , password and clicks login button

##Keyword to verify login success
Verify Successful Login
    Wait Until Page Contains Element    id:logout
##waits until logout button appears
##confirms succesful login

##Keyword to logout from application
Logout From Application
    Click Button    id:logout
    ##clicks logout

##Keyword to close the application browser
Close Application Browser
    Close Browser
    ##closes the browser session
