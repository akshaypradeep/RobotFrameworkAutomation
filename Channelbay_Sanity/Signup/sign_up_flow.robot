*** Settings ***
Documentation    Sign up flow test cases
Library          SeleniumLibrary
Resource  ../../Channelbay_pro/Channelbay_Keywords_file.robot
Resource  ../../Channelbay_pro/Channelbay_Variables.robot



*** Test Cases ***

Test1
     Verify URL Is Accessible -Launch Browser
     Sign Up With Valid Data