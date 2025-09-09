** Settings ***
Library  SeleniumLibrary

*** Variables ***
#${URL}            https://channelbay.estoreautomate.com
#${URL}           https://channelbay2.estoreautomate.com
#${URL}            https://app.channelbay.io
${URL}           https://prodtest.channelbay.io/
${BROWSER}        chrome    #options=add_argument(--headless)
#${LOGIN_EMAIL}    merchant12@gmail.com
#${PASSWORD}       123456
${LOGIN_EMAIL}    akshaytestlabs@gmail.com
${PASSWORD}       Shreerama@06
#${LOGIN_EMAIL}    merchant12@gmail.com
#${PASSWORD}       Test@1234
${LOGIN_EMAIL}    sreenijaprodtesttest15@gmail.com
${PASSWORD}       Sree123*

${UserName}           //*[@id="merchant_login"]
${Paswrd_Element}     //*[@id="merchant_password"]
${Login}              //input[@name="commit"]
${Logout}             //*[text()="Logout"]

${Pinbar}            //*[@title="Pin Sidebar"]
${Dashboard_home}   //div[contains(@class, "header__label hidden-mobile")]
${Orders}           //img[@alt="orders"]
${Inventory}        //*[text()="Inventory"]
${Products}         //*[@title="Products"]
${Variants}         //*[@title="Variants"]
${Customers}        //*[@title="Customers"]
${Return}           //*[@title="Returns"]
${Suppliers}        //*[@title="Suppliers"]
${Purchase_orders}  //img[@alt="purchase orders"]
${Reports}          //*[@title="Reports"]
${Integrations}     //*[@title="Integrations"]
${Settings}         //*[@title="Settings"]
${SalesIQ_close_popup}  //*[@id="zs-tip-close"]
${SalesIQ_chat}         //*[@class="siqico-chat zsiq-chat-icn"]

${Save}                  //*[@value="Save"]
${Create_order}          //*[text()="Create Order"]
${SearchCustomer_name}    //*[@id="searchCustomerInput"]
${Searchproductname}      //*[@id="searchProduct"]
${Customer_notes}         //*[@id="order_customer_note"]


${Selectcustomer}         (//*[@class="customer-list-item"])[1]
${Selectproduct}          (//*[@class="product-list-item "])[1]
${Customer_name_text}       Akash
${Product_name_text}        bag

${Procuct_multiple_select}   //a[@id='product_view']
${Quantity}             (//*[@class="quantity-input input__text--small mr-3"])
${Multivariant_quantity}   (//*[@class="quantity-input input__text--small mr-3"])[2]
${Discount}             //*[@class="discount-input"]
${Discount_type}        //*[@class="discount-type"]
${Order_Create_Cancel}   (//*[text()="Cancel"])[1]
${Generate_invoice}     //*[@value="Generate Invoice"]
${Alert_proceed}        (//*[text()="Proceed"])[2]
${Alert_cancel}         (//*[text()="Cancel"])[3]
${Download_pdf}         //*[text()="Download PDF"]

${Cancel_create}        (//*[text()="Cancel"])[1]
${Cancel_Attention}     (//*[text()="Cancel"])[3]
${Cancel_Generate_invoice}  (//a[text()="Cancel"])
${Procuct_multiple_Variants}   (//*[@id="product_view"])
${Multi_variant_checkbox}   //*[@id="selectAllCheckbox"]

${Add_multiple_product}   //*[@class="btn btn--secondary btn--floating"]
${Multiple_Discount_value}     (//input[@class="discount-input"])[22]
${Multiple_Discount_type}   //*[@class="form-control discount-type"]

${Proceed_button}           //*[contains(text(),'Proceed')]

${Channel_filter}          //*[@data-tab="channel"]
${Channel_Checkbox}        (//input[@type="checkbox"])

${Payment_Status}          //*[@data-tab="payment status"]
${Fulfillment_Status}      //*[@data-tab="fulfillment status"]
${Bulk_Mark_as Incative}   //*[contains(text(),"Mark as Inactive")]
${TABLE}                   xpath=//*[@class="table"]
#${NEXT_BUTTON}      (//img[@alt="login"])[2]
${NEXT_BUTTON}      (//div[contains(@class, 'hovered-85')])[3]
${PREV_BUTTON}      (//div[contains(@class, 'hovered-85')])[2]
#${PREV_BUTTON}       xpath=//img[@class='mr-1']
${NUMBER_OF_PAGES}   11 # Set this to the number of pages you want to iterate through

${NEXT_BUTTON_LST}   xpath=(//div[contains(@class, 'hovered-85')])[4]
${PREV_BUTTON_FST}   xpath=(//div[contains(@class, 'hovered-85')])[1]
${ROW_PER_PAGE}      xpath= //*[@id="per_page"]
${Search}            xpath= //*[@id="query"]
${Edit}              xpath= //*[@alt="Edit"] 
${Sorting_Orders_Customer_Name}      //*[@data-column="customer_name"]
${Sorting_Orders_Total_amount}       //*[@data-column="current_total_price"]
${Sorting_Orders_Destination}        //*[@data-column="destination"]
${Sorting_Orders_OrderDate}               //*[@data-column="created_at"]



${More_actions}          xpath=//*[text()="More actions"]
${Cancel_order}          xapth=//*[text()="Cancel order"]
${Send_Invoice}          xpath=//*[text()="Send Invoice"]
${Duplicate_order}        xpath=//*[text()="Duplicate Order"]
${Mark_as_Paid}           xpath=//*[text()="Mark as Paid"]
${Mark_as_Fulfilled}       xpath=//*[text()="Mark as Fulfilled"]
${Cancel}                  xpath=//*[text()="Cancel"]
${Delete}                  xpath=//*[text()="Delete"]
${Delete_alert}            xpath=//*[text()="Yes, delete them!"]
${Send_Invoice}            xpath =//*[contains(text(),'Send Invoice')]
${Record_Payment}          xpath=//*[contains(text(),'Record Payment')]
${Payment_method}          xpath=//*[@id="paymentForm"]
#${Select_payment_method}   xpath=//*[@value="Select a payment method"]
${Submit}                  xpath=//button[contains(text(),'Submit')]
${Cancel}                  xpath=//*[contains(text(),'Cancel')]

${Sort_Create_date}        xpath=//*[@data-column="created_at"]
${Sort_Total_amount}       xpath=//*[@data-column="current_total_price"]
${Sort_Customer_Name}      xpath=//*[@data-column="customer_name"]
${Sort_Destination}        xpath=//*[@data-column="destination"]

${TIMEOUT}             20
@{VARIANT}        small  orange_da    Metallic
@{ATTRIBUTES}      size   color   type

#Products & Variants

${PRODUCTS_IMG}                   //img[@alt="products"]
#${XPATH_ADD_IMG}                 //img[@alt="add"]
${Add_Product_Button}             //img[@alt="add"]
${PRODUCT_TITLE}                  //input[@id='product_title']
${PRODUCT_DESC}                   //textarea[@id='product_description']
${PRODUCT_WEIGHT}                 //*[@id="product_weight"]
${PRODUCT_CATEGORY}               //input[@id="product_category-ts-control"]
${ADD_BUTTON}                     //div/div/div/div/div/div[text()="Add "]
${PRODUCT_TAGS}                   //*[@id="product_tags-ts-control"]
${VENDOR_INPUT}                   //input[@id ="product_vendor_id-selectized"]
${VENDOR_OPTION}                  //*[@data-value="${Supplier_value}"]
${Supplier_value}                  7
${MULTI_VARIANTS_CHECKBOX}        //input[@id='product-variants']
${CONFIRM_BUTTON}                 //button[contains(text(),'Proceed')]
${ATTRIBUTE_NAME_1}               (//*[contains(@id, '_name') and contains(@id, 'product_product_attributes_attributes_')])[1]
${ATTRIBUTE_NAME_2}               (//*[contains(@id, '_name') and contains(@id, 'product_product_attributes_attributes_')])[2]
${ATTRIBUTE_NAME_3}               (//*[contains(@id, '_name') and contains(@id, 'product_product_attributes_attributes_')])[3]
${VARIANT_11}                     (//*[contains(@id, 'product_product_attributes_attributes_') and contains(@id, '_values-selectized')])[1]
${VARIANT_21}                     (//*[contains(@id, 'product_product_attributes_attributes_') and contains(@id, '_values-selectized')])[2]
${VARIANT_31}                     (//*[contains(@id, 'product_product_attributes_attributes_') and contains(@id, '_values-selectized')])[3]
${Select_all}                      //*[@id="select-all"]
${Bulk_Select_Check_box}           //*[@class="select-checkbox"]
${DateRange}                       //*[@id="daterange"]

${Sorting_Variants_Title}          //*[@data-column="title"]
${Sorting_Variants_SKU}            //*[@data-column="sku"]
${Sorting_Variants_Created_on}     //*[@data-column="created_at"]
${Sorting_Variants_Updated_on}      //*[@data-column="updated_at"]


${REMOVE_ATTRIBUTE_ICON}         //*[@class="remove_icon"]
${QUANTITY_INPUT_11}            //input[@id='product_variants_attributes_0_inventory_items_attributes_0_quantity']
${COST_PRICE_11}                //input[@id='product_variants_attributes_0_cost_price']
${SELLING_PRICE_11}             //input[@id='product_variants_attributes_0_selling_price']
${BARCODE_11}                   //*[@id="product_variants_attributes_0_barcode"]
${THRESHOLD_QUANTITY_11}        //input[@id="product_variants_attributes_0_threshold_quantity"]
${ACTIVE_VARIANT_CHECKBOX_11}   //*[@id="product_variants_attributes_0_is_active"]
${QUANTITY_INPUT_12}            //*[@id="product_variants_attributes_1_inventory_items_attributes_0_quantity"]
${THRESHOLD_QUANTITY_12}        //*[@id="product_variants_attributes_1_threshold_quantity"]
${SELLING_PRICE_12}             //*[@id="product_variants_attributes_1_cost_price"]
${COST_PRICE_12}                //*[@id="product_variants_attributes_1_selling_price"]
${BARCODE_12}                   //*[@id="product_variants_attributes_1_barcode"]
${ACTIVE_VARIANT_CHECKBOX_12}   //*[@id="product_variants_attributes_1_is_active"]
${QUANTITY_INPUT_13}            //*[@id="product_variants_attributes_2_inventory_items_attributes_0_quantity"]
${COST_PRICE_13}                //*[@id="product_variants_attributes_2_cost_price"]
${SELLING_PRICE_13}             //*[@id="product_variants_attributes_2_selling_price"]
${THRESHOLD_QUANTITY_13}        //*[@id="product_variants_attributes_2_threshold_quantity"]
${BARCODE_13}                   //*[@id="product_variants_attributes_2_barcode"]
${ACTIVE_VARIANT_CHECKBOX_13}   //*[@id="product_variants_attributes_2_is_active"]
${Supplier_Details}              //*[contains(text(), "${Supplier_text}")]
${Supplier_text}                 Natesh Solutions
${ADD_MORE_ATTRIBUTE}           //*[contains(text(),'Add more attribute')]
${Remove_Variant_Options}     (//*[@title="Remove"])
${SUBMIT_BUTTON}              //input[@name='commit']
${Single_SKU}               xpath=//*[@id="product_variants_attributes_0_sku"]
${Next_onboard}             xpath=//*[text()="Next"]
${Back_onboard}             xpath=//*[text()="Back"]
${Finish_onboard}           xpath=//*[text()="Finish"]
${Close_onboard}            xpath=//button[@class="shepherd-cancel-icon"]
${Confirm_Close_onboard}    xpath=//button[contains(text(),"OK")]
#${Stay}                     xpath=//*[text()="stay"]
#${Leave}                    xpath =//*[text()="Leave"]
${Cancel_PopUp}             xpath= //button[@class="swal2-cancel swal2-styled"]
${Lowstock}                 xpath=//*[text()="Low Stock"]
${OutofStock}               xpath=//*[text()="Out of Stock"]
${Inactive}                 xpath=//*[text()="Inactive"]
${Sort_Title}               xapth= //*[@data-column="title"]
${Sort_Update_date}         xpath=//*[@data-column="updated_at"]
${Category}                 xpath=//*[@data-tab="category"]
${Supplier}                 xpath=//*[@data-tab="supplier"]
${Variants_checkbox}        (//*[@class="select-checkbox"])
${Mapping_button}            //*[@data-actions-target="mapButton"]
${Mapping_Product_Name}      //*[@data-mapping-target="productName"]
${Mapped_quanity}            //*[@data-mapping-target="inventory"]
${Create_New_SKU}            //*[@data-mapping-target="skuInput"]
${select_Radio_Button_New}   xpath=//input[@type='radio' and @value='new']
${select_Radio_Button_Used}   xpath=//input[@type='radio' and @value='existing']
${Map and save}               xpath=//button[contains(text(),'Map & Save')]
${Remove_Variant}             xpath=//*[alt="Remove Product"]
${Bulk_actions_Delete}        //*[contains(text(),'Delete')]
${Bulk_Create_order}          xpath=//*[contains(text(),'Create Order')]
${Bulk_Create_Purchase_order}  xpath=//*[contains(text(),'Create Purchase Order')]
${Variants_Select_all}        xpath=//*[@id="select-all"]
${Bulk_Checkbox}              //*[@class="select-checkbox"]
${Vendor_Search_click}        (//*[@class="vendor-list-item"])[1]
${CONFIRM_OK}                  //*[contains(text(), "OK")]
${Confirm_Bulk_Delete}         //button[normalize-space()='Yes, delete them!']
${DateRange_Last_7_Days}      //div[@class='ranges']//li[contains(text(),'Last 7 Days')]
${DateRange_Yesterday}        //div[@class='ranges']//li[contains(text(),'Yesterday')]
${DateRange_Today}            //div[@class='ranges']//li[contains(text(),'Today')]
${DateRange_Last_30_Days}     //div[@class='ranges']//li[contains(text(),'Last 30 Days')]
${DateRange_This_Month}      //div[@class="ranges"]//li[contains(text(), 'This Month')]
${DateRange_Last_Month}      //div[@class="ranges"]//li[contains(text(), 'Last Month')]
${DateRange_Custom_Range}    //div[@class="ranges"]//li[contains(text(), 'Custom Range')]
#${CustomRange_Start_Date}    //*[@class="active start-date active end-date in-range available"]
${Start-date}           20
${End-date}             30
#${Range_value}         05/20/2025 - 06/16/2025
${CustomRange_Start_Date}      //td[text()="${Start-date}" and contains(@class,'available')]
${CustomRange_End_date}        //td[text()="${End-date}"  and contains(@class,"available")]
#${CustomRange_Date}            //*[contains(span,'${Range_value}')]
${CustomRange_Date_Apply}      //button[contains(text(),'Apply')]
#${JS_CLICK_EVENT}    var ev1 = new MouseEvent('mousedown', {bubbles: true}); arguments[0].dispatchEvent(ev1); var ev2 = new MouseEvent('mouseup', {bubbles: true}); arguments[0].dispatchEvent(ev2); arguments[0].click();

${Search_Vendor_Input}      //*[@id="searchVendorInput"]
${Variants_Low_stock}      xpath=//*[@data-filter="low"]
${Variants_OutOf_Stock}    xpath=//*[@data-filter="out"]
${Variants_inactive}       xpath=//*[@data-filter="inactive"]
${Unmapp_Variant}          xpath =//*[@data-unmap-title-value="Confirm Unmapping"]
${Confirm_Unmapping_Alert}  xpath =//*[contains(text(),'Yes, unmap it!')]

#customers
${Add_customer}            xpath=//*[contains(text(),'Add Customer')]
${first_name}                    //input[@id='first_name']
${last_name}                      //input[@id='last_name']
${email}                          //input[@id='email']
${phone_number}                   //input[@id='phone']
${company_name}                   //input[@id='company']
${address_line_1}                 //input[@id='address_line_1']
${address_line_2}                 //input[@id='address_line_2']
${country}                        //input[@id='country']
${shipping_zip}                  //input[@id='shipping_zip']
${city}                          //input[@id='city']
${state}                        //input[@id='state']
${select_check_box}             //input[@id='customer_same_as_shipping_address']
${Billing_address_line1}        //input[@id="billing_address_line_1"]
${Billing_address_line2}        //input[@id="billing_address_line_2"]
${Billing_Country}              //input[@id="billing_country"]
${Billing_State}                //input[@id="billing_state"]
${Billing_City}                 //input[@id="billing_city"]
${Billing_Pincode}              //input[@id="billing_zip"]


${customer_notes_customer}      //input[@id='customer_note']
#${customer_tags}               //input[@id="customer_tags-selectized"]
${Save}                        //*[@value="Save"]

${first_name_val}         Sujay
${last_name_val}          Ram
${email_val}              sujaykrushna@gmail.com
${phone_number_val}       8090674523
${company_name_val}       HKM Pvt Ltd
${address_line_1_val}     12-4
${address_line_2_val}     ABV Road
${country_val}            India
${shipping_zip_val}       560006
${city_val}               Bengaluru
${state_val}              Karnataka
${customer_notes_val}     New Customer
${customer_tags_val}      Electronics
${Billing_address_line1_txt}  No. 34, Shreekanakadhara flats
${Billing_address_line2_txt}  Sheshashayana Road
${Billing_Country_txt}        India
${Billing_City_txt}           Bengaluru
${Billing_State_txt}          Karnataka
${Billing_Pincode_txt}        560004
${Search_Customer_name_txt}   Vijay Krushna
${Customer_edit_name}        //*[text()="Vijay Krushna"]
${Sorting_Customer_Name}    //*[@data-column='full_name']

${Sorting_Total_orders}     //*[@data-column='orders_count']
${Sorting_Total_Spent}      //*[@data-column="total_spent"]
${Sorting_last_order_date}   //*[@data-column="last_order_date"]
${Sorting_first_order_date}   //*[@data-column="first_order_date"]
${Sorting_Created_at}         //*[@data-column="created_at"]

#Return
${Create_Return}                   xpath=//*[contains(text(),'Create Return')]
${Return_Search_orderInput}        xpath=//*[@id="searchOrderInput"]
${Return_order_input_Value}         70
${Qty TO Return}                   //*[@id="return_return_line_items_attributes_0_returned_quantity"]
${Return_reason}                   //*[@class="form-control quantity-input radius-sm bg-white js-return-reason"]
${Return_Filter_Refund_status}     //*[@data-tab="refund status"]
${Refund_Status_Filter_Options}    //*[@data-key="refund_status"]
${Return_Filter_Return_Status}     //*[@data-tab="return status"]
${Return_Status_Filter_Options}     //*[@data-key="return_status"]
${Return_order_select}              //*[@id="orders-list"]
${Return_order_edit}                 //*[@alt="Edit"]
${Return_order_value}                 //a[@data-turbo-stream='true']
${Return_value}                        70
${Create_Refund}                     //*[contains(text(),'Create Refund')]
${Item_discardable_checkbox}         //input[@class='select-checkbox' and following-sibling::*[contains(text(),'Item contains discardable items')]]
${Resalable_Quantity}               //input[starts-with(@id, 'return_return_line_items_attributes_') and contains(@id, 'quantity_received')]
${Discardable_Quantity}            //input[starts-with(@id, 'return_return_line_items_attributes_') and contains(@id, 'discarded_quantity')]
${Return_Payment_method}           //*[@id="paymentMethodSelect"]
${Save_Payment_method}             //*[contains(text(),'Save')]

${Return_Id}                      //*[@data-column="return_id"]
${Return_Order_id}                //*[@data-column="source_order_id"]
${Return_Customer_Name}           //*[@data-column="customer_details"]
${Return_Date}                    //*[@data-column="return_date"]
${Return_Refund_amount}           //*[@data-column="refund_amount"]


#Supplier
${Add_Supplier}                  //span[@class='visible-desktop ml-2']
${Supplier_Company_Name}         //*[@id="company_name"]
${Supplier_Email}                //*[@id="email"]
${Supplier_Contact_Name}          //*[@id="primary_contact_name"]
${Supplier_Contact_Number}        //*[@id="phone_office"]
${Supplier_Country_code}          //*[@class="iti__selected-country"]
${Supplier_Country_Search_input}   //*[@class="iti__search-input"]
${Supplier_Country_click}           //*[@class="iti__country iti__highlight"]
${Supplier_Payment_term}           //*[@id="payment_terms"]
${Supplier_address_line_1}         //*[@id="address_line_1"]
${Supplier_address_line_2}         //*[@id="address_line_2"]
${Supplier_Country}                //*[@id="country"]
${Supplier_Zip}                    //*[@id="shipping_zip"]
${Supplier_City}                   //*[@id="city"]
${Supplier_State}                   //*[@id="state"]
${Supplier_Edit_SupplierName}       (//*[@data-turbo-stream="true"])
${Leave_Alert}                             //*[contains(text(),'Leave')]
${Stay_Alert}                              //*[contains(text(),'Stay')]
${Supplier_Filter_Payment_Term}         //*[@data-tab="payment term"]
${Supplier_Filter_options}              //*[@class="list-item-checkbox"]
${Filter_Apply}                         //*[contains(text(),'Apply')]
${Filter_ClearAll}                      //*[contains(text(),'Clear All')]

${Supplier_Company_Name_Value}       Technoindia Pvt Ltd
${Supplier_Country_Search_in_value}  +91
${Supplier_Email_Valiue}             Rakesh@technoindia.com
${Supplier_Contact_Person_value}     Rakesh
${Supplier_Contact_Number_value}     7876654447
${Supplier_address_line_1_value}     1 Shambavi  flats
${Supplier_address_line_2_value}     Umamaheshavara temple road
${Supplier_Country_Value}            India
${Supplier_Zip_Value}                560008
${Supplier_City_Value}               Bengaluru
${Supplier_State_Value}              Karanataka
${Expected_Delivery_Date_Value}      15-08-2025
${Supplier_Search_input}            Technoindia Pvt Ltd  #Pashupathinath

${Supplier_Filter_Country}           //*[@data-tab="country"]
${Supplier_Filter_Country_options}    //*[@id="country"]
${Supplier_Bulk_Select_box}           //*[@class="select-checkbox"]
${Supplier_Sort_Company_Name}         //*[@data-column="company_name"]
${Supplier_Sort_Contact_Name}         //*[@data-column="primary_contact_name"]


#Purchase_orders
${Create_Purchase_Order}             //*[contains(text(),"Create PO")]
${Supplier_Name}                    //*[@id="searchVendorInput"]
${Select_Supplier_name}             //*[@class="vendor-list-item"]
${Select_Product_name}              //input[@id="searchProduct"]
${Expected_Delivery_Date}           //input[@id="expected_delivery"]
${Select_Vendor_list}               //a[@class="vendor-list-item"]
${Selectproduct}                    //a[@class="product-list-item"]
${Go_To _Product_view}              //a[@id="product_view"]
${SelectAll_Check_box_Multiple_Variant}  //input[@id="selectAllCheckbox"]
${Add_Multiple_Variant_Product_Button}  //button[@data-purchase-order-form-target="floatButton"]
${Multiple_Variant_Quantity}          //*[@class="quantity-input input__text--small mr-3"]
${Multiple_Variant_Quantity_Value}    100
${Multiple_Variant_Search_value}      resell
${PO_Search_Input}                    172
${PO_Edit_orderId}                    (//*[@data-turbo-stream="true"])
${PO_Filter_Status}                    //div[@data-tab="status"]
${PO_Status_Options}                   (//input[@data-key="status"])
${PO_Filter_Supplier}                  (//div[@data-tab="supplier"])
${PO_Supplier_Names}                   (//input[@data-key="supplier"])
${Select_element}                      (//*[@data-turbo-stream="true"])
${Mark_Received_Items}                //*[contains(text(), "Mark received Items")]
#${Received_Quantities}                //input[contains(@name, 'received_quantities')]  or //input[@type="number"]
${Received_Quantities}                 //input[contains(@name, 'received_quantities') or @type='number']
${Save_as_Received}                    //input[@value="Save as Received"]
${View_History}                        //button[contains(text(),"View History")]
${Close_Alert}                         //button[contains(text(),"Close")]
${Generate_invoice_PO}                 //a[contains(text(),"Generate Invoice")]
${Mark_as_closed}                     (//button[contains(text(),"Close PO")])

${Sorting_PO_ID}                     //*[@data-column="id"]
${Sorting_PO_Supplier}               //*[@data-column="vendor_name"]
${Sorting_PO_Total_amount}           //*[@data-column="total_price"]
${Sorting_PO_Status}                 //*[@data-column="status"]
${Sorting_PO_Delivery_Date}          //*[@data-column="expected_delivery_date"]
${Sorting_PO_Created_Date}           //*[@data-column="created_at"]



#SignUp Flow
${Create_Your_Account}    xpath://a[contains(text(),'Create your account')]
${Welcome_Msg}     xpath://h1[contains(text(),'Welcome to Channel Bay')]
${Create_Account}     xpath://div[contains(text(),'Create an account or')]
${Email_Address}     xpath://label[contains(text(),'Email Address')]
${Email_Input_Textbox}   xpath://input[@id='merchant_email']
${Email_error}      xpath://p[contains(text(),'Email cannot be blank.')]
${User_name_signup}     xpath://label[contains(text(),'Username')]
${User_name_Input}   xpath://input[@id='merchant_username']
${Username_error}    xpath://p[contains(text(),'Username cannot be blank')]
${Email_sign_up}      sanjay@gmail.com
${User_sign_up}     Sanjay_Roy
${Password_sign_up}      xpath://label[contains(text(),'Password') and @for='merchant_password']
${Confirm_pwd}     xpath://label[contains(text(),'Password') and @for='merchant_password_confirmation']
${Password_Textbox}      xpath://input[@id='merchant_password']
${Pwd_Sign_up}       Sanjay123*
${Eye_icon}      xpath://button[@data-action='password-visibility#toggle'][1]
${Confirm_pwd_textbox}   xpath://input[@id='merchant_password_confirmation']
${Checkbox_Terms}    xpath://input[@id='merchant_terms_of_service']
${Create_act_Sign_up}    xpath://div[@class='login-form__actions']//input[@value='Create Account']
${Pwd_Val1}      xpath://span[contains(text(),'• 8 character minimum')]
${Pwd_Val2}      xpath: //span[contains(text(),'• One lowercase character')]
${Pwd_Val3}      xpath://span[contains(text(),'• One uppercase character')]
${Pwd_Val4}      xpath: //span[contains(text(),'• One number')]
${Pwd_Val5}      xpath://span[contains(text(),'• One special character (@$!%*?&)')]


#DB Connection

#Staging1
${DB_API_MODULE}     psycopg2
${DB_HOST}           report-pundit-staging.cuhlgog5njf5.us-west-2.rds.amazonaws.com
${DB_NAME}           channel_bay
${DB_USER}           sreenija
${DB_PASSWORD}       u3W35#!]/5uy
${DB_PORT}           5432

#Prod
#${DB_API_MODULE}     psycopg2
#${DB_HOST}           channel-bay-production.cuhlgog5njf5.us-west-2.rds.amazonaws.com
#${DB_NAME}           channel_bay
#${DB_USER}           sreenija
#${DB_PASSWORD}       b987_88y_Hpu
#${DB_PORT}           5432

#Dashboard
${Dashboard}     xpath://div[contains(text(), 'Dashboard') and @class='header__label hidden-mobile']
${Overview_Card_Div}    xpath://div[@class='card top-values']
${Total_Sales}   xpath://div[contains(text(),'Total Sales')]
${Total_Orders}      xpath://div[contains(text(),'Total Orders')]
${Unit_Sold}     xpath://div[contains(text(),'Unit Sold')]
${Aov}   xpath://div[contains(text(),'AOV')]
${Inventory_Chart_Div}   xpath://div[@class='card inventory-chart-container']
${Current_Inventory}     xpath://div[contains(text(),'Current Inventory')]
${Total_Products}    xpath://span[contains(text(),'Total Products')]
${In_Stock}      xpath://div[contains(text(),'In Stock')]
${Low_Stock}     xpath://div[contains(text(),'Low Stock')]
${Out_of_Stock}      xpath://div[contains(text(),'Out of Stock')]
${Sales_Summary_div}     xpath://div[@class='card chart-data-container px-2']
${Store_Summary_div}    xpath://div[@class='card col_1']
${Store_Summary}     xpath://div[contains(text(),'Store summary')]
${Total_Orders_Chart}   xpath://span[contains(text(),'Total Orders')]
${Shopify}  xpath://div[contains(text(),'Shopify')]
${Amazon}   xpath://div[contains(text(),'Amazon')]
${ChannelBay}     xpath://div[contains(text(),'ChannelBay')]
${Top_Selling_Items}    xpath://div[contains(text(),'Top Selling Items')]
${No_Data_Found}    xpath://div[contains(text(),'No data found')]
${text_no_data}     xpath://div[@class='text-grey-900 text-sm font-regular mt-2']
${Item}     xpath://tr/th[contains(text(),'Item')]
${Total_Unit}   xpath: //tr/th[contains(text(),'Total Unit')]
${Total_sales_table}     xpath: //tr/th[contains(text(),'Total Sales')]
${date_picker}   xpath://input[@id='daterange']
${Close_Tour}    xpath://button[@class='shepherd-cancel-icon']
${Cancel_Tour}   xpath://button[contains(text(),'OK')]
${chat_text}     xpath://div[contains(text(),'We')]
${chat_div}    xpath://div[@id='zs-fl-tip']
${Bulk_Cancel}   //*[@alt="Cancel"]
${Confirm_Cancel}    //*[contains(text(), "Yes, cancel them!")]
${Confirm_Fulfillment}  //*[contains(text(),"Yes")]