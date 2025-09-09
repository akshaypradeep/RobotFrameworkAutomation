*** Settings ***
Library  SeleniumLibrary

#Resource  ../../Channelbay_pro/Channelbay_Keywords_file.robot
#Resource  ../../Channelbay_pro/Channelbay_Variables.robot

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
     Verify the Create Customer flow-Shipping address not same as Billing addess

Test4
    Close the Browser