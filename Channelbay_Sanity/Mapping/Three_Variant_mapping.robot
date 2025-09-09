*** Settings ***
Library  SeleniumLibrary

Resource  ../../Channelbay_pro/Channelbay_Keywords_file.robot
Resource  ../../Channelbay_pro/Channelbay_Variables.robot


*** Test Cases ***

Test1
     Verify URL Is Accessible -Launch Browser
        Set Selenium Speed    0.5s

Test2

     Verify Login Functionality--Login Page

Test3
     sleep  3
     Verify the cancel onboarding
     Sleep    3
     Click Element    ${Variants}
     Sleep  3
     Verify the product mapping-Three Variants
     Sleep  5

Test4
     Close the Browser