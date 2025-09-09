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
     Verify the add product multivariant with multiple options
     Sleep  5

Test4
     Close the Browser