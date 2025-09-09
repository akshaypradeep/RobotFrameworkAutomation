*** Settings ***
Library  SeleniumLibrary

Resource  ../../Channelbay_pro/Channelbay_Keywords_file.robot
Resource  ../../Channelbay_pro/Channelbay_Variables.robot


*** Test Cases ***

TTest1-URL-Access-Check
     Verify URL Is Accessible -Launch Browser


Test2-Login-Functionality-Check

     Verify Login Functionality--Login Page

Test3-Purchase-order-Creation-check
     sleep  3
     Verify the cancel onboarding
     Sleep    5
     Click Element    ${Purchase_orders}
     Sleep    5
     Verify Creation of Purchase_orders
     Sleep    3


Test4-Close all opened browsers
    Close the Browser