*** Settings ***
Library  SeleniumLibrary

#Resource  ../../Channelbay_pro/Channelbay_Keywords_file.robot
#Resource  ../../Channelbay_pro/Channelbay_Variables.robot

Resource  ../Resources/Channelbay_Keywords_file.robot
Resource  ../Resources/Channelbay_Variables.robot

*** Test Cases ***

Test1
     Verify URL Is Accessible -Launch Browser


Test2

     Verify Login Functionality--Login Page

Test3
     sleep  3
     Verify the cancel onboarding
     Sleep    5
     Verify all the modules
     sleep  5


Test 4-close all the browsers
  Close All Browsers