*** Settings ***
##Imports selenium library
Library    SeleniumLibrary
##Imports reusable keywords
Resource   ../keywords/login_keywords.robot

*** Test Cases ***
Valid Login Test And Logout Test
    Open Browser And Navigate  ##calls keyword to open browser
    Login With Valid Credentials  ##log in with valid credentials
    Verify Successful Login       ##confirms the successful login
    Logout From Application         ##Logsout of the app
    Close Browser               ##Closes browser at the end
