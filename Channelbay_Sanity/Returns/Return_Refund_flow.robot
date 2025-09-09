*** Settings ***
Library  SeleniumLibrary

Resource  ../../Channelbay_pro/Channelbay_Keywords_file.robot
Resource  ../../Channelbay_pro/Channelbay_Variables.robot


*** Test Cases ***

Test1
     Verify URL Is Accessible -Launch Browser


Test2

     Verify Login Functionality--Login Page

Test3
     sleep  3
     Verify the cancel onboarding
     Sleep    5
     Click Element    ${Return}
     Verify the Return_flow
     sleep  5
     Verify Refund_process_flow
     Sleep  5


Test4
    Close the Browser