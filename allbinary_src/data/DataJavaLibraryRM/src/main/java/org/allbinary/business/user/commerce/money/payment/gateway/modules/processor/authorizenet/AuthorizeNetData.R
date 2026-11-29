#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet

AuthorizeNetData.jclass <- JR.newClass("AuthorizeNetData", function() JObject.jclass, function() list(),
    list(), FALSE)
AuthorizeNetData.jcell_X_LOGIN <- NULL
AuthorizeNetData.jcell_X_TRAN_KEY <- NULL
AuthorizeNetData.jcell_X_VERSION <- NULL
AuthorizeNetData.jcell_X_TEST_REQUEST <- NULL
AuthorizeNetData.jcell_X_RELAY_RESPONSE <- NULL
AuthorizeNetData.jcell_X_DUPLICATE_WINDOW <- NULL
AuthorizeNetData.jcell_X_FIRST_NAME <- NULL
AuthorizeNetData.jcell_X_LAST_NAME <- NULL
AuthorizeNetData.jcell_X_COMPANY <- NULL
AuthorizeNetData.jcell_X_ADDRESS <- NULL
AuthorizeNetData.jcell_X_CITY <- NULL
AuthorizeNetData.jcell_X_STATE <- NULL
AuthorizeNetData.jcell_X_ZIP <- NULL
AuthorizeNetData.jcell_X_COUNTRY <- NULL
AuthorizeNetData.jcell_X_PHONE <- NULL
AuthorizeNetData.jcell_X_FAX <- NULL
AuthorizeNetData.jcell_X_CUST_ID <- NULL
AuthorizeNetData.jcell_X_CUSTOMER_IP <- NULL
AuthorizeNetData.jcell_X_CUSTOMER_TAX_ID <- NULL
AuthorizeNetData.jcell_X_EMAIL_CUSTOMER <- NULL
AuthorizeNetData.jcell_X_EMAIL <- NULL
AuthorizeNetData.jcell_X_EMAIL_MERCHANT <- NULL
AuthorizeNetData.jcell_X_INVOICE_NUM <- NULL
AuthorizeNetData.jcell_X_DESCRIPTION <- NULL
AuthorizeNetData.jcell_X_SHIP_TO_FIRST_NAME <- NULL
AuthorizeNetData.jcell_X_SHIP_TO_LAST_NAME <- NULL
AuthorizeNetData.jcell_X_SHIP_TO_COMPANY <- NULL
AuthorizeNetData.jcell_X_SHIP_TO_ADDRESS <- NULL
AuthorizeNetData.jcell_X_SHIP_TO_CITY <- NULL
AuthorizeNetData.jcell_X_SHIP_TO_STATE <- NULL
AuthorizeNetData.jcell_X_SHIP_TO_ZIP <- NULL
AuthorizeNetData.jcell_X_SHIP_TO_COUNTRY <- NULL
AuthorizeNetData.jcell_X_AMOUNT <- NULL
AuthorizeNetData.jcell_X_CURRENCY_CODE <- NULL
AuthorizeNetData.jcell_X_METHOD <- NULL
AuthorizeNetData.jcell_X_TYPE <- NULL
AuthorizeNetData.jcell_X_RECURRING_BILLING <- NULL
AuthorizeNetData.jcell_X_BANK_ABA_CODE <- NULL
AuthorizeNetData.jcell_X_BANK_ACCT_NUM <- NULL
AuthorizeNetData.jcell_X_BANK_ACCT_TYPE <- NULL
AuthorizeNetData.jcell_X_BANK_NAME <- NULL
AuthorizeNetData.jcell_X_BANK_ACCT_NAME <- NULL
AuthorizeNetData.jcell_X_ECHECK_TYPE <- NULL
AuthorizeNetData.jcell_X_CARD_NUM <- NULL
AuthorizeNetData.jcell_X_EXP_DATE <- NULL
AuthorizeNetData.jcell_X_CARD_CODE <- NULL
AuthorizeNetData.jcell_X_TRANS_ID <- NULL
AuthorizeNetData.jcell_X_AUTH_CODE <- NULL
AuthorizeNetData.jcell_X_PO_NUM <- NULL
AuthorizeNetData.jcell_X_TAX <- NULL
AuthorizeNetData.jcell_X_TAX_EXEMPT <- NULL
AuthorizeNetData.jcell_X_FREIGHT <- NULL
AuthorizeNetData.jcell_X_DUTY <- NULL
AuthorizeNetData.jclinitDone <- FALSE
AuthorizeNetData.jclinit <- function() {
    if (!AuthorizeNetData.jclinitDone) {
        AuthorizeNetData.jclinitDone <<- TRUE
        AuthorizeNetData.jcell_X_LOGIN <<- "x_login"
        AuthorizeNetData.jcell_X_TRAN_KEY <<- "x_tran_key"
        AuthorizeNetData.jcell_X_VERSION <<- "x_version"
        AuthorizeNetData.jcell_X_TEST_REQUEST <<- "x_test_request"
        AuthorizeNetData.jcell_X_RELAY_RESPONSE <<- "x_relay_response"
        AuthorizeNetData.jcell_X_DUPLICATE_WINDOW <<- "x_duplicate_window"
        AuthorizeNetData.jcell_X_FIRST_NAME <<- "x_first_name"
        AuthorizeNetData.jcell_X_LAST_NAME <<- "x_last_name"
        AuthorizeNetData.jcell_X_COMPANY <<- "x_company"
        AuthorizeNetData.jcell_X_ADDRESS <<- "x_address"
        AuthorizeNetData.jcell_X_CITY <<- "x_city"
        AuthorizeNetData.jcell_X_STATE <<- "x_state"
        AuthorizeNetData.jcell_X_ZIP <<- "x_zip"
        AuthorizeNetData.jcell_X_COUNTRY <<- "x_country"
        AuthorizeNetData.jcell_X_PHONE <<- "x_phone"
        AuthorizeNetData.jcell_X_FAX <<- "x_fax"
        AuthorizeNetData.jcell_X_CUST_ID <<- "x_cust_id"
        AuthorizeNetData.jcell_X_CUSTOMER_IP <<- "x_customer_ip"
        AuthorizeNetData.jcell_X_CUSTOMER_TAX_ID <<- "x_customer_tax_id"
        AuthorizeNetData.jcell_X_EMAIL_CUSTOMER <<- "x_email_customer"
        AuthorizeNetData.jcell_X_EMAIL <<- "x_email"
        AuthorizeNetData.jcell_X_EMAIL_MERCHANT <<- "x_email_merchant"
        AuthorizeNetData.jcell_X_INVOICE_NUM <<- "x_invoice_num"
        AuthorizeNetData.jcell_X_DESCRIPTION <<- "x_description"
        AuthorizeNetData.jcell_X_SHIP_TO_FIRST_NAME <<- "x_ship_to_first_name"
        AuthorizeNetData.jcell_X_SHIP_TO_LAST_NAME <<- "x_ship_to_last_name"
        AuthorizeNetData.jcell_X_SHIP_TO_COMPANY <<- "x_ship_to_company"
        AuthorizeNetData.jcell_X_SHIP_TO_ADDRESS <<- "x_ship_to_address"
        AuthorizeNetData.jcell_X_SHIP_TO_CITY <<- "x_ship_to_city"
        AuthorizeNetData.jcell_X_SHIP_TO_STATE <<- "x_ship_to_state"
        AuthorizeNetData.jcell_X_SHIP_TO_ZIP <<- "x_ship_to_zip"
        AuthorizeNetData.jcell_X_SHIP_TO_COUNTRY <<- "x_ship_to_country"
        AuthorizeNetData.jcell_X_AMOUNT <<- "x_amount"
        AuthorizeNetData.jcell_X_CURRENCY_CODE <<- "x_currency_code"
        AuthorizeNetData.jcell_X_METHOD <<- "x_method"
        AuthorizeNetData.jcell_X_TYPE <<- "x_type"
        AuthorizeNetData.jcell_X_RECURRING_BILLING <<- "x_recurring_billing"
        AuthorizeNetData.jcell_X_BANK_ABA_CODE <<- "x_bank_aba_code"
        AuthorizeNetData.jcell_X_BANK_ACCT_NUM <<- "x_bank_acct_num"
        AuthorizeNetData.jcell_X_BANK_ACCT_TYPE <<- "x_bank_acct_type"
        AuthorizeNetData.jcell_X_BANK_NAME <<- "x_bank_name"
        AuthorizeNetData.jcell_X_BANK_ACCT_NAME <<- "x_bank_acct_name"
        AuthorizeNetData.jcell_X_ECHECK_TYPE <<- "x_echeck_type"
        AuthorizeNetData.jcell_X_CARD_NUM <<- "x_card_num"
        AuthorizeNetData.jcell_X_EXP_DATE <<- "x_exp_date"
        AuthorizeNetData.jcell_X_CARD_CODE <<- "x_card_code"
        AuthorizeNetData.jcell_X_TRANS_ID <<- "x_trans_id"
        AuthorizeNetData.jcell_X_AUTH_CODE <<- "x_auth_code"
        AuthorizeNetData.jcell_X_PO_NUM <<- "x_po_num"
        AuthorizeNetData.jcell_X_TAX <<- "x_tax"
        AuthorizeNetData.jcell_X_TAX_EXEMPT <<- "x_tax_exempt"
        AuthorizeNetData.jcell_X_FREIGHT <<- "x_freight"
        AuthorizeNetData.jcell_X_DUTY <<- "x_duty"
    }
    invisible(NULL)
}
AuthorizeNetData.jstatic_X_LOGIN <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_LOGIN }
AuthorizeNetData.jsetstatic_X_LOGIN <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_LOGIN <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_TRAN_KEY <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TRAN_KEY }
AuthorizeNetData.jsetstatic_X_TRAN_KEY <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TRAN_KEY <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_VERSION <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_VERSION }
AuthorizeNetData.jsetstatic_X_VERSION <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_VERSION <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_TEST_REQUEST <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TEST_REQUEST }
AuthorizeNetData.jsetstatic_X_TEST_REQUEST <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TEST_REQUEST <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_RELAY_RESPONSE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_RELAY_RESPONSE }
AuthorizeNetData.jsetstatic_X_RELAY_RESPONSE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_RELAY_RESPONSE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_DUPLICATE_WINDOW <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_DUPLICATE_WINDOW }
AuthorizeNetData.jsetstatic_X_DUPLICATE_WINDOW <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_DUPLICATE_WINDOW <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_FIRST_NAME <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_FIRST_NAME }
AuthorizeNetData.jsetstatic_X_FIRST_NAME <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_FIRST_NAME <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_LAST_NAME <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_LAST_NAME }
AuthorizeNetData.jsetstatic_X_LAST_NAME <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_LAST_NAME <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_COMPANY <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_COMPANY }
AuthorizeNetData.jsetstatic_X_COMPANY <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_COMPANY <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_ADDRESS <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_ADDRESS }
AuthorizeNetData.jsetstatic_X_ADDRESS <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_ADDRESS <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_CITY <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CITY }
AuthorizeNetData.jsetstatic_X_CITY <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CITY <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_STATE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_STATE }
AuthorizeNetData.jsetstatic_X_STATE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_STATE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_ZIP <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_ZIP }
AuthorizeNetData.jsetstatic_X_ZIP <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_ZIP <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_COUNTRY <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_COUNTRY }
AuthorizeNetData.jsetstatic_X_COUNTRY <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_COUNTRY <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_PHONE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_PHONE }
AuthorizeNetData.jsetstatic_X_PHONE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_PHONE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_FAX <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_FAX }
AuthorizeNetData.jsetstatic_X_FAX <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_FAX <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_CUST_ID <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CUST_ID }
AuthorizeNetData.jsetstatic_X_CUST_ID <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CUST_ID <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_CUSTOMER_IP <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CUSTOMER_IP }
AuthorizeNetData.jsetstatic_X_CUSTOMER_IP <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CUSTOMER_IP <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_CUSTOMER_TAX_ID <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CUSTOMER_TAX_ID }
AuthorizeNetData.jsetstatic_X_CUSTOMER_TAX_ID <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CUSTOMER_TAX_ID <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_EMAIL_CUSTOMER <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_EMAIL_CUSTOMER }
AuthorizeNetData.jsetstatic_X_EMAIL_CUSTOMER <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_EMAIL_CUSTOMER <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_EMAIL <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_EMAIL }
AuthorizeNetData.jsetstatic_X_EMAIL <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_EMAIL <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_EMAIL_MERCHANT <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_EMAIL_MERCHANT }
AuthorizeNetData.jsetstatic_X_EMAIL_MERCHANT <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_EMAIL_MERCHANT <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_INVOICE_NUM <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_INVOICE_NUM }
AuthorizeNetData.jsetstatic_X_INVOICE_NUM <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_INVOICE_NUM <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_DESCRIPTION <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_DESCRIPTION }
AuthorizeNetData.jsetstatic_X_DESCRIPTION <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_DESCRIPTION <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_SHIP_TO_FIRST_NAME <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_FIRST_NAME }
AuthorizeNetData.jsetstatic_X_SHIP_TO_FIRST_NAME <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_FIRST_NAME <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_SHIP_TO_LAST_NAME <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_LAST_NAME }
AuthorizeNetData.jsetstatic_X_SHIP_TO_LAST_NAME <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_LAST_NAME <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_SHIP_TO_COMPANY <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_COMPANY }
AuthorizeNetData.jsetstatic_X_SHIP_TO_COMPANY <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_COMPANY <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_SHIP_TO_ADDRESS <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_ADDRESS }
AuthorizeNetData.jsetstatic_X_SHIP_TO_ADDRESS <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_ADDRESS <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_SHIP_TO_CITY <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_CITY }
AuthorizeNetData.jsetstatic_X_SHIP_TO_CITY <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_CITY <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_SHIP_TO_STATE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_STATE }
AuthorizeNetData.jsetstatic_X_SHIP_TO_STATE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_STATE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_SHIP_TO_ZIP <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_ZIP }
AuthorizeNetData.jsetstatic_X_SHIP_TO_ZIP <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_ZIP <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_SHIP_TO_COUNTRY <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_COUNTRY }
AuthorizeNetData.jsetstatic_X_SHIP_TO_COUNTRY <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_SHIP_TO_COUNTRY <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_AMOUNT <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_AMOUNT }
AuthorizeNetData.jsetstatic_X_AMOUNT <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_AMOUNT <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_CURRENCY_CODE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CURRENCY_CODE }
AuthorizeNetData.jsetstatic_X_CURRENCY_CODE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CURRENCY_CODE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_METHOD <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_METHOD }
AuthorizeNetData.jsetstatic_X_METHOD <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_METHOD <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_TYPE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TYPE }
AuthorizeNetData.jsetstatic_X_TYPE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TYPE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_RECURRING_BILLING <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_RECURRING_BILLING }
AuthorizeNetData.jsetstatic_X_RECURRING_BILLING <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_RECURRING_BILLING <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_BANK_ABA_CODE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_BANK_ABA_CODE }
AuthorizeNetData.jsetstatic_X_BANK_ABA_CODE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_BANK_ABA_CODE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_BANK_ACCT_NUM <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_BANK_ACCT_NUM }
AuthorizeNetData.jsetstatic_X_BANK_ACCT_NUM <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_BANK_ACCT_NUM <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_BANK_ACCT_TYPE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_BANK_ACCT_TYPE }
AuthorizeNetData.jsetstatic_X_BANK_ACCT_TYPE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_BANK_ACCT_TYPE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_BANK_NAME <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_BANK_NAME }
AuthorizeNetData.jsetstatic_X_BANK_NAME <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_BANK_NAME <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_BANK_ACCT_NAME <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_BANK_ACCT_NAME }
AuthorizeNetData.jsetstatic_X_BANK_ACCT_NAME <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_BANK_ACCT_NAME <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_ECHECK_TYPE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_ECHECK_TYPE }
AuthorizeNetData.jsetstatic_X_ECHECK_TYPE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_ECHECK_TYPE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_CARD_NUM <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CARD_NUM }
AuthorizeNetData.jsetstatic_X_CARD_NUM <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CARD_NUM <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_EXP_DATE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_EXP_DATE }
AuthorizeNetData.jsetstatic_X_EXP_DATE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_EXP_DATE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_CARD_CODE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CARD_CODE }
AuthorizeNetData.jsetstatic_X_CARD_CODE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_CARD_CODE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_TRANS_ID <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TRANS_ID }
AuthorizeNetData.jsetstatic_X_TRANS_ID <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TRANS_ID <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_AUTH_CODE <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_AUTH_CODE }
AuthorizeNetData.jsetstatic_X_AUTH_CODE <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_AUTH_CODE <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_PO_NUM <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_PO_NUM }
AuthorizeNetData.jsetstatic_X_PO_NUM <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_PO_NUM <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_TAX <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TAX }
AuthorizeNetData.jsetstatic_X_TAX <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TAX <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_TAX_EXEMPT <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TAX_EXEMPT }
AuthorizeNetData.jsetstatic_X_TAX_EXEMPT <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_TAX_EXEMPT <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_FREIGHT <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_FREIGHT }
AuthorizeNetData.jsetstatic_X_FREIGHT <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_FREIGHT <<- jvalue; invisible(jvalue) }
AuthorizeNetData.jstatic_X_DUTY <- function() { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_DUTY }
AuthorizeNetData.jsetstatic_X_DUTY <- function(jvalue) { AuthorizeNetData.jclinit(); AuthorizeNetData.jcell_X_DUTY <<- jvalue; invisible(jvalue) }

AuthorizeNetData.jfields <- function(this) {
    invisible(NULL)
}

AuthorizeNetData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AuthorizeNetData.jfields(this)
    invisible(this)
}
AuthorizeNetData.jnew_0 <- function() { this <- JR.newObject(AuthorizeNetData.jclass); AuthorizeNetData.jinit_0(this); this }



