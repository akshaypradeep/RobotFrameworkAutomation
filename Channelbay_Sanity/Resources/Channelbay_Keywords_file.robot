*** Settings ***
Library  SeleniumLibrary
Library    XML
Library  Collections
Library    String
Library   BuiltIn
Library  DateTime
Library  ../Channel_bay_new/date_helper.py  # <-- CORRECT for Python files

Resource  Channelbay_Variables.robot
#Resource  ../Channel_bay_new/date_helper.py


*** Variables ***
#${URL}            https://channelbay.estoreautomate.com
#${BROWSER}        chrome
#${LOGIN_EMAIL}    merchant12@gmail.com
#${PASSWORD}       123456
${TIMEOUT}                 20
#${VARIANT}                 orange da
#@{ATTRIBUTES}    size  color  type
#@{VARIANT}    size    color    type

*** Keywords ***
Verify URL Is Accessible -Launch Browser
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    ${UserName}

   # detect the speed
    #${start}=    Get Time
    #Open Browser    ${URL}    chrome    options=${OPTIONS}
    #${end}=    Get Time
    #Log    Time to load page: ${end - start}
    #Maximize Browser Window
   #Wait Until Page Contains Element    ${UserName}

Verify Login Functionality--Login Page
    [Arguments]    ${email}=${LOGIN_EMAIL}    ${password}=${PASSWORD}
    Input Text    ${UserName}      ${email}
    Input Text    ${Paswrd_Element}   ${password}
    Click Button  ${Login}
    Sleep         3
    Wait Until Page Contains Element   ${Dashboard_home}   timeout=10s

Verify the logout Functionality --Logout Page
   Wait Until Page Contains Element     ${Logout}
   Click Element    ${Logout}

Verify all the modules
   Wait Until Page Contains Element    ${Orders}
    Click Element    ${Orders}
    Sleep  2
    #Go Back
    Click Element    ${Pinbar}
    sleep  3
    Go Back
    Click Element    ${Products}
    sleep   5
    Click Element    ${Variants}
    sleep  3
    #Click Element    ${Customers}
    #Sleep  3
    Click Element    ${Return}
    sleep  3
    Click Element    ${Suppliers}
    Sleep  3
    Go Back

    Click Element    ${Purchase_orders}
    Sleep  3
    #Go Back

    Click Element    ${Integrations}
    Sleep  2
    #Go Back

    #Click Element    ${Reports}
    Sleep  2
    #Go Back

   Click Element    ${Settings}
    Sleep  2
    #Go Back

Close the Browser
     Close Browser

Create the order
     Click Element    ${Orders}
     Sleep  2
     Click Element    ${Create_order}
     sleep  3

     Input Text   ${SearchCustomer_name}   ${Customer_name_text}
     sleep  3
     Click Element    ${Selectcustomer}
     Input Text    ${Searchproductname}   ${Product_name_text}
     sleep  3
     Click Element    ${Selectproduct}  
     sleep  3
     Input Text    (${QUANTITY}) [1]   5
     sleep  3
     Input Text    ${Discount}  5
     sleep   3
     Select From List By Index    ${Discount_type}   1
    # Select From List By Value    ${Discount_type}   percentage
     sleep  5
     

     Input Text    ${Customer_notes}      New customer
     sleep  3
     
     Click Element    ${Generate_invoice}
     sleep  3
    # Click Button   ${Alert_proceed}
     sleep  2
     Click Element    ${Download_pdf}
     sleep  3


Create order without Generate invoice
     Click Element    ${Orders}
     Sleep  2
     Click Element    ${Create_order}
     sleep  3


     Input Text   ${SearchCustomer_name}   ${Customer_name_text}
     sleep  3
     Click Element    ${Selectcustomer}
     Input Text    ${Searchproductname}   ${Product_name_text}
     sleep  3
     Click Element    ${Selectproduct}
     sleep  3
     Input Text    (${QUANTITY}) [1]   5
     sleep  3
     Input Text    ${Discount}  5
     sleep   3
     Select From List By Index    ${Discount_type}   1
    # Select From List By Value    ${Discount_type}   percentage
     sleep  5


     Input Text    ${Customer_notes}      New customer
     sleep  3
     Click Element   ${Save}
     sleep  5



Create order with cancel option
     Click Element    ${Orders}
     Sleep  2
     Click Element    ${Create_order}
     sleep  3

     Input Text   ${SearchCustomer_name}   ${Customer_name_text}
     sleep  3
     Click Element    ${Selectcustomer}
     Input Text    ${Searchproductname}   ${Product_name_text}
     sleep  3
     Click Element    ${Selectproduct}
     sleep  3
     Input Text    (${QUANTITY}) [1]   5
     sleep  3
     Input Text    ${Discount}  5
     sleep   3
     Select From List By Index    ${Discount_type}   1
    # Select From List By Value    ${Discount_type}   percentage
     sleep  5


     Input Text    ${Customer_notes}      New customer
     sleep  3
     Click Element    ${Generate_invoice}
     sleep  3
     Click Element    ${Cancel}
     sleep  3

Cancel the order creation
     Click Element    ${Orders}
     Sleep  2
     Click Element    ${Create_order}
     sleep  3

     Input Text   ${SearchCustomer_name}   ${Customer_name_text}
     sleep  3
     Click Element    ${Selectcustomer}
     Input Text    ${Searchproductname}   ${Product_name_text}
     sleep  3
     Click Element    ${Selectproduct}
     sleep  3
     Input Text    (${QUANTITY})[1]    5
     sleep  3
     Input Text    ${Discount}  5
     sleep   3
     Select From List By Index    ${Discount_type}   1
    # Select From List By Value    ${Discount_type}   percentage
     sleep  5


     Input Text    ${Customer_notes}      New customer
     sleep  3

     Click Element    ${Cancel_create}
     sleep   2



Create the order cancelled invoice generation flow
     Click Element    ${Orders}
     Sleep  2
     Click Element    ${Create_order}
     sleep  3

     Input Text   ${SearchCustomer_name}   ${Customer_name_text}
     sleep  3
     Click Element    ${Selectcustomer}
     Input Text    ${Searchproductname}   ${Product_name_text}
     sleep  3
     Click Element    ${Selectproduct}
     sleep  3
     Input Text    (${QUANTITY})[1]    5
     sleep  3
     Input Text    ${Discount}  5
     sleep   3
     Select From List By Index    ${Discount_type}   1
    # Select From List By Value    ${Discount_type}   percentage
     sleep  5

     Input Text    ${Customer_notes}      New customer
     sleep  3

     Click Element    ${Generate_invoice}
     sleep  3
     #Click Button   ${Alert_proceed}
     sleep  2
     Click Element    ${Download_pdf}
     sleep  3

Create the order with multiple variants
     Click Element    ${Orders}
     Sleep  2
     Click Element    ${Create_order}
     sleep  3

     Input Text   ${SearchCustomer_name}   ${Customer_name_text}
     sleep  3
     Click Element    ${Selectcustomer}
     Input Text    ${Searchproductname}   new
     sleep  3
     Click Element    ${Procuct_multiple_Variants}
     sleep  5 
     Wait Until Element Is Visible    ${Multi_variant_checkbox}    10s
     Click Element                    ${Multi_variant_checkbox}
     Checkbox Should Be Selected      ${Multi_variant_checkbox}

     sleep  5
     Click Button    ${Add_multiple_product}
     sleep  5
     #Input Text    ${Multivariant_quantity}  5
     #sleep  5
     #Input Text    ${Multiple_Discount_value}  5
     #Select From List By Value    ${Multiple_Discount_type}  2
     #Sleep  3
     Click Element    (${Proceed_button})[2]
     sleep  5
     Click Element    ${Save}
    # Click Element    ${Generate_invoice}
     sleep  5
     #Click Element    ${Alert_proceed}
     sleep  5
    # Click Element    ${Download_pdf}
     sleep   5


Verify the order_creation_flow without data
     Click Element   ${Orders}
     sleep  5s
     Click Element    ${Create_order}
     Sleep    3
     Input Text    ${SearchCustomer_name}  " "
     #Page Should Contain    No Customer Found
     sleep  5
     Input Text    ${Searchproductname}    " "
     #Page Should Contain    No Products Found
     Sleep    5
     Click Element   ${Save}
     sleep  5
    # Click Element    //*[@value="Generate Invoice"]
    # sleep   5
     #Page Should Contain    No Customer Found
     #Page Should Contain    No Products Found
     Page Should Contain    Customer can't be blank
     Page Should Contain    Product can't be blank
     #Page Should Contain    Failed to create order
     


 Click on Alert proceed button
  Click Element   ${Alert_proceed}
  sleep  5

 Click on the Alert Cancel Button
   Click Element    ${Alert_cancel}
   sleep  5


Genearate invoice option
   Click Element    ${Generate_invoice}
   sleep  5

Download pdf
    Click Element    ${Download_pdf}
    sleep  5

Channel Filter selecetion
    Click Element    ${Channel_filter}
    sleep  2
    Select Checkbox    ${Channel_Checkbox} [3]
    #Select From List By Index  (//input[@type="checkbox"])[1]    1
    sleep  5

    #Click Element    ${Channel_filter}
    Unselect Checkbox    ${Channel_Checkbox} [3]
    sleep   5

   # Click Element    ${Channel_filter}
    sleep  2
    Select Checkbox    ${Channel_Checkbox} [4]
    sleep  5

    #Click Element    ${Channel_filter}
    Unselect Checkbox    ${Channel_Checkbox} [4]
    sleep   5
    Select Checkbox    ${Channel_Checkbox} [5]
    sleep  5

    #Click Element    ${Channel_filter}
    Unselect Checkbox    ${Channel_Checkbox} [5]
    sleep   5

Verify the order click 
     #Click Element  ${Pinbar}
    sleep  2
    Click Element  ${Orders}
    sleep  5

 Verify the Payment Status functionality
      Click Element    ${Payment_Status}
      sleep  5
      Select Checkbox    ${Channel_Checkbox}[6]
      sleep  5

      Click Element    ${Payment_Status}
      Unselect Checkbox    ${Channel_Checkbox}[6]
       sleep   5

      Click Element    ${Payment_Status}
      sleep  5
      Select Checkbox    ${Channel_Checkbox}[7]
      sleep  5

      Click Element    ${Payment_Status}
      Unselect Checkbox    ${Channel_Checkbox}[7]
       sleep   5


     Click Element    ${Payment_Status}
      sleep  5
      Select Checkbox    ${Channel_Checkbox}[8]
      sleep  5

      Click Element    ${Payment_Status}
      Unselect Checkbox    ${Channel_Checkbox}[8]
       sleep   5

     Click Element    ${Payment_Status}
      sleep  5
      Select Checkbox    ${Channel_Checkbox}[9]
      sleep  5

      Click Element    ${Payment_Status}
      Unselect Checkbox    ${Channel_Checkbox}[9]
       sleep   5

 Verify the Fulfillment Status
      Click Element    ${Fulfillment_Status}
      sleep  5
      Select Checkbox    ${Channel_Checkbox}[10]
      sleep  5

      Click Element    ${Fulfillment_Status}
      Unselect Checkbox    ${Channel_Checkbox}[10]
       sleep   5

       Click Element    ${Fulfillment_Status}
      sleep  5
      Select Checkbox    ${Channel_Checkbox}[11]
      sleep  5

      Click Element    ${Fulfillment_Status}
      Unselect Checkbox    ${Channel_Checkbox}[11]
       sleep   5

       Click Element    ${Fulfillment_Status}
      Select Checkbox    ${Channel_Checkbox}[12]
      sleep  5

      Click Element    ${Fulfillment_Status}
      Unselect Checkbox    ${Channel_Checkbox}[12]
       sleep   5
       
       
Verify Pagination In Table
    ${total_rows}=    Set Variable    0
      Execute JavaScript    window.scrollTo(0, document.body.scrollHeight)
    FOR    ${page}    IN RANGE    1    ${NUMBER_OF_PAGES}   1
        Log    ${page}
        #${row_count} =  Get Element Count    ${TABLE}//tr
        # ${total_rows} =    Evaluate    ${total_rows} + ${row_count}
        Click Element    ${NEXT_BUTTON}
        sleep  5
    END
    Log   Total Number of rows: ${total_rows}
    #[Teardown]   Close Browser
    sleep  5


Verify Pagination in Reverse
     ${total_rows}=    Set Variable    0
      Execute JavaScript    window.scrollTo(0, document.body.scrollHeight)
    FOR    ${page}    IN RANGE    11    1   -1
        Log    ${page}
        #${row_count} =  Get Element Count    ${TABLE}//tr
        # ${total_rows}=    Evaluate    ${total_rows} + ${row_count}
        Click Element    ${PREV_BUTTON}
        sleep  5
    END
    Log   Total Number of rows: ${total_rows}
    sleep  5
    Click Element  ${NEXT_BUTTON_LST}
    sleep   3
    Click Element    ${PREV_BUTTON_FST}


Verify the row per page
     Click Element                ${ROW_PER_PAGE}
     sleep   2
     Select From List By Index    ${ROW_PER_PAGE}   1
     sleep  2

     Select From List By Value    ${ROW_PER_PAGE}  20
     sleep  2

     Select From List By Value    ${ROW_PER_PAGE}   50
     sleep  2

     Select From List By Label    ${ROW_PER_PAGE}   100 rows/page
     sleep  2
     Select From List By Value    ${ROW_PER_PAGE}   20
     sleep  2

verify the order search functionality
     Click Element    ${Orders}
     sleep  5
     Input Text     ${Search}    ramesh
     sleep  5
     Page Should Contain    Ramesh shyam
     sleep  5

Verify edit options
     Click Element    ${Edit}
     sleep  5


Verify the Record payment
    Click Element    ${Payment_method}
    sleep  5
#    #Select From List By Value  ${Payment_method}  Select a payment method
#    #sleep  5
#    Select From List By Value  ${Payment_method}  Cash
#    sleep   5
#    Select From List By Value  ${Payment_method}  Card
#    sleep  5
#    Select From List By Value  ${Payment_method}  Cheque
#    sleep  5
#    Select From List By Value  ${Payment_method}  Wire Transfer
#    Sleep  5
#    Select From List By Value  ${Payment_method}  Other
#    Sleep  5
  #  Click Button    ${Submit}
    Wait Until Element Is Visible    id=paymentForm
    ${options}=     Get List Items  ${Payment_method}
     FOR    ${Option}    IN    @{Options}
          sleep  3
         Log    ${option}
         Run Keyword Unless    '${option}' == 'Select a payment method'    Select From List By Label    id=paymentForm    ${option}
     END


    Click Button    ${Cancel}
    
Verify the sorting functionality on orders
         #Click Element    //*[@alt="orders"]
         #sleep  5
         Click Element    ${Sort_Create_date}
         sleep  5
         Log   sorting on date
         Click Element    ${Sort_Customer_Name}
         sleep   5
         Log   Sorting on Customer_Name
         Click Element    ${Sort_Total_amount}
         #log   Sorting on amount
         #sleep  5
         Click Element    ${Sort_Destination}
         log   Sorting on  Destination
         sleep  5

#Products
Verify the add product functionality with multivariants
      #Click Element  ${Inventory}
      #sleep  5
      click Element  ${Products}
      sleep  5
      Click Element    ${Variants}
      sleep  5
      Click Element    ${Add_Product_Button}
      sleep  5
    Input Text       ${PRODUCT_TITLE}    Ayurvedic Products
    Sleep    5
    Input Text       ${PRODUCT_DESC}     Quality Products
    Input Text       ${PRODUCT_WEIGHT}    18g
    Input Text       ${PRODUCT_CATEGORY}  Dress
    Click Element    ${ADD_BUTTON}
    Sleep    5
    Input Text       ${PRODUCT_TAGS}     Bags
    Click Element    ${ADD_BUTTON}
    Sleep    5
    #Input Text       ${VENDOR_INPUT}     AKS pvt ltd
    #Click Element    ${VENDOR_OPTION}
    Sleep    5
    Wait Until Element Is Visible    ${MULTI_VARIANTS_CHECKBOX}
    Page Should Contain Checkbox     ${MULTI_VARIANTS_CHECKBOX}
    Select Checkbox                 ${MULTI_VARIANTS_CHECKBOX}
    Sleep    5
    Checkbox Should Be Selected      ${MULTI_VARIANTS_CHECKBOX}
    Sleep    5
    Click Element                    ${CONFIRM_BUTTON}
    Sleep    5
    Capture Page Screenshot
    Sleep    2
    Input Text     ${ATTRIBUTE_NAME_1}  ${ATTRIBUTES[0]}
    Sleep    5
    Input Text    ${VARIANT_11}  ${VARIANT[0]}
    Click Element    ${ADD_BUTTON}
    Sleep    5
    Wait Until Element Is Visible   ${QUANTITY_INPUT_11}   ${TIMEOUT}
    Input Text    ${QUANTITY_INPUT_11}   10
    Input Text    ${COST_PRICE_11}       200
    Input Text    ${SELLING_PRICE_11}    250
    Input Text    ${BARCODE_11}          67564
    Input Text    ${THRESHOLD_QUANTITY_11}  9
    Sleep    5
    Select Checkbox    ${ACTIVE_VARIANT_CHECKBOX_11}
    Click Element    ${SUBMIT_BUTTON}
    Sleep    15
    Capture Page Screenshot


Verify the add product with mutiple attribute with multiple options
   #Click Element  ${Inventory}
      #sleep  5
      click Element  ${Products}
      sleep  5
      Click Element    ${Variants}
      sleep  5
      Click Element    ${Add_Product_Button}
      sleep  5
    Input Text       ${PRODUCT_TITLE}    Ayurvedic Products
    Sleep    5
    Input Text       ${PRODUCT_DESC}     Quality Products
    Input Text    ${PRODUCT_WEIGHT}    18g
    Input Text       ${PRODUCT_CATEGORY}  Products
    Click Element    ${ADD_BUTTON}
    Sleep    5
    Input Text       ${PRODUCT_TAGS}     Bags
    Click Element    ${ADD_BUTTON}
    Sleep    5
    #Input Text       ${VENDOR_INPUT}     AKS pvt ltd
    #Click Element    ${VENDOR_OPTION}
    Sleep    5
    Wait Until Element Is Visible    ${MULTI_VARIANTS_CHECKBOX}
    Page Should Contain Checkbox     ${MULTI_VARIANTS_CHECKBOX}
    Select Checkbox                 ${MULTI_VARIANTS_CHECKBOX}
    Sleep    5
    Checkbox Should Be Selected      ${MULTI_VARIANTS_CHECKBOX}
    Sleep    5
    Click Element                    ${CONFIRM_BUTTON}
    Sleep    5
    Capture Page Screenshot
    Sleep    2
    Input Text     ${ATTRIBUTE_NAME_1}   ${ATTRIBUTES[0]}
    Sleep    5
    Input Text    ${VARIANT_11}  ${VARIANT[0]}
    Click Element    ${ADD_BUTTON}
    Sleep    5
    Click Element    ${ADD_MORE_ATTRIBUTE}
    sleep  5
    Input Text    ${ATTRIBUTE_NAME_2}    ${ATTRIBUTES[1]}
    Sleep    5
    Input Text    ${VARIANT_21}  ${VARIANT[1]}
    Click Element    ${ADD_BUTTON}
    Sleep    5
    Click Element    ${ADD_MORE_ATTRIBUTE}
    Input Text    ${ATTRIBUTE_NAME_3}    ${ATTRIBUTES[2]}
    Sleep  3
    Input Text    ${VARIANT_31}    ${VARIANT[2]}
    Click Element    ${ADD_BUTTON}
    Sleep  3
    Click Element    (${REMOVE_ATTRIBUTE_ICON})[3]
    sleep  5

    Wait Until Element Is Visible    ${QUANTITY_INPUT_11}    ${TIMEOUT}
    Input Text    ${QUANTITY_INPUT_11}   10
    Input Text    ${COST_PRICE_11}       200
    Input Text    ${SELLING_PRICE_11}    250
    Input Text    ${BARCODE_11}          67564
    Input Text    ${THRESHOLD_QUANTITY_11}  9
    Sleep    5
    Select Checkbox    ${ACTIVE_VARIANT_CHECKBOX_11}
    Click Element    ${SUBMIT_BUTTON}
    Sleep    15
    Capture Page Screenshot


Verify the add product multivariant removal of delete icon
   click Element  ${Products}
   sleep  5
   Click Element    ${Variants}
   sleep  5
   Click Element    ${Add_Product_Button}
   sleep  5
    Input Text       ${PRODUCT_TITLE}    Ayurvedic Products
    Sleep    5
    Input Text       ${PRODUCT_DESC}     Quality Products
    Input Text    ${PRODUCT_WEIGHT}    18g
    Input Text       ${PRODUCT_CATEGORY}  Dress
    Click Element    ${ADD_BUTTON}
    Sleep    5
    Input Text       ${PRODUCT_TAGS}     Bags
    Click Element    ${ADD_BUTTON}
    Sleep    5
    Input Text       ${VENDOR_INPUT}     AKS pvt ltd
    Click Element    ${VENDOR_OPTION}
    Sleep    5
    Wait Until Element Is Visible    ${MULTI_VARIANTS_CHECKBOX}
    Page Should Contain Checkbox     ${MULTI_VARIANTS_CHECKBOX}
    Select Checkbox                 ${MULTI_VARIANTS_CHECKBOX}
    Sleep    5
    Checkbox Should Be Selected      ${MULTI_VARIANTS_CHECKBOX}
    Sleep    5
    Click Element                    ${CONFIRM_BUTTON}
    Sleep    5
    Capture Page Screenshot
    Sleep    2
    Input Text     ${ATTRIBUTE_NAME_1}   ${ATTRIBUTES[0]}
    Sleep    5
    Input Text    ${VARIANT_11}  ${VARIANT[0]}
    Click Element    ${ADD_BUTTON}
    Sleep    5
    Click Element    ${ADD_MORE_ATTRIBUTE}
    sleep  5
    Input Text    ${ATTRIBUTE_NAME_2}    ${ATTRIBUTES[1]}
    Sleep    5
    Input Text    ${VARIANT_21}  ${VARIANT[1]}
    Click Element    ${ADD_BUTTON}
    Sleep    5
    Click Element    ${ADD_MORE_ATTRIBUTE}
    sleep  5
    Click Element    ${ADD_MORE_ATTRIBUTE}
    Input Text    ${ATTRIBUTE_NAME_3}    ${ATTRIBUTES[2]}
    Sleep  3
    Input Text    ${VARIANT_31}    ${VARIANT[2]}
    Click Element    ${ADD_BUTTON}
    Sleep  3
    Input text   ${Single_SKU}    Prod-Single-varnt-001
    sleep  5
    Input Text    ${QUANTITY_INPUT_11}   100
    sleep  5
    Input Text    ${THRESHOLD_QUANTITY_11}   99
    Input Text    ${COST_PRICE_11}   1000
    Input Text    ${SELLING_PRICE_11}   1100
    Select Checkbox    ${ACTIVE_VARIANT_CHECKBOX_11}
    Click Element    (${REMOVE_ATTRIBUTE_ICON})[3]
    sleep  5
    Click Element    (${REMOVE_ATTRIBUTE_ICON})[2]
    sleep  2
    Click Element    (${REMOVE_ATTRIBUTE_ICON})[1]
    sleep  2


Verify the add product multivariant with multiple options
    click Element  ${Products}
    sleep  5
      #Click Element    ${Variants}
      #sleep  5
    Click Element    ${Add_Product_Button}
    sleep  5
    Input Text       ${PRODUCT_TITLE}    Ayurvedic Products
    Sleep    5
    Input Text       ${PRODUCT_DESC}     Quality Products
    Input Text    ${PRODUCT_WEIGHT}    18g
    Input Text       ${PRODUCT_CATEGORY}  Products
    Click Element    ${ADD_BUTTON}
    Sleep    5
    Input Text       ${PRODUCT_TAGS}     Ayurvedic
    Click Element    ${ADD_BUTTON}
    Sleep    5
    Input Text       ${VENDOR_INPUT}     Natesh Solutions
    Click Element    ${VENDOR_OPTION}
    #sleep  2
    #Click Element    ${Supplier_Details}
    Sleep    5
    Wait Until Element Is Visible    ${MULTI_VARIANTS_CHECKBOX}
    Page Should Contain Checkbox     ${MULTI_VARIANTS_CHECKBOX}
    Select Checkbox                 ${MULTI_VARIANTS_CHECKBOX}
    Sleep    5
    Checkbox Should Be Selected      ${MULTI_VARIANTS_CHECKBOX}
    Sleep    5
    Click Element                    ${CONFIRM_BUTTON}
    Sleep    5
    Capture Page Screenshot
    Sleep    2
    Input Text     ${ATTRIBUTE_NAME_1}   ${ATTRIBUTES[0]}
    Sleep    5
    Input Text    ${VARIANT_11}  ${VARIANT[0]}
    Click Element    ${ADD_BUTTON}
    Sleep    5
    #Click Element    ${ADD_MORE_ATTRIBUTE}
    #sleep  5
    #Input Text    ${ATTRIBUTE_NAME_2}    ${ATTRIBUTES[1]}
    #Sleep    5
    Input Text    ${VARIANT_11}  ${VARIANT[1]}
    Click Element    ${ADD_BUTTON}
    Sleep    5
    #Click Element    ${ADD_MORE_ATTRIBUTE}
    #sleep  5
    #Click Element    ${ADD_MORE_ATTRIBUTE}
    #Input Text    ${ATTRIBUTE_NAME_3}    ${ATTRIBUTES[2]}
    #Sleep  3
    Input Text    ${VARIANT_11}    ${VARIANT[2]}
    Click Element    ${ADD_BUTTON}
    sleep  5
    Input Text    ${QUANTITY_INPUT_11}   100
    sleep  5
    Input Text    ${THRESHOLD_QUANTITY_11}   99
    Input Text    ${COST_PRICE_11}   1000
    Input Text    ${SELLING_PRICE_11}   1100
    Input Text    ${BARCODE_11}    3433
    Unselect Checkbox   ${ACTIVE_VARIANT_CHECKBOX_11}
    sleep   5
    Input Text    ${QUANTITY_INPUT_12}  200
    Input Text    ${THRESHOLD_QUANTITY_12}    199
    Input Text    ${COST_PRICE_12}    400
    Input Text    ${SELLING_PRICE_12}   450
    Input Text    ${BARCODE_12}    3434
    Select Checkbox  ${ACTIVE_VARIANT_CHECKBOX_12}
    sleep  5
    Input Text    ${QUANTITY_INPUT_13}    300
    Input Text    ${THRESHOLD_QUANTITY_13}   298
    Input Text    ${COST_PRICE_13}    450
    Input Text    ${SELLING_PRICE_13}   500
    Input Text    ${BARCODE_13}  3435
    Sleep  5
    Click Element    (${Remove_Variant_Options})[5]
    sleep  5
    Click Element    ${Save}
    Sleep   5

Verify the add product with single attribute/variant
    click Element  ${Products}
    sleep  5
    Click Element    ${Variants}
    sleep  5
     Click Element    ${Add_Product_Button}
     Sleep    5
    Input Text       ${PRODUCT_TITLE}    Ayurvedic Products
    Sleep    5
    Input Text       ${PRODUCT_DESC}     Quality Products
    Input Text       ${PRODUCT_WEIGHT}     12
    Input Text       ${PRODUCT_CATEGORY}  Product
    sleep  2
    Click Element    (${ADD_BUTTON})[1]
    Sleep    5
    Input Text       ${PRODUCT_TAGS}  season
    sleep  3
    Click Element    (${ADD_BUTTON})[2]
    Sleep    5
    #Input Text       ${VENDOR_INPUT}     AKS pvt ltd
    #Click Element    ${VENDOR_OPTION}
    Sleep    5
    Wait Until Element Is Visible    ${MULTI_VARIANTS_CHECKBOX}
    Page Should Contain Checkbox     ${MULTI_VARIANTS_CHECKBOX}
    Select Checkbox                 ${MULTI_VARIANTS_CHECKBOX}
    Sleep    5
    Click Button           ${Cancel}
    Unselect Checkbox    ${MULTI_VARIANTS_CHECKBOX}
    Checkbox Should Not Be Selected  ${MULTI_VARIANTS_CHECKBOX}
    sleep  5
    Input text   ${Single_SKU}    Prod-Single-varnt-001
    sleep  5
    Input Text    ${QUANTITY_INPUT_11}   100
    sleep  5
    Input Text    ${THRESHOLD_QUANTITY_11}   99
    Input Text    ${COST_PRICE_11}   1000
    Input Text    ${SELLING_PRICE_11}   1100
    Select Checkbox    ${ACTIVE_VARIANT_CHECKBOX_11}
    sleep   5
    Click Element    ${Save}
    sleep  5

Verify the bulk actions-Marks as inactive
     Click Element    ${Channel_filter}
     sleep  5
     Select Checkbox   ${Channel_Checkbox} [3]
     sleep  5
     #Select Checkbox    ${Select_all}
     #sleep  5
     Select Checkbox    (${Bulk_Select_Check_box})[4]
     sleep   5
     Select Checkbox    (${Bulk_Select_Check_box})[5]
     Sleep  5
     Click Element   ${Bulk_Mark_as Incative}
     sleep  3
     #Page Should Contain    Toggling the status is only available for variants created in Channel Bay
     Page Should Contain    Inactive
     sleep  5

Verify the bulk actions-Create order
    Click Element    ${Channel_filter}
    sleep  2
    Select Checkbox    ${Channel_Checkbox} [3]
    sleep   3
    #Click Element    ${Bulk_Create_order}
    #sleep  3
    #Page Should Contain    No Variants Selected
    #sleep  5
    #Click Element   ${CONFIRM_OK}
    #sleep  5
    Select Checkbox    (${Bulk_Select_Check_box})[3]
    sleep  3
    Click Element    ${Bulk_Create_order}
    sleep  5
    Input Text    ${SearchCustomer_name}   ${Customer_name_text}
    sleep  3
    Click Element    ${Selectcustomer}
    sleep  5
    Input Text   (${QUANTITY})[1]  1
    Sleep    5
    Click Element    ${Save}
    sleep  5

#Verify Variant Bulk actions delete
   Click Element    ${Channel_filter}
    sleep  2
    Select Checkbox    ${Channel_Checkbox} [3]
    sleep   3
    #Click Element    ${Bulk_Create_order}
    #sleep  3
    #Page Should Contain    No Variants Selected
    #sleep  5
    #Click Element   ${CONFIRM_OK}
    #sleep  5
    Select Checkbox    (${Bulk_Select_Check_box})[3]
    sleep  3
    Click Element   ${Bulk_actions_Delete}
    Sleep  5
    #Click Element    ${Cancel}
    #Sleep  5
    Click Element    ${Confirm_Bulk_Delete}
    sleep  5


Verify the onboarding
   FOR    ${counter}    IN RANGE    1   9
          click element   ${Next_onboard}
          sleep  3
       Log    ${counter}

   END
          Click Element    {Finish_onboard}

   FOR    ${counter}    IN RANGE    1  9
         Click Element    ${Back_onboard}
         sleep  3
       Log    ${counter}

   END

Verify the cancel onboarding
    #sleep  3
    Click Button   ${Close_onboard}
    sleep  5
    Click Button  ${Confirm_Close_onboard}
    sleep  5


Verify the Cancel in Add product
    Click Element   ${Add_Product_Button}
    sleep  5
    Click Element    ${Add_Product_Button}
    sleep  5
    Input Text       ${PRODUCT_TITLE}    Ayurvedic Products
    Sleep    5
    Input Text       ${PRODUCT_DESC}     Quality Products
    Input Text       ${PRODUCT_CATEGORY}  Dress
    Click Element    ${ADD_BUTTON}
    sleep  5
    Click Element    ${Cancel}
    sleep  5
    Click Element    ${Leave_Alert}

Verify the check box
    Wait Until Element Is Visible  ${PRODUCT_TITLE}  timeout=${timeout}
    Click Element  ${PRODUCT_TITLE}
    sleep  5
    Input Text   ${PRODUCT_TITLE}    Ayurvedic Products
    Input Text    ${PRODUCT_DESC}    Quality Products
    #Wait Until Element Is Visible    ${VARIANT_CHECKBOX}
    Sleep    5
    Select Checkbox    ${MULTI_VARIANTS_CHECKBOX}
    Checkbox Should Be Selected    ${MULTI_VARIANTS_CHECKBOX}
    sleep   5
    Click Button    ${Cancel_PopUp}
    Capture Page Screenshot


Search functionality
    Click Element    ${Search}
    Sleep  5




Verify the Product_Variants filter functionality
      #Click Element    ${Inventory}
      #sleep  3
      Click Element    ${Products}
      Click Element    ${Variants}
      Sleep    3
      Channel Filter selecetion
      sleep  3
      Click Element    ${Lowstock}
      sleep  3
      Click Element    ${Lowstock}
      sleep  3
      Click Element    ${OutofStock}
      sleep  3
      Click Element    ${OutofStock}
      sleep  3
      Click Element     ${Inactive}
      sleep  3
      Page Should Not Contain    Active
      Click Element     ${Inactive}
      sleep  3
      Page Should Contain    Active

Verify the Variant_Search Functionality
      #Click Element    ${Inventory}
      #sleep  3
      Click Element    ${Variants}
      sleep  5
      Input Text    ${Search}    bag
      sleep  5
      Page Should Contain   bag
      Clear Element Text   ${Search}
      Input Text    ${Search}       pencil
      sleep  5
      Page Should Contain    pencil
      sleep  5
      Clear Element Text    ${Search}
      sleep  5
      Input text   ${Search}    train
      sleep  5
      Page Should Contain    Add your product
      sleep  5

Verify the Variant Sorting functionality
    Click Element   ${Sort_Title}
    sleep  5
    click Element   ${Sort_Create_date}
    Sleep    5
    Click Element   ${Sort_Update_date}
    Sleep  5


Verify the Product filter functionality
   # Click Element    ${Inventory}
    #sleep  5
    Click Element    ${Products}
    sleep  5
    #Channel Filter selecetion
    sleep  5
    Click Element   ${Category}
     FOR    ${counter}    IN RANGE    1   4
         Log    ${counter}
         Click Element    (${Channel_Checkbox})[${counter}]
         sleep  5
     END
    sleep  5
   Click Element    ${Supplier}
   sleep  2
   FOR    ${counter}    IN RANGE    4   7
       Log    ${counter}
       Click Element    (${Channel_Checkbox})[${counter}]
       sleep  5
   END


Verify the Product Search functionality
    #  Click Element    ${Inventory}
    #sleep  3
      Click Element    ${Products}
      sleep  5
      Input Text    ${Search}  bag
      sleep  5
      Page Should Contain Element    xpath=//*[contains(translate(text(), 'ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'abcdefghijklmnopqrstuvwxyz'), 'bag')]
      Sleep    5
      Clear Element Text   ${Search}
      Input Text    ${Search}       pencil
      sleep  5
      Page Should Contain    pencil
      sleep  5
      Clear Element Text    ${Search}
      sleep  5
      Input text   ${Search}    train
      sleep  5
      Page Should Contain    Add your product
      sleep  5

Verify Product Bulk actions Delete
    Select Checkbox    (${Bulk_Select_Check_box})[1]
    Sleep  5
    Click Element    ${Delete}
    Sleep  5
    Click Element    ${Cancel}
    Sleep  5
    #Click Element    ${Confirm_Bulk_Delete}
   # Sleep  5





Verify the product-Variant Mapping-Two variants
     Click Element    ${Channel_filter}
     sleep  5
     Select Checkbox    (${Channel_Checkbox})[3]      # to select the channel-bay as one of the channel
     sleep  5
     Click Element    ${Filter_Apply}
     Sleep  5
     Select Checkbox    (${Variants_checkbox})[4]      # to select one of the variant , should be unampped
     #sleep  5
    # Checkbox Should Be Selected    ${Variants_checkbox}
     sleep  5
     Click Element    ${Channel_filter}
     Sleep  5
     Click Element    ${Filter_ClearAll}
     Sleep    5
     Click Element    ${Channel_filter}
     Sleep  5
     Unselect Checkbox  (${Channel_Checkbox})[3]
     sleep  5
     Select Checkbox    (${Channel_Checkbox})[4]
     sleep  5
     Click Element    ${Filter_Apply}
     Sleep  5
     Select Checkbox    (${Variants_checkbox})[11]
     sleep  5
     Click Button    ${Mapping_button}
     sleep  5
     Input Text    ${Mapping_Product_Name}    Mapped_Two_Variants
     sleep   5
     Input Text    ${Mapped_quanity}   260
     sleep  5
     Click Element    ${select_Radio_Button_New}
     sleep  5
     Input Text       ${Create_New_SKU}   SKU-RTU-ERT-AAA
     sleep   5
     sleep   5
     Click Button   ${Map and save}
     sleep  5



Verify the product mapping-Three Variants
     Click Element    ${Channel_filter}
     sleep  5
     Select Checkbox    (${Channel_Checkbox})[3]      # to select the channel-bay as one of the channel
     sleep  5
     Click Element    ${Filter_Apply}
     sleep   5
     Select Checkbox    (${Variants_checkbox})[11]      # to select one of the variant , should be unampped
     sleep  5
     #Checkbox Should Be Selected    ${Variants_checkbox}
     #sleep  5
     Click Element    ${Channel_filter}
     sleep  5
     Unselect Checkbox  (${Channel_Checkbox})[3]
     sleep  5
     Select Checkbox    (${Channel_Checkbox})[4]
     sleep  5
     Click Element    ${Filter_Apply}
     sleep   3
     Select Checkbox    (${Variants_checkbox})[9]
     sleep  5
     Click Element    ${Channel_filter}
     sleep  5
     Unselect Checkbox  (${Channel_Checkbox})[4]
     sleep  5
     Select Checkbox    (${Channel_Checkbox})[5]
     sleep  3
     Click Element    ${Filter_Apply}
     sleep  3
     sleep  5
     Select Checkbox    (${Variants_checkbox})[2]
     sleep  5
     Click Button    ${Mapping_button}
     sleep  5
     Input Text    ${Mapping_Product_Name}    Mapped_Three_Variants
     sleep   5
     Input Text    ${Mapped_quanity}   13123
     sleep  5
     Click Element    ${select_Radio_Button_New}
     sleep  5
     Input Text       ${Create_New_SKU}   SKU-RTU-ERT-A13
     sleep   5
     Click Button   ${Map and save}
     sleep  5

Delete the one variant in the mapping
     Click Element    ${Channel_filter}
     sleep  3
     Select Checkbox    (${Channel_Checkbox})[3]      # to select the channel-bay as one of the channel
     sleep  2
     Click Element    ${Filter_Apply}
     Sleep  3
     Select Checkbox    (${Variants_checkbox})[4]      # to select one of the variant , should be unampped
     sleep  2
     #Checkbox Should Be Selected    ${Variants_checkbox}
     #sleep  5
     Click Element    ${Channel_filter}
     sleep  5
     Unselect Checkbox  (${Channel_Checkbox})[3]
     sleep  5
     Select Checkbox    (${Channel_Checkbox})[4]
     sleep  5
     Click Element    ${Filter_Apply}
     sleep   3
     Select Checkbox    (${Variants_checkbox})[4]
     sleep  5
     Click Element    ${Channel_filter}
     sleep  5
     Unselect Checkbox  (${Channel_Checkbox})[4]
     sleep  5
     Select Checkbox    (${Channel_Checkbox})[5]
     sleep  5
     Click Element      ${Filter_Apply}
     sleep   3
     Select Checkbox    (${Variants_checkbox})[4]
     sleep  5
     Click Button    ${Mapping_button}
     sleep  5
     Click Button    ${Remove_Variant}
     sleep  5
     Click Button    ${Cancel}


Verify unmapp the variants
     Click Element   ${Channel_filter}
     sleep  3
     Select Checkbox   (${Channel_Checkbox})[3]
     sleep  3
     Select Checkbox    (${Channel_Checkbox})[4]
     sleep  3
     Click Element    ${Filter_Apply}
     sleep  3
     Select Checkbox   (${Variants_checkbox})[3]
     sleep  3
     Click Element    (${Select_element})[1]
     sleep  3
     Click Element    ${Unmapp_Variant}
     sleep  3
     Page Should Contain    Product was unmapped successfully
     sleep   3



create bulk order 
      #Click Element    ${Inventory}
      #sleep  3
      Click Element    ${Variants}
      sleep  5
      Select Checkbox    ${Variants_checkbox}
      sleep   5
      Click Element   ${Bulk_Create_order}
      sleep  5
      Click Element    ${Cancel}
      sleep  5
      
create bulk Purchase order
      #Click Element    ${Inventory}
      sleep   5
      Click Element    ${Variants}
      sleep  5
      Click Element    ${Channel_filter}
      sleep  2
      Select Checkbox    ${Channel_Checkbox} [3]
      sleep  3
      Click Element    (${Bulk_Checkbox})[11]
      sleep  3
      Click Element    ${Bulk_Create_Purchase_order}
      sleep  5
      Input Text    (${QUANTITY})[1]   100
      sleep  5
      Input Text    ${Search_Vendor_Input}  Dense pvt ltd
      Sleep    5
      Click Element    ${Vendor_Search_click}
      sleep   5
      Click Element   ${Save}
      sleep  5

Check Variant filter element
     #Click Element    ${Inventory}
     #sleep  5
     Click Element    ${Variants}
     Sleep    5
     Channel Filter selecetion
     Sleep    5
     Click Element  ${Variants_Low_stock}
     Sleep      5
     Click Element    ${Variants_OutOf_Stock}
     Sleep  5
     Click Element    ${Variants_inactive}
     sleep  5




#Customer
Verify the Create Customer flow-Shipping address & Billing addess are same
    Click Element    ${Customers}
    Sleep     5
    Click Element    ${Add_Customer}
    sleep  5
    sleep  2
    Input Text    ${first_name}  ${first_name_val}
    Input Text    ${last_name}   ${last_name_val}
    Input Text    ${email}       ${email_val}
    Input Text    ${phone_number}  ${phone_number_val}
    Input Text    ${company_name}   ${company_name_val}
    Input Text    ${address_line_1}  ${address_line_1_val}
    Input Text    ${address_line_2}  ${address_line_2_val}
    Input Text  ${country}   ${country_val}
    Input Text    ${shipping_zip}  ${shipping_zip_val}
    Input Text   ${city}   ${city_val}
    Input Text    ${state}  ${state_val}
    Select Checkbox  ${select_check_box}
    Input Text    ${customer_notes_customer}    ${customer_notes_val}
    #Input Text    ${customer_tags}   ${customer_tags_val}
    #Click Element  //*[text()="Cancel"]
    Click Element   ${Save}

Verify the Create Customer flow-Shipping address not same as Billing addess
    Click Element    ${Customers}
    Sleep     5
    Click Element    ${Add_Customer}
    sleep  3
    Input Text    ${first_name}  ${first_name_val}
    Input Text    ${last_name}   ${last_name_val}
    Input Text    ${email}       ${email_val}
    Input Text    ${phone_number}  ${phone_number_val}
    Input Text    ${company_name}   ${company_name_val}
    Input Text    ${address_line_1}  ${address_line_1_val}
    Input Text    ${address_line_2}  ${address_line_2_val}
    Input Text    ${country}   ${country_val}
    Input Text    ${shipping_zip}  ${shipping_zip_val}
    Input Text    ${city}   ${city_val}
    Input Text    ${state}  ${state_val}
    Input Text    ${Billing_address_line1}  ${Billing_address_line1_txt}
    Input Text    ${Billing_address_line2}  ${Billing_address_line2_txt}
    Input Text    ${Billing_Country}   ${Billing_Country_txt}
    Input Text    ${Billing_State}   ${Billing_State_txt}
    Input Text    ${Billing_Pincode}  ${Billing_Pincode_txt}
    Input Text    ${Billing_City}   ${Billing_City_txt}
    Input Text    ${customer_notes_customer}    ${customer_notes_val}
    Click Element  ${Save}
    Sleep    5

Verify Customer create flow with invalid data
    Click Element    ${Customers}
    Sleep     5
    Click Element    ${Add_Customer}
    sleep  5
    Input Text  ${first_name}  456$34%#$
    sleep  2
    Input Text  ${last_name}  $34ertyry&
    sleep  2
    Input Text  ${email}      $rt#Ert@gmail
    sleep  2

    Input Text  ${phone_number}   ABCDEFGH123
    Input Text  ${company_name}  $%^&!@#@#$3456
    sleep  2
    Input Text  ${address_line_1}  123 rtsdf$%^&^
    sleep  2
    Input Text  ${address_line_2}  $@&%$$$
    sleep  2
    Input Text  ${country}  $#&^@&
    sleep  2
    Input Text  ${shipping_zip}  ACVF123
    sleep  2
    Input Text  ${city}  $#&%@$$
    sleep  2
    Input Text  ${state}  $@%&%#
    Sleep    2
    Input Text    ${Billing_address_line1}    123 rtsdf$%^&^
    Sleep    2
    Input Text    ${Billing_address_line2}   123 rtsdf$%^&^
    Sleep    2
    Input Text    ${Billing_Country}     $#&^@&
    sleep  2
   Input Text   ${Billing_State}   ABCDF$%
   Sleep    2
   Input Text    ${Billing_City}       $%^&78
   sleep   2
   Input Text    ${Billing_Pincode}  $#$%^&
   sleep  2


 Verify Customer Search functionality
    Click Element    ${Customers}
     sleep  5
     Input Text     ${Search}    ramesh
     sleep  5
     Page Should Contain    Ramesh shyam
     sleep  5
     Clear Element Text    ${Search}
     Sleep   5
     Input Text    ${Search}    aktestlabs@gmail.com
     Sleep    5
     Clear Element Text  ${Search}
     Sleep    5
     Input Text    ${Search}  Bengaluru
     Sleep    5
     Clear Element Text     ${Search}
     Sleep    5
     Input Text  ${Search}   67677745####
     Sleep    5
     Page Should Contain    No Customer available
     sleep  5


#Verify the Sorting Functonality
         sleep  5
         Click Element    ${Sorting_Customer_Name}
         sleep  5
         Click Element    ${Sorting_Customer_Name}
         Log    Sorting on Names
         sleep  5
         Click Element    ${Sorting_Total_orders}
         Log    Sorting on orders count
         sleep  5
         Click Element    ${Sorting_Total_Spent}
         Log    Sorting on amount spent
         sleep  5
         Click Element    ${Sorting_last_order_date}
         Log   Sorting on Last order date
         sleep  5

         Click Element     ${Sorting_first_order_date}
         Log  Sorting on First order date
         sleep  5

         Click Element    ${Sorting_Created_at}
         Log   Sorting on created at
         sleep  5

Verify the Edit page with search
         Click Element    ${Customers}
         sleep   5
         Input Text    ${Search}  ${Search_Customer_name_txt}
         Sleep    5
         Click Element    ${Customer_edit_name}
         Sleep  5
         Click Element    ${Edit}
         sleep  5
         Input Text    ${customer_notes_customer}     ${customer_notes_val}
         sleep  5
         Click Element    ${Save}
         Sleep   3
         Page Should Contain    successfully updated
         sleep  3


#Return
Verify the Create Return
    Click Element    ${Return}
    Sleep    5
    Click Element    ${Create_Return}
    Sleep    5
    Input Text    ${Return_Search_orderInput}     ${Return_order_input_Value}
    Sleep    5
    Click Element    ${Return_order_select}
    sleep  5
    Input Text    (${Qty TO Return})[1]   2
    sleep  3
    #Input text     (${Qty To Return})[2]  2
    #Sleep    5
    Select From List By Index    (${Return_reason})[1]  1
    sleep  5
    #Select From List By Index    (${Return_reason})[2]  2
    #Sleep    5
    Click Element    ${Save}
    sleep  5

Verify the filter in Return & Exchange
   sleep  5
   Click Element    ${Return_Filter_Refund_status}
   sleep  5
   Select Checkbox   (${Refund_Status_Filter_Options}) [2]
   Sleep    5
   Unselect Checkbox    (${Refund_Status_Filter_Options}) [2]
   sleep  5
   Select Checkbox    (${Refund_Status_Filter_Options}) [3]
   Sleep    5
   Unselect Checkbox    (${Refund_Status_Filter_Options}) [3]
   Sleep    5
   Select Checkbox    (${Refund_Status_Filter_Options}) [4]
   sleep  5
   Unselect Checkbox    (${Refund_Status_Filter_Options}) [4]
   sleep  5
   Click Element    (${Return_Filter_Return_Status})
   sleep   5
   Select Checkbox  (${Return_Status_Filter_Options}) [2]
   sleep  5
   Unselect Checkbox   (${Return_Status_Filter_Options}) [2]
   Sleep   5
   Select Checkbox    (${Return_Status_Filter_Options}) [3]
   sleep  5
   Unselect Checkbox   (${Return_Status_Filter_Options}) [3]
   sleep  5
   Select Checkbox    (${Return_Status_Filter_Options}) [4]
   sleep  5
   Unselect Checkbox    (${Return_Status_Filter_Options}) [4]
   sleep  5

Verify Return Edit option
  Click Element    (${Return_Filter_Return_Status})
   sleep   5
   Select Checkbox  (${Return_Status_Filter_Options}) [1]
   sleep  5
   Input Text    ${Search}   ${Return_value}
   sleep  5
   Click Element    ${Return_order_value}
   sleep  5
   Click Element    ${Return_order_edit} 
   sleep  5
   Input Text    (${Qty TO Return})[1]   4
   sleep   3
   Click Element    ${Save}
   Sleep    5


Verify Return-Refund process
   Click Element    (${Return_Filter_Return_Status})
   sleep   5
   Select Checkbox  (${Return_Status_Filter_Options}) [1]
   sleep  5
   Input Text    ${Search}   ${Return_value}
   sleep  5
   Click Element    ${Return_order_value}
   sleep  5
   Click Element   ${Create_Refund}
   Sleep   5
   Wait Until Element Is Visible    ${Item_discardable_checkbox}    timeout=20s
   Select Checkbox    ${Item_discardable_checkbox}
   sleep  3
   Input Text    ${Resalable_Quantity}  3
   sleep  3
   Input Text    ${Discardable_Quantity}  1
   sleep  3
   Click Element    ${Edit}
   sleep   3
   Select From List By Index  ${Return_Payment_method}  2
   Sleep  3
   Click Element    ${Save_Payment_method}
   sleep  5
   Click Element    (${Create_Refund})[2]
   sleep  5
   Click Element    ${CONFIRM_OK}
   Sleep  5


Verify the daterange selection
    Click Element    ${DateRange}
    sleep  5
    Click Element    ${DateRange_Today}
    sleep  3
    Click Element    ${DateRange}
    sleep   3
    Click Element    ${DateRange_Last_7_Days}
    sleep  5
    Click Element    ${DateRange}
    sleep  5
    Click Element    ${DateRange_Last_30_Days}
    sleep  3
    Click Element    ${DateRange}
    sleep  3
    Click Element    ${DateRange_Yesterday}
    sleep  5
    Click Element    ${DateRange}
    sleep  3
    Click Element    ${DateRange_Last_Month}
    sleep  5
    Click Element    ${DateRange}
   sleep  3
    Click Element    ${DateRange_This_Month}
    sleep   5
    Click Element    ${DateRange}
    sleep  3
    Click Element    ${DateRange_Custom_Range}
    Sleep  3
    Click Element    ${CustomRange_Start_Date}
    sleep  3
    Click Element    ${DateRange_Custom_Range}
    sleep  3
    Click Element    ${CustomRange_End_date}
    Sleep  3
    #Click Element    ${CustomRange_Date}
    Click Button    ${CustomRange_Date_Apply}
    sleep  5


#Verify Return_Sorting functionality
      Click Element    ${Return_Id}
      sleep  5
      Click Element   ${Return_Order_id}
      sleep  5
      Click Element    ${Return_Customer_Name}
      Sleep    5
      Click Element    ${Return_Date}
      Sleep  5
      Click Element    ${Return_Refund_amount}
      sleep  5

 #Suppliers
 Verify the Create_Suplliers                                                                               
      Click Element    ${Suppliers}
      Sleep    5
      Click Element    ${Add_Supplier}
      sleep  3
      Input Text    ${Supplier_Company_Name}   ${Supplier_Company_Name_Value}
      sleep  1
      Input Text    ${Supplier_Email}   ${Supplier_Email_Valiue}
      sleep  1
      Input Text    ${Supplier_Contact_Name}    ${Supplier_Contact_Person_value}
      sleep  1
      Click Element    ${Supplier_Country_code}
      sleep  3
      Input Text    ${Supplier_Country_Search_input}   ${Supplier_Country_Search_in_value}
      sleep  3
      Click Element    ${Supplier_Country_click}
      sleep  3
      Input Text    ${Supplier_Contact_Number}  ${Supplier_Contact_Number_value}
      sleep  3
      Input Text   ${Supplier_City}       ${Supplier_City_Value}
      sleep  1
      Select From List By Label   ${Supplier_Payment_term}  Net 30
      sleep  1
      Input Text    ${Supplier_address_line_1}   ${Supplier_address_line_1_value}
      sleep  1
      Input Text   ${Supplier_address_line_2}  ${Supplier_address_line_2_value}
      sleep  1
      Input Text    ${Supplier_Country}    ${Supplier_Country_Value}
      Sleep  1
      Input Text    ${Supplier_State}    ${Supplier_State_Value}
      Sleep  2
      Input Text    ${Supplier_Zip}    ${Supplier_Zip_Value}
      Sleep  3
      Click Element    ${Save}
      Sleep  3

Verify Creation of Supplier with Invalid data
      Click Element    ${Suppliers}
      Sleep    5
      Click Element    ${Add_Supplier}
      sleep  3
      Input Text    ${Supplier_Company_Name}   %^&$$$#^&&*(908099]
      sleep  1
      Input Text    ${Supplier_Email}  Tejas#.com
      sleep  1
      Input Text    ${Supplier_Contact_Name}   787878787
      sleep  1
      Click Element    ${Supplier_Country_code}
      sleep  3
      Input Text    ${Supplier_Country_Search_input}   ${Supplier_Country_Search_in_value}
      sleep  3
      Click Element    ${Supplier_Country_click}
      sleep  3
      Input Text    ${Supplier_Contact_Number}  erdertesdet#@$#
      sleep  3
      Input Text   ${Supplier_City}      67676#@$%^&
      sleep  1
      Select From List By Label   ${Supplier_Payment_term}  Net 15
      sleep  1
      Input Text    ${Supplier_address_line_1}   2324343555#$%^
      sleep  1
      Input Text   ${Supplier_address_line_2}  34343$#$$$$$$$$
      sleep  1
      Input Text    ${Supplier_Country}    565656565#$%%%
      Sleep  1
      Input Text    ${Supplier_State}   "STR#$%$^898"
      Sleep  2
      Input Text    ${Supplier_Zip}    *$#$#$%%%%"
      Sleep  3
      Click Element    ${Save}
      Sleep  3

 Verify Edit the Suppliers
       Click Element    ${Suppliers}
       Sleep  3
       Input Text    ${Search}  ${Supplier_Search_input}
       sleep  3
       Click Element    ${Supplier_Edit_SupplierName}
       Sleep  3
       Click Element    ${Edit}
       Sleep   3
       Select From List By Label    ${Supplier_Payment_term}  Net 15
       sleep  3
       #Click Element   ${Save}
       Click Element    ${Cancel}
       Sleep  3
       Click Element    ${Stay_Alert}
       sleep  3
       Click Element    ${Cancel}
       sleep  3
       Click Element    ${Leave_Alert}
       sleep  3



 Verify the Payment term filter functionality
        Click Element    ${Supplier_Filter_Payment_Term}
        sleep  3
        Select Checkbox    (${Supplier_Filter_options})[1]
        sleep  2
        Click Element    ${Filter_Apply}
        sleep  3
        Click Element    ${Supplier_Filter_Payment_Term}
        sleep  3
        Click Element    ${Filter_ClearAll}
        sleep  3
        Click Element    ${Supplier_Filter_Payment_Term}
        sleep  3
        Select Checkbox    (${Supplier_Filter_options})[2]
        sleep  2
        Click Element    ${Filter_Apply}
        sleep  3
        Click Element    ${Supplier_Filter_Payment_Term}
        sleep  3
        Click Element    ${Filter_ClearAll}
        sleep  3
        Click Element    ${Supplier_Filter_Payment_Term}
        sleep  3
        Select Checkbox    (${Supplier_Filter_options})[3]
        sleep  3
        Click Element    ${Filter_Apply}
        sleep  3
        Click Element    ${Supplier_Filter_Payment_Term}
        sleep  3
        Click Element    ${Filter_ClearAll}
        sleep  3
        Click Element    ${Supplier_Filter_Payment_Term}
        sleep  3
        Select Checkbox    (${Supplier_Filter_options})[4]
        sleep  3
        Click Element    ${Filter_Apply}
        sleep  3
        Click Element    ${Supplier_Filter_Payment_Term}
        sleep  3
        Click Element    ${Filter_ClearAll}
        sleep  3
        

        FOR    ${counter}    IN RANGE   5  9   1
            Log    ${counter}
            Click Element    ${Supplier_Filter_Country}
            Sleep  3
            Select Checkbox  (${Supplier_Filter_options})[${counter}]
            sleep  3
            Click Element    (${Filter_Apply})[2]
            sleep  5
            Click Element    ${Supplier_Filter_Country}
            sleep  3
            Click Element    (${Filter_ClearAll})[2]
            sleep  3
        END




Verify Supplier Search functionality
       Input Text    ${Search}    Pashupathinath Pvt ltd
       sleep  3
       Clear Element Text    ${Search}
       sleep  3
       Input Text    ${Search}    Krushna
       Sleep  3
       Clear Element Text    ${Search}
       Sleep  3
       Input Text    ${Search}    nayana@nes.com
       Sleep  3
       Clear Element Text    ${Search}
       sleep  3
       Input Text    ${Search}    +91 87878709687
       Sleep  3


Verify Supplier Bulk actions & Sorting
     Select Checkbox    (${Supplier_Bulk_Select_box})[1]
     sleep  5
     Click Element    ${Delete}
     sleep  3
     Click Element    ${Confirm_Bulk_Delete}
     sleep  3
     Click Element   ${Supplier_Sort_Company_Name}
     sleep  3
     Click Element    ${Supplier_Sort_Contact_Name}
     sleep  3


Verify Creation of PO from Suppliers
   Input Text    ${Search}    ${Supplier_Search_input}
   Sleep  5
   Click Element    ${Supplier_Edit_SupplierName}
   Sleep  3
   #Verify Creation of Purchase_orders
   #sleep  3
   Click Element    ${Create_Purchase_Order}
   Sleep  3
   Input Text    ${Select_Product_name}   ${Product_name_text}
   sleep  3
   Click Element    ${Selectproduct}
   sleep  3
   Select From List By Label    ${Supplier_Payment_term}  Net 15
   sleep  3
   Input Text    ${Expected_Delivery_Date}    ${Expected_Delivery_Date_Value}
   Sleep  3
   Click Element    ${Save}


#Purchase order

Verify Creation of Purchase_orders
      Click Element    ${Create_Purchase_Order}
      Sleep  3
      Input Text  ${Supplier_Name}  ${Supplier_Search_input}
      sleep  3
      Click Element    (${Select_Vendor_list})[1]
      Input Text    ${Select_Product_name}   ${Product_name_text}
      sleep  3
      Click Element    ${Selectproduct}
      sleep  3
      Input Text   (${Quantity}) [1]   10
      sleep   3
      Select From List By Label    ${Supplier_Payment_term}  Net 30
      sleep  3
      Input Text    ${Expected_Delivery_Date}    ${Expected_Delivery_Date_Value}
      Sleep  3
      Click Element    ${Save}

Verify Edit Purchase_orders
      Click Element    ${Purchase_orders}
      sleep  5
      Input Text    ${Search}   ${PO_Search_Input}
      sleep  5
      Click Element   ${PO_Edit_orderId}
      sleep  3
      Click Element    ${Edit}
      sleep  3
      Select From List By Label    ${Supplier_Payment_term}  Net 15
      sleep   3
      Click Element    ${Save}
      sleep  3

Verify Purchase order received flow
     Click Element    ${PO_Filter_Status}
     Sleep  3
     Select Checkbox  (${PO_Status_Options})[1]
     Sleep   3
     Click Element    (${Filter_Apply})[2]
     Sleep    3
     #Input Text     ${Search}   ${Supplier_Search_input}
     sleep  3
     Click Element    (${Select_element})[1]
     sleep  3
     Click Element    (${Mark_Received_Items})[1]
     sleep  3
     Input Text    ${Received_Quantities}   2
     sleep  3
     Click Element    ${Save_as_Received}
     sleep  3
     Click Element    ${View_History}
     sleep  3
     Click Element    (${Close_Alert})[3]
     Sleep    3
     Click Element    (${Mark_as_closed})[1]
     sleep  3
     Click Element    ${Generate_invoice_PO}
     sleep  3
     #Click Element   ${Download_pdf}
     Click Element    ${Cancel}
     sleep  3





Verify the Purchase_order_filters
#Status filter
        FOR    ${counter}    IN RANGE   1  7   1
            Log    ${counter}
            Click Element    ${PO_Filter_Status}
            Sleep  3
            Select Checkbox  (${PO_Status_Options})[${counter}]
            sleep  3
            Click Element    (${Filter_Apply})[2]
            sleep  5
            Click Element    ${PO_Filter_Status}
            sleep  3
            Click Element    (${Filter_ClearAll})[2]
            sleep  3
        END
   #Supplier filter
    FOR    ${counter}    IN RANGE    1    6   1

          Click Element    ${PO_Filter_Supplier}
          Sleep  3
          Select Checkbox    (${PO_Supplier_Names})[${counter}]
          sleep  3
          Click Element    (${Filter_Apply})[1]
          Sleep   5
          Click Element    ${PO_Filter_Supplier}
          sleep  3
          Click Element    (${Filter_ClearAll})[1]
          sleep  3
     END


    FOR    ${counter}    IN RANGE    7    16    1
           Log    Selecting Supplier ${counter}

    # Open the dropdown
           Click Element    ${PO_Filter_Supplier}
           Sleep    1

    # Focus on the scrollable container
           Press Keys    xpath=//div[@id="supplier"]/ul    ARROW_DOWN
           Sleep    0.5

    # Move to the required checkbox using ARROW_DOWN
           ${steps}=    Evaluate    ${counter} - 1
           FOR    ${i}    IN RANGE    ${steps}
                 Press Keys    None    ARROW_DOWN
                 Sleep    0.3
           END

    # Select the checkbox
          Select Checkbox    (${PO_Supplier_Names})[${counter}]
          Sleep    0.5
          Unselect Checkbox   (${PO_Supplier_Names})[1]
          sleep  1
    # Apply filter
          Click Element    (${Filter_Apply})[1]
          Sleep    5

    # Reopen the dropdown for the next item
          Click Element    ${PO_Filter_Supplier}
          Sleep    1

    # Clear all filters
          Click Element    (${Filter_ClearAll})[1]
          Sleep    1

    END


Verify the Create Purchase order with invalid data
      Click Element    ${Create_Purchase_Order}
      Sleep  3
      Input Text  ${Supplier_Name}    "     "
      sleep  3
      #Click Element    (${Select_Vendor_list})[1]
      Input Text    ${Select_Product_name}   "     "
      sleep  3
      #Click Element    ${Selectproduct}
      #sleep  3
      #Select From List By Label    ${Supplier_Payment_term}  Net 30
      sleep  3
      Input Text    ${Expected_Delivery_Date}   "  "
      Sleep  3
      Click Element    ${Save}


Verify the Purchase order with multiple variant

      Click Element    ${Create_Purchase_Order}
      Sleep  3
      Input Text  ${Supplier_Name}  ${Supplier_Search_input}
      sleep  3
      Click Element    (${Select_Vendor_list})[1]
      Input Text    ${Select_Product_name}   view
      sleep  3
      Click Element    ${Go_To _Product_view}
      sleep   3
      Input Text    ${Search}   ${Multiple_Variant_Search_value}
      sleep  3
      Select Checkbox   ${SelectAll_Check_box_Multiple_Variant}
      sleep  3
      Click Element    ${Add_Multiple_Variant_Product_Button}
      sleep  3
      Input Text    (${Multiple_Variant_Quantity})[3]  ${Multiple_Variant_Quantity_Value}
      Sleep  3
      Click Element   ${Proceed_button}
      sleep  3
      Select From List By Label    ${Supplier_Payment_term}  Net 30
      sleep  3
      Input Text    ${Expected_Delivery_Date}    ${Expected_Delivery_Date_Value}
      Sleep  3
      Click Element    ${Save}


#----------------------------------------------------Sorting of the all the modules----------------------------

Verify Sorting in Purchase order
#  Click Element   ${Sorting_PO_ID}
#  sleep  3
#  Click Element   ${Sorting_PO_ID}
#  sleep  3
#  Click Element    ${Sorting_PO_Supplier}
#  Sleep  3
#  Click Element    ${Sorting_PO_Supplier}
#  Sleep  3
#  Click Element    ${Sorting_PO_Total_amount}
#  Sleep  3
#  Click Element    ${Sorting_PO_Total_amount}
#  Sleep  3
#  Click Element    ${Sorting_PO_Status}
#  Sleep   3
#  Click Element    ${Sorting_PO_Status}
#  Sleep   3
#  Click Element    ${Sorting_PO_Delivery_Date}
#  Sleep  3
#  Click Element    ${Sorting_PO_Delivery_Date}
#  Sleep  3
#  Click Element    ${Sorting_PO_Created_Date}
#  Sleep  3
#  Click Element    ${Sorting_PO_Created_Date}
#  Sleep  3
  Log    passed
 
Verify Name Column Sorting Ascending
 # Click the Supplier header twice to get ascending order
     Click Element   ${Sorting_PO_Supplier}
     sleep  3
    Wait Until Element Is Visible    xpath=//span[normalize-space(.)='Supplier']    timeout=10s


# Capture all cell values under Supplier column
    ${supplier_cells}=    Get WebElements    xpath=//table//tbody//tr/td[3]
    ${supplier_list}=    Create List
     FOR    ${cell}    IN    @{supplier_cells}
             ${text}=    Get Text    ${cell}
           Append To List    ${supplier_list}    ${text}
     END
     Log Many    ${supplier_list}

# Numeric sort: convert to int, sort ascending, convert back to str
     ${expected_list}=    Evaluate    [str(x) for x in sorted([(x) for x in ${supplier_list}])]
     Log Many    ${expected_list}
     Should Be Equal    ${supplier_list}    ${expected_list}

# Verify the list is sorted numerically ascending
     Should Be Equal    ${supplier_list}    ${expected_list}
#----------------------------------------------------------------------------------------
# sorting on ID Check

# Click the Supplier header twice to get ascending order
     Click Element   ${Sorting_PO_ID}
     sleep  3
     Click Element   ${Sorting_PO_ID}
     sleep  3
     Wait Until Element Is Visible    xpath=//span[normalize-space(.)='Id']    timeout=10s

# Capture all cell values under Supplier column
    ${supplier_cells}=    Get WebElements    xpath=//table//tbody//tr/td[2]
    ${supplier_list}=    Create List
     FOR    ${cell}    IN    @{supplier_cells}
             ${text}=    Get Text    ${cell}
           Append To List    ${supplier_list}    ${text}
     END
     Log Many    ${supplier_list}

# Numeric sort: convert to int, sort ascending, convert back to str
     ${expected_list}=    Evaluate    [str(x) for x in sorted([int(x) for x in ${supplier_list}])]
     Log Many    ${expected_list}
     Should Be Equal    ${supplier_list}    ${expected_list}

# Verify the list is sorted numerically ascending
     Should Be Equal    ${supplier_list}    ${expected_list}


#-------------------------------------------------------------------------
 #sorting on Total amount check
     # Click the header twice to ensure ascending sort
     Click Element   ${Sorting_PO_Total_amount}
     sleep  3
     Click Element   ${Sorting_PO_Total_amount}
     sleep  3
    # Capture all amount cell values (adjust column index as needed)
    ${amount_cells}=    Get WebElements    xpath=//table//tbody//tr/td[4]
    ${amount_list}=    Create List

    FOR    ${cell}    IN    @{amount_cells}
        ${text}=    Get Text    ${cell}
        ${text}=    Evaluate    '''${text}'''.strip()
        Append To List    ${amount_list}    ${text}
    END

    Log    Raw Amount List: ${amount_list}

    # Extract numeric part only: remove anything except digits and decimal point
    ${numeric_list}=    Evaluate    [float(re.sub(r'[^0-9.]', '', x)) for x in ${amount_list}]    re
    ${sorted_list}=     Evaluate    sorted(${numeric_list})

    # Format back to strings with 2 decimal places
    ${expected_list}=   Evaluate    ['{:.2f}'.format(x) for x in ${sorted_list}]
    ${actual_formatted}=  Evaluate    ['{:.2f}'.format(x) for x in ${numeric_list}]

    Log    Formatted Actual List: ${actual_formatted}
    Log    Expected Sorted List: ${expected_list}

    Should Be Equal As Strings    ${actual_formatted}    ${expected_list}


#------------------------------------------------------------------------------
#sorting on STATUS
    # Click the Supplier header twice to get ascending order
     Click Element   ${Sorting_PO_Status}
     sleep  3
     Click Element   ${Sorting_PO_Status}
     sleep  3
    #Wait Until Element Is Visible    xpath=//span[normalize-space(.)='Supplier']    timeout=10s

# Capture all cell values under Supplier column
    ${supplier_cells}=    Get WebElements    xpath=//table//tbody//tr/td[5]
    ${supplier_list}=    Create List
     FOR    ${cell}    IN    @{supplier_cells}
             ${text}=    Get Text    ${cell}
           Append To List    ${supplier_list}    ${text}
     END
     Log Many    ${supplier_list}

# Numeric sort: convert to int, sort ascending, convert back to str
     ${expected_list}=    Evaluate    [str(x) for x in sorted([(x) for x in ${supplier_list}])]
     Log Many    ${expected_list}
     Should Be Equal    ${supplier_list}    ${expected_list}

# Verify the list is sorted numerically ascending
     Should Be Equal    ${supplier_list}    ${expected_list}

#---------------------------------------------------------------------------------------------------
#Sorting on Delivery date
     # Click twice to sort ascending
    # Capture date values (update td[6] to actual date column index)
    Click Element    ${Sorting_PO_Delivery_Date}
    Sleep    1s
    Click Element    ${Sorting_PO_Delivery_Date}
    Sleep    2s
    Click Element    ${Sorting_PO_Delivery_Date}
    Sleep    2s

    # Extract date values from column (adjust td[6] if needed)
    ${date_cells}=    Get WebElements    xpath=//table//tbody//tr/td[6]
    ${date_list}=     Create List

    FOR    ${cell}    IN    @{date_cells}
        ${text}=    Get Text    ${cell}
        ${text}=    Evaluate    '''${text}'''.strip()
        Append To List    ${date_list}    ${text}
    END

    Log    Actual Date List: ${date_list}

    # Convert to datetime (blanks as None)
    ${parsed_list}=    Evaluate
    ...    [datetime.datetime.strptime(x, "%B %d, %Y") if x else None for x in ${date_list}]
    ...    modules=datetime

    # Sort by date descending, keeping blanks last
    ${sorted_parsed}=  Evaluate
    ...    sorted(${parsed_list}, key=lambda x: (x is None, x), reverse=True)
    ...    modules=datetime

    # Convert back to string list
    ${expected_list}=  Evaluate
    ...    [x.strftime("%B %d, %Y") if x else '' for x in ${sorted_parsed}]
    ...    modules=datetime

    Log    Expected Sorted Date List: ${expected_list}

    Should Be Equal As Strings    ${date_list}    ${expected_list}

#--------------------------------------------------------------------------------------
#Sorting Created at

    #Sorting Created at

     Click Element   ${Sorting_PO_Created_Date}
     sleep  3
     Click Element   ${Sorting_PO_Created_Date}
     sleep  3
     Click Element   ${Sorting_PO_Created_Date}
     sleep  3
    #Wait Until Element Is Visible    xpath=//span[normalize-space(.)='Supplier']    timeout=10s

# Capture all cell values under Supplier column
    ${date_cells}=    Get WebElements    xpath=//table//tbody//tr/td[7]
    ${date_list}=     Create List

    FOR    ${cell}    IN    @{date_cells}
        ${text}=    Get Text    ${cell}
        ${text}=    Evaluate    '''${text}'''.strip()
        Append To List    ${date_list}    ${text}
    END

    Log    Actual Date List: ${date_list}

    # Correct format: "30/06/2025 04:21 PM"
    ${parsed_list}=    Evaluate
    ...    [datetime.datetime.strptime(x, "%d/%m/%Y %I:%M %p") if x else None for x in ${date_list}]
    ...    modules=datetime

    ${sorted_parsed}=  Evaluate
    ...    sorted(${parsed_list}, key=lambda x: (x is None, x))
    ...    modules=datetime

    ${expected_list}=  Evaluate
    ...    [x.strftime("%d/%m/%Y %I:%M %p") if x else '' for x in ${sorted_parsed}]
    ...    modules=datetime

    Log    Expected Sorted Date List: ${expected_list}

    Should Be Equal As Strings    ${date_list}    ${expected_list}
#---------------------------------------------------------------------------------------------------------------------------

#Supplier Sorting

Verify the Sorting in Supplier
# sorting on the Comapny Name
     # Click the Supplier header twice to get ascending order
     Click Element   ${Supplier_Sort_Company_Name}
     sleep  3
     #Click Element   ${Supplier_Sort_Company_Name}
     sleep  3
     #Click Element   ${Supplier_Sort_Company_Name}
     sleep  3

# Capture all cell values under Supplier column
    ${Variant_cells}=    Get WebElements    xpath=//table//tbody//tr/td[2]
    ${Variant_list}=    Create List
     FOR    ${cell}    IN    @{Variant_cells}
             ${text}=    Get Text    ${cell}
           Append To List    ${Variant_list}    ${text}
     END
     Log Many    ${Variant_list}

# Numeric sort: convert to int, sort ascending, convert back to str
     ${expected_list}=    Evaluate    [str(x) for x in sorted([(x) for x in ${Variant_list}])]
     Log Many    ${expected_list}
     Should Be Equal    ${Variant_list}    ${expected_list}

# Verify the list is sorted numerically ascending
     Should Be Equal    ${Variant_list}    ${expected_list}

#-----------------------------------------------------------------------------------------------------------------------

# Sorting in Contact Name
   Click Element   ${Supplier_Sort_Contact_Name}
     sleep  3
     Click Element   ${Supplier_Sort_Contact_Name}
     sleep  3
     #Click Element   ${Supplier_Sort_Company_Name}
     sleep  3

# Capture all cell values under Supplier column
    ${Variant_cells}=    Get WebElements    xpath=//table//tbody//tr/td[3]
    ${Variant_list}=    Create List
     FOR    ${cell}    IN    @{Variant_cells}
             ${text}=    Get Text    ${cell}
           Append To List    ${Variant_list}    ${text}
     END
     Log Many    ${Variant_list}

# Numeric sort: convert to int, sort ascending, convert back to str
     ${expected_list}=    Evaluate    [str(x) for x in sorted([(x) for x in ${Variant_list}])]
     Log Many    ${expected_list}
     Should Be Equal    ${Variant_list}    ${expected_list}

# Verify the list is sorted numerically ascending
     Should Be Equal    ${Variant_list}    ${expected_list}


#-----------------------------------------------------------------------------------------------------------------------

#  Return Sorting
Verify Return_Sorting functionality
# Sorting on Return Id
   # Click the  header twice to get ascending order
     Click Element   ${Return_Id}
     sleep  3
     #Click Element   ${Return_Id}
     sleep  3
     #Click Element    ${Return_Id}
     sleep  3
     #Wait Until Element Is Visible    xpath=//span[normalize-space(.)='Id']    timeout=10s

# Capture all cell values under Supplier column
    ${actual_cells}=    Get WebElements    xpath=//table//tbody//tr/td[2]
    ${actual_list}=    Create List
    FOR    ${cell}    IN    @{actual_cells}
           ${text}=    Get Text    ${cell}
          Append To List    ${actual_list}    ${text}
    END
    Log Many    ${actual_list}

# Numeric sort: convert to int, sort ascending, convert back to str
    ${expected_list}=    Evaluate    [str(x) for x in sorted([str(x) for x in ${actual_list}])]
     Log Many    ${expected_list}
     Should Be Equal    ${actual_list}    ${expected_list}

# Verify the list is sorted numerically ascending
    Should Be Equal    ${actual_list}    ${expected_list}

#-----------------------------------------------------------------------------------------------------------------------
#  Sorting on Order Id
     Click Element   ${Return_Order_id}
     sleep  3
     Click Element   ${Return_Order_id}
     sleep  3

     #Wait Until Element Is Visible    xpath=//span[normalize-space(.)='Id']    timeout=10s

# Capture all cell values under  column
    ${actual_cells}=    Get WebElements    xpath=//table//tbody//tr/td[3]
    ${actual_list}=    Create List
    FOR    ${cell}    IN    @{actual_cells}
           ${text}=    Get Text    ${cell}
          Append To List    ${actual_list}    ${text}
    END
    Log Many    ${actual_list}

# String sort: convert to str, sort ascending
    ${expected_list}=    Evaluate    [str(x) for x in sorted([str(x) for x in ${actual_list}])]
     Log Many    ${expected_list}
     Should Be Equal    ${actual_list}    ${expected_list}

# Verify the list is sorted numerically ascending
    Should Be Equal    ${actual_list}    ${expected_list}
#-----------------------------------------------------------------------------------------------------------------------

#Sorting on Customer Name
     # Click the  header twice to get ascending order
    Click Element   ${Return_Customer_Name}
    sleep  3
    Click Element   ${Return_Customer_Name}
    sleep  3
    ${actual_cells}=    Get WebElements    xpath=//table//tbody//tr/td[4]
    ${actual_list}=    Create List
    FOR    ${cell}    IN    @{actual_cells}
           ${text}=    Get Text    ${cell}
          Append To List    ${actual_list}    ${text}
    END
    Log Many    ${actual_list}

# String sort: convert to str, sort ascending
    ${expected_list}=    Evaluate    [str(x) for x in sorted([str(x) for x in ${actual_list}])]
     Log Many    ${expected_list}
     Should Be Equal    ${actual_list}    ${expected_list}

# Verify the list is sorted numerically ascending
    Should Be Equal    ${actual_list}    ${expected_list}
#-----------------------------------------------------------------------------------------------------------------------
#Sorting on Return Date
     Click Element   ${Return_Date}
     sleep  3
     Click Element   ${Return_Date}
     sleep  3

     #Wait Until Element Is Visible    xpath=//span[normalize-space(.)='Id']    timeout=10s

    ${date_cells}=    Get WebElements    xpath=//table//tbody//tr/td[5]
    ${date_list}=     Create List

    FOR    ${cell}    IN    @{date_cells}
        ${text}=    Get Text    ${cell}
        ${text}=    Evaluate    '''${text}'''.strip()
        Append To List    ${date_list}    ${text}
    END

    Log    Actual Date List: ${date_list}

    # Correct format: "30/06/2025 04:21 PM"
    ${parsed_list}=    Evaluate
    ...    [datetime.datetime.strptime(x, "%d/%m/%Y %I:%M %p") if x else None for x in ${date_list}]
    ...    modules=datetime

    ${sorted_parsed}=  Evaluate
    ...    sorted(${parsed_list}, key=lambda x: (x is None, x))
    ...    modules=datetime

    ${expected_list}=  Evaluate
    ...    [x.strftime("%d/%m/%Y %I:%M %p") if x else '' for x in ${sorted_parsed}]
    ...    modules=datetime

    Log    Expected Sorted Date List: ${expected_list}
    Should Be Equal As Strings    ${date_list}    ${expected_list}
#-----------------------------------------------------------------------------------------------------------------------

#Sorting on Refund Status
    Click Element   ${Return_Refund_amount}
    sleep  3
    Click Element   ${Return_Refund_amount}
    sleep  3
    ${amount_cells}=    Get WebElements    xpath=//table//tbody//tr/td[8]
    ${amount_list}=    Create List

    FOR    ${cell}    IN    @{amount_cells}
        ${text}=    Get Text    ${cell}
        ${text}=    Evaluate    '''${text}'''.strip()
        Append To List    ${amount_list}    ${text}
    END

    Log    Raw Amount List: ${amount_list}

    # Extract numeric part only: remove anything except digits and decimal point
    ${numeric_list}=    Evaluate    [float(re.sub(r'[^0-9.]', '', x)) for x in ${amount_list}]    re
    ${sorted_list}=     Evaluate    sorted(${numeric_list})

    # Format back to strings with 2 decimal places
    ${expected_list}=   Evaluate    ['{:.2f}'.format(x) for x in ${sorted_list}]
    ${actual_formatted}=  Evaluate    ['{:.2f}'.format(x) for x in ${numeric_list}]

    Log    Formatted Actual List: ${actual_formatted}
    Log    Expected Sorted List: ${expected_list}

    Should Be Equal As Strings    ${actual_formatted}    ${expected_list}
#-----------------------------------------------------------------------------------------------------------------------

# Sorting In Customer module
Verify the Sorting Functonality-Customers
#Sorting in Name column
    Click Element    ${Sorting_Customer_Name}
    Sleep    3
    #Click Element    ${Sorting_Customer_Name}
    Sleep    3
    ${actual_cells}=    Get WebElements    xpath=//table//tbody//tr/td[2]
    ${actual_list}=    Create List
    FOR    ${cell}    IN    @{actual_cells}
           ${text}=    Get Text    ${cell}
          Append To List    ${actual_list}    ${text}
    END
    Log Many    ${actual_list}

# String sort: convert to str, sort ascending
    ${expected_list}=    Evaluate    [str(x) for x in sorted([str(x) for x in ${actual_list}])]
    Log Many    ${expected_list}
    #Should Be Equal    ${actual_list}    ${expected_list}

# Verify the list is sorted numerically ascending
    Should Be Equal    ${actual_list}    ${expected_list}


#-----------------------------------------------------------------------------------------------------------------------
#Sorting in Total Orders column
  Click Element    ${Sorting_Total_orders}
  Sleep    2
  Click Element    ${Sorting_Total_orders}
  Sleep  2
  ${Actual_cells} =   Get WebElements    xpath=//table//tbody//tr/td[8] 
  ${Actual_list} =  Create List
  FOR    ${element}    IN    @{Actual_cells}
         ${text}=   Get Text    ${element}
         Append To List    ${Actual_list}  ${text}
      #Log    ${element}

  END
  Log  ${Actual_list}

  ${Expected_list} =   Evaluate    [str(a) for a in sorted ([int(a) for a in ${Actual_list}])]
  Log  ${Expected_list}

  Should Be Equal    ${Actual_list}   ${Expected_list}

#-----------------------------------------------------------------------------------------------------------------------

#Sorting in Amount Sent
  Click Element    ${Sorting_Total_Spent}
  Sleep    2
  Click Element    ${Sorting_Total_Spent}
  Sleep  2
  
  ${amount_cells}=    Get WebElements    xpath=//table//tbody//tr/td[9]
    ${amount_list}=    Create List

    FOR    ${cell}    IN    @{amount_cells}
        ${text}=    Get Text    ${cell}
        ${text}=    Evaluate    '''${text}'''.strip()
        Append To List    ${amount_list}    ${text}
    END

    Log    Raw Amount List: ${amount_list}

    # Extract numeric part only: remove anything except digits and decimal point
    ${numeric_list}=    Evaluate    [float(re.sub(r'[^0-9.]', '', x)) for x in ${amount_list}]    re
    ${sorted_list}=     Evaluate    sorted(${numeric_list})

    # Format back to strings with 2 decimal places
    ${expected_list}=   Evaluate    ['{:.2f}'.format(x) for x in ${sorted_list}]
    ${actual_formatted}=  Evaluate    ['{:.2f}'.format(x) for x in ${numeric_list}]

    Log    Formatted Actual List: ${actual_formatted}
    Log    Expected Sorted List: ${expected_list}

    Should Be Equal As Strings    ${actual_formatted}    ${expected_list}

#-----------------------------------------------------------------------------------------------------------------------
#Sorting in Last order date

#*** Test Cases ***
#Verify Mixed Format Dates Sorted Ascending

    Log To Console    --- Starting Date Sorting Test ---



     Click Element    ${Sorting_last_order_date}
     Sleep    2s
     #Click Element    ${Sorting_last_order_date}
     #Sleep    2s

     ${date_cells}=    Get WebElements    xpath=//table//tbody//tr/td[10]
     ${raw_date_strings}=     Create List
     FOR    ${cell}    IN    @{date_cells}
           ${text}=    Get Text    ${cell}
           ${cleaned_text}=    Evaluate    '''${text}'''.strip()
           Append To List    ${raw_date_strings}    ${cleaned_text}
     END

# Step 1: Parse strings to datetime objects
     ${parsed_list}=    Parse Dates Robustly    ${raw_date_strings}

# Step 2: Sort dates ascending
     ${sorted_parsed_list}=    Sort Dates    ${parsed_list}    reverse=${False}

# Step 3: Format back to string format (MM/DD/YYYY)
     ${expected_sorted_strings}=    Format Dates    ${sorted_parsed_list}    %m/%d/%Y %I:%M %p

# Final Verification
     Should Be Equal    ${raw_date_strings}    ${expected_sorted_strings}




    #-------------------------------------------------------------------------------------
#-----------------------------------------------------------------------------------------------------------------------
     #Sorting on "First order date"

     Click Element   ${Sorting_first_order_date}
     sleep  3
     Click Element   ${Sorting_first_order_date}
     sleep  3

     #Wait Until Element Is Visible    xpath=//span[normalize-space(.)='Id']    timeout=10s

        ${date_cells}=    Get WebElements    xpath=//table//tbody//tr/td[11]
        ${date_list}=     Create List

        FOR    ${cell}    IN    @{date_cells}
            ${text}=    Get Text    ${cell}
            ${text}=    Evaluate    '''${text}'''.strip()
            Append To List    ${date_list}    ${text}
        END

        Log    Actual Date List: ${date_list}

        # Correct format: "30/06/2025 04:21 PM"
        ${parsed_list}=    Evaluate
        ...    [datetime.datetime.strptime(x, "%d/%m/%Y %I:%M %p") if x else None for x in ${date_list}]
        ...    modules=datetime

        ${sorted_parsed}=  Evaluate
        ...    sorted(${parsed_list}, key=lambda x: (x is None, x))
        ...    modules=datetime

        ${expected_list}=  Evaluate
        ...    [x.strftime("%d/%m/%Y %I:%M %p") if x else '' for x in ${sorted_parsed}]
        ...    modules=datetime

        Log    Expected Sorted Date List: ${expected_list}
        Should Be Equal As Strings    ${date_list}    ${expected_list}

    #-----------------------------------------------------------------------------------------------------------------------

#Sorting on  "Created on"

     Click Element   ${Sorting_Created_at}
     sleep  3
     Click Element   ${Sorting_Created_at}
     sleep  3

     #Wait Until Element Is Visible    xpath=//span[normalize-space(.)='Id']    timeout=10s

    ${date_cells}=    Get WebElements    xpath=//table//tbody//tr/td[12]
    ${date_list}=     Create List

    FOR    ${cell}    IN    @{date_cells}
        ${text}=    Get Text    ${cell}
        ${text}=    Evaluate    '''${text}'''.strip()
        Append To List    ${date_list}    ${text}
    END

    Log    Actual Date List: ${date_list}

    # Correct format: "30/06/2025 04:21 PM"
    ${parsed_list}=    Evaluate
    ...    [datetime.datetime.strptime(x, "%d/%m/%Y %I:%M %p") if x else None for x in ${date_list}]
    ...    modules=datetime

    ${sorted_parsed}=  Evaluate
    ...    sorted(${parsed_list}, key=lambda x: (x is None, x))
    ...    modules=datetime

    ${expected_list}=  Evaluate
    ...    [x.strftime("%d/%m/%Y %I:%M %p") if x else '' for x in ${sorted_parsed}]
    ...    modules=datetime

    Log    Expected Sorted Date List: ${expected_list}
    Should Be Equal As Strings    ${date_list}    ${expected_list}

#-----------------------------------------------------------------------------------------------------------------------

#Sorting in Variants
Verify sorting Functionality-Variants
  #Sorting on Title
   Click Element    ${Sorting_Variants_Title}
   Sleep    3
   Click Element    ${Sorting_Variants_Title}
   Sleep    3

   ${actual_cells}=    Get WebElements    xpath=//table//tbody//tr/td[2]
   ${actual_list}=     Create List
   FOR    ${cell}    IN    @{actual_cells}
          ${text}=    Get Text    ${cell}
         Append To List    ${actual_list}    ${text}
   END
   Log Many    ${actual_list}

   Set Test Variable    ${ACTUAL_LIST}    ${actual_list}

   ${expected_list}=    Evaluate
       ...    sorted(__variables__['ACTUAL_LIST'], key=lambda x: (x.rsplit(' ', 2)[0], int(x.rsplit(' ', 2)[1])))

   Log Many    ${expected_list}
   Should Be Equal    ${actual_list}    ${expected_list}





#-----------------------------------------------------------------------------------------------------------------------

   # Sorting on the sku

      Click Element    ${Sorting_Variants_SKU}
      Sleep    3
      Click Element    ${Sorting_Variants_SKU}
      Sleep    3

     # Will Not going to compare the SKU , as it  consist of , # " ", numbers  etc.

     #Sorting on the Created on
      Click Element    ${Sorting_Variants_Created_on}
      sleep  3  
      Click Element    ${Sorting_Variants_Created_on}
      Sleep    3

    #Sorting on the Updated on 
        Click Element    ${Sorting_Variants_Updated_on}
        sleep  3
        Click Element    ${Sorting_Variants_Updated_on}
        sleep  3

#-----------------------------------------------------------------------------------------------------------------------
Verify Sorting Functionality-Orders
  # Sorting  On  Sales Orders
     Click Element    ${Sorting_Orders_Customer_Name}
     Sleep  3
     Click Element    ${Sorting_Orders_Customer_Name}
     Sleep  3
     Click Element    ${Sorting_Orders_Total_amount}
     Sleep  3
     Click Element    ${Sorting_Orders_Total_amount}
     Sleep  3
     Click Element    ${Sorting_Orders_Destination}
     Sleep  3
     Click Element    ${Sorting_Orders_Destination}
     Sleep  3
     Click Element    ${Sorting_Orders_OrderDate}
     sleep  3
     Click Element    ${Sorting_Orders_OrderDate}
     sleep  3

#-----------------------------------------------------------------------------------------------------------------------

#Sign-Up flow

Sign Up With Valid Data
    Wait Until Page Contains Element    ${Create_Your_Account}
    Click Element   ${Create_Your_Account}
    Wait Until Page Contains Element    ${Welcome_Msg}
    Wait Until Page Contains Element    ${Create_Account}
    Wait Until Page Contains Element    ${Email_Address}
    Wait Until Page Contains Element    ${Email_Input_Textbox}
    Click Element   ${Email_Input_Textbox}
    Input Text      ${Email_Input_Textbox}      ${Email_sign_up}

    Wait Until Page Contains Element    ${User_name_signup}
    Click Element   ${User_name_Input}
    Input Text      ${User_name_Input}          ${User_sign_up}

    Wait Until Page Contains Element    ${Password_sign_up}
    Wait Until Page Contains Element    ${Password_Textbox}
    Click Element    ${Password_Textbox}
    Input Text      ${Password_Textbox}         ${Pwd_Sign_up}

    Wait Until Page Contains Element    ${Eye_icon}
    Wait Until Page Contains Element    ${Pwd_Val1}
    Wait Until Page Contains Element    ${Pwd_Val2}
    Wait Until Page Contains Element    ${Pwd_Val3}
    Wait Until Page Contains Element    ${Pwd_Val4}
    Wait Until Page Contains Element    ${Pwd_Val5}

    Wait Until Page Contains Element    ${Confirm_pwd}
    Click Element   ${Confirm_pwd_textbox}
    Input Text      ${Confirm_pwd_textbox}      ${Pwd_Sign_up}

    Wait Until Page Contains Element    ${Checkbox_Terms}
    Select Checkbox   ${Checkbox_Terms}

    Wait Until Page Contains Element    ${Create_act_Sign_up}
    Click Element   ${Create_act_Sign_up}

    Log To Console    Merchant Created Successfully
#-------------------------------------------------------------------------------




#####---- Updated negative test cases for all modules  ------------------------


Verify the Order_Invalid_data-1
     Input Text   ${SearchCustomer_name}   " "
     sleep  3
    # Click Element    ${Selectcustomer}
     sleep  3
     Clear Element Text    ${SearchCustomer_name}
     sleep  3
     Input Text    ${Searchproductname}   bag
     sleep  3
     Click Element    ${Selectproduct}
     sleep  3
     Clear Element Text    ${Searchproductname}
     sleep  3
     Input Text    (${QUANTITY}) [1]   5
     #sleep  3
     Clear Element Text    ${QUANTITY}
     #Input Text    ${Discount}  5
     sleep   3
     Clear Element Text   ${Discount}
     sleep  3
     Select From List By Index    ${Discount_type}   1
    # Select From List By Value    ${Discount_type}   percentage
     sleep  5


     Input Text    ${Customer_notes}      New customer
     sleep  3

     Click Element    ${Generate_invoice}
     sleep  3


Verify the Order_Invalid_data-2
     Input Text   ${SearchCustomer_name}   ${Customer_name_text}
     sleep  3
     Click Element    ${Selectcustomer}
     sleep  3
     #Clear Element Text    ${SearchCustomer_name}
     #sleep  3
     Input Text    ${Searchproductname}   bag
     sleep  3
     Click Element    ${Selectproduct}
     sleep  3
     Clear Element Text    ${Searchproductname}
     sleep  3
     Input Text    (${QUANTITY}) [1]   5
     #sleep  3
     Clear Element Text    ${QUANTITY}
     #Input Text    ${Discount}  5
     sleep   3
     Clear Element Text   ${Discount}
     sleep  3
     Select From List By Index    ${Discount_type}   1
    # Select From List By Value    ${Discount_type}   percentage
     sleep  5


     Input Text    ${Customer_notes}      New customer
     sleep  3
     #Click Element    {Save}
     #sleep  5
     Click Element    ${Generate_invoice}
     sleep  5
     Page Should Contain    Discount cannot be empty
     Page Should Contain    Enter whole number
     #Click Element    (${Proceed_button})[3]
     #sleep  5
#----------------------------------------------------Bulk actions-------------------------------------------------------------------

Verify Purchase order Bulk actions
    Select Checkbox    (${Bulk_Select_Check_box})[2]
    sleep  3
    Click Element    ${Bulk_actions_Delete}
    sleep   3
    Click Element    ${Confirm_Bulk_Delete}
    Sleep    3


Verify Supplier Bulk actions
    Select Checkbox    (${Bulk_Select_Check_box})[2]
    sleep  3
    Click Element    ${Bulk_actions_Delete}
    sleep   3
    Click Element    ${Confirm_Bulk_Delete}
    Sleep    3

Verify Return bulk actions
     Click Element   ${Return_Filter_Return_Status}
     sleep  3
     Select Checkbox  (${Return_Status_Filter_Options}) [1]
     sleep  5
     Click Element    (${Filter_Apply}) [2]
     sleep  3
     Select Checkbox    (${Bulk_Select_Check_box})[1]
     sleep  3
     Click Element    ${Bulk_Cancel}
     Sleep  3
     Click Element    ${Confirm_Cancel}
     sleep   3
     Select Checkbox  (${Return_Status_Filter_Options}) []
     sleep  5
     Click Element    (${Filter_Apply}) [2]
     sleep  2 
     Click Element    ${Bulk_actions_Delete}
     Sleep  3
     Click Element    ${Confirm_Bulk_Delete}
     sleep  3


Verify Bulk action in Customer
   Click Element   ${Bulk_Checkbox}
   sleep  2
   Click Element    ${Delete}
   sleep  2
   Click Element    ${Confirm_Bulk_Delete}
   sleep  2



Verify Bulk action in Sales Orders
      Click Element    ${Payment_Status}
      sleep  5
      Select Checkbox    (${Channel_Checkbox})[7]
      sleep  5
      Click Element    (${Filter_Apply})[2]
      sleep  3
      Click Element    ${Fulfillment_Status}
      sleep  5
      Select Checkbox    (${Channel_Checkbox})[12]
      sleep  5
      Click Element    (${Filter_Apply})[3]
      sleep  3
     Select Checkbox    (${Bulk_Checkbox})[1]
     sleep  3
     Verify the Mark as paid 
     sleep  3
     Select Checkbox    (${Bulk_Checkbox})[1]
     sleep  3
     Verify the Mark as Fulfilled
     sleep  3




Verify the Mark as paid 
  Click Element    ${Mark_as_Paid}
  sleep  3
  Select From List By Value  ${Payment_method}  Card
  sleep  3
  Click Element    ${Submit}
  Sleep  5

Verify the Mark as Fulfilled
   Click Element    ${Mark_as_Fulfilled}
   sleep  3
   Click Element    ${Confirm_Fulfillment}
   sleep  3






























































