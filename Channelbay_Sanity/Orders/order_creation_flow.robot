*** Settings ***
Library  SeleniumLibrary

Resource   ../Resources/Channelbay_Keywords_file.robot
Resource   ../Resources/Channelbay_Variables.robot


*** Test Cases ***

Test1
     Verify URL Is Accessible -Launch Browser


Test2

     Verify Login Functionality--Login Page

Test3
     sleep  5
     Verify the cancel onboarding
     Create the order

Test4
      Close the Browser


