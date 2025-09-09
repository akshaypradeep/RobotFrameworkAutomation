*** Settings ***
Documentation    Sign up flow test cases
Library          SeleniumLibrary


Resource   ../Resources/Channelbay_Keywords_file.robot
Resource   ../Resources/Channelbay_Variables.robot


*** Test Cases ***

Test1
     Verify URL Is Accessible -Launch Browser
     Sign Up With Valid Data