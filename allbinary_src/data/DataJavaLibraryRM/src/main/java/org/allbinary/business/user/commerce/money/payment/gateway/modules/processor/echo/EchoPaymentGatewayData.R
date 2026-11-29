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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo

EchoPaymentGatewayData.jclass <- JR.newClass("EchoPaymentGatewayData", function() JObject.jclass, function() list(),
    list(), FALSE)
EchoPaymentGatewayData.jcell_TRANSACTION_TYPE <- NULL
EchoPaymentGatewayData.jcell_MERCHANT_ECHO_ID <- NULL
EchoPaymentGatewayData.jcell_ORDER_TYPE <- NULL
EchoPaymentGatewayData.jcell_MERCHANT_PIN <- NULL
EchoPaymentGatewayData.jcell_ISP_ECHO_ID <- NULL
EchoPaymentGatewayData.jcell_ISP_PIN <- NULL
EchoPaymentGatewayData.jcell_BILLING_IP_ADDRESS <- NULL
EchoPaymentGatewayData.jcell_MERCHANT_EMAIL <- NULL
EchoPaymentGatewayData.jcell_AUTHORIZATION <- NULL
EchoPaymentGatewayData.jcell_BILLING_PREFIX <- NULL
EchoPaymentGatewayData.jcell_BILLING_NAME <- NULL
EchoPaymentGatewayData.jcell_BILLING_FIRST_NAME <- NULL
EchoPaymentGatewayData.jcell_BILLING_LAST_NAME <- NULL
EchoPaymentGatewayData.jcell_BILLING_COMPANY_NAME <- NULL
EchoPaymentGatewayData.jcell_BILLING_ADDRESS1 <- NULL
EchoPaymentGatewayData.jcell_BILLING_ADDRESS2 <- NULL
EchoPaymentGatewayData.jcell_BILLING_CITY <- NULL
EchoPaymentGatewayData.jcell_BILLING_STATE <- NULL
EchoPaymentGatewayData.jcell_BILLING_ZIP <- NULL
EchoPaymentGatewayData.jcell_BILLING_COUNTRY <- NULL
EchoPaymentGatewayData.jcell_BILLING_PHONE <- NULL
EchoPaymentGatewayData.jcell_BILLING_FAX <- NULL
EchoPaymentGatewayData.jcell_BILLING_EMAIL <- NULL
EchoPaymentGatewayData.jcell_CC_NUMBER <- NULL
EchoPaymentGatewayData.jcell_CCEXP_MONTH <- NULL
EchoPaymentGatewayData.jcell_CCEXP_YEAR <- NULL
EchoPaymentGatewayData.jcell_CNP_RECURRING <- NULL
EchoPaymentGatewayData.jcell_cnp_security <- NULL
EchoPaymentGatewayData.jcell_COUNTER <- NULL
EchoPaymentGatewayData.jcell_DEBUG <- NULL
EchoPaymentGatewayData.jcell_EC_ACCOUNT <- NULL
EchoPaymentGatewayData.jcell_EC_ACCOUNT_TYPE <- NULL
EchoPaymentGatewayData.jcell_EC_ADDRESS1 <- NULL
EchoPaymentGatewayData.jcell_EC_ADDRESS2 <- NULL
EchoPaymentGatewayData.jcell_EC_BANK_NAME <- NULL
EchoPaymentGatewayData.jcell_EC_CITY <- NULL
EchoPaymentGatewayData.jcell_EC_EMAIL <- NULL
EchoPaymentGatewayData.jcell_EC_FIRST_NAME <- NULL
EchoPaymentGatewayData.jcell_EC_ID_COUNTRY <- NULL
EchoPaymentGatewayData.jcell_EC_ID_EXP_MM <- NULL
EchoPaymentGatewayData.jcell_EC_ID_EXP_DD <- NULL
EchoPaymentGatewayData.jcell_EC_ID_EXP_YY <- NULL
EchoPaymentGatewayData.jcell_EC_ID_NUMBER <- NULL
EchoPaymentGatewayData.jcell_EC_ID_STATE <- NULL
EchoPaymentGatewayData.jcell_EC_ID_TYPE <- NULL
EchoPaymentGatewayData.jcell_EC_LAST_NAME <- NULL
EchoPaymentGatewayData.jcell_EC_BUSINESS_NAME <- NULL
EchoPaymentGatewayData.jcell_EC_LICENSE_NUMBER <- NULL
EchoPaymentGatewayData.jcell_EC_LICENSE_STATE <- NULL
EchoPaymentGatewayData.jcell_EC_MERCHANT_REF <- NULL
EchoPaymentGatewayData.jcell_EC_NBDS_CODE <- NULL
EchoPaymentGatewayData.jcell_EC_OTHER_NAME <- NULL
EchoPaymentGatewayData.jcell_EC_PAYEE <- NULL
EchoPaymentGatewayData.jcell_EC_PAYMENT_TYPE <- NULL
EchoPaymentGatewayData.jcell_EC_RT <- NULL
EchoPaymentGatewayData.jcell_EC_SERIAL_NUMBER <- NULL
EchoPaymentGatewayData.jcell_EC_STATE <- NULL
EchoPaymentGatewayData.jcell_EC_TRANSACTION_DT <- NULL
EchoPaymentGatewayData.jcell_EC_ZIP <- NULL
EchoPaymentGatewayData.jcell_GRAND_TOTAL <- NULL
EchoPaymentGatewayData.jcell_MERCHANT_TRACE_NBR <- NULL
EchoPaymentGatewayData.jcell_ORDER_NUMBER <- NULL
EchoPaymentGatewayData.jcell_ORIGINAL_AMOUNT <- NULL
EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_MM <- NULL
EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_DD <- NULL
EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_YYYY <- NULL
EchoPaymentGatewayData.jcell_ORIGINAL_REFERENCE <- NULL
EchoPaymentGatewayData.jcell_PRODUCT_DESCRIPTION <- NULL
EchoPaymentGatewayData.jcell_PURCHASE_ORDER_NUMBER <- NULL
EchoPaymentGatewayData.jcell_SALES_TAX <- NULL
EchoPaymentGatewayData.jclinitDone <- FALSE
EchoPaymentGatewayData.jclinit <- function() {
    if (!EchoPaymentGatewayData.jclinitDone) {
        EchoPaymentGatewayData.jclinitDone <<- TRUE
        EchoPaymentGatewayData.jcell_TRANSACTION_TYPE <<- "transaction_type"
        EchoPaymentGatewayData.jcell_MERCHANT_ECHO_ID <<- "merchant_echo_id"
        EchoPaymentGatewayData.jcell_ORDER_TYPE <<- "order_type"
        EchoPaymentGatewayData.jcell_MERCHANT_PIN <<- "merchant_pin"
        EchoPaymentGatewayData.jcell_ISP_ECHO_ID <<- "isp_echo_id"
        EchoPaymentGatewayData.jcell_ISP_PIN <<- "isp_pin"
        EchoPaymentGatewayData.jcell_BILLING_IP_ADDRESS <<- "billing_ip_address"
        EchoPaymentGatewayData.jcell_MERCHANT_EMAIL <<- "merchant_email"
        EchoPaymentGatewayData.jcell_AUTHORIZATION <<- "authorization"
        EchoPaymentGatewayData.jcell_BILLING_PREFIX <<- "billing_prefix"
        EchoPaymentGatewayData.jcell_BILLING_NAME <<- "billing_name"
        EchoPaymentGatewayData.jcell_BILLING_FIRST_NAME <<- "billing_first_name"
        EchoPaymentGatewayData.jcell_BILLING_LAST_NAME <<- "billing_last_name"
        EchoPaymentGatewayData.jcell_BILLING_COMPANY_NAME <<- "billing_company_name"
        EchoPaymentGatewayData.jcell_BILLING_ADDRESS1 <<- "billing_address1"
        EchoPaymentGatewayData.jcell_BILLING_ADDRESS2 <<- "billing_address2"
        EchoPaymentGatewayData.jcell_BILLING_CITY <<- "billing_city"
        EchoPaymentGatewayData.jcell_BILLING_STATE <<- "billing_state"
        EchoPaymentGatewayData.jcell_BILLING_ZIP <<- "billing_zip"
        EchoPaymentGatewayData.jcell_BILLING_COUNTRY <<- "billing_country"
        EchoPaymentGatewayData.jcell_BILLING_PHONE <<- "billing_phone"
        EchoPaymentGatewayData.jcell_BILLING_FAX <<- "billing_fax"
        EchoPaymentGatewayData.jcell_BILLING_EMAIL <<- "billing_email"
        EchoPaymentGatewayData.jcell_CC_NUMBER <<- "cc_number"
        EchoPaymentGatewayData.jcell_CCEXP_MONTH <<- "ccexp_month"
        EchoPaymentGatewayData.jcell_CCEXP_YEAR <<- "ccexp_year"
        EchoPaymentGatewayData.jcell_CNP_RECURRING <<- "cnp_recurring"
        EchoPaymentGatewayData.jcell_cnp_security <<- "cnp_security"
        EchoPaymentGatewayData.jcell_COUNTER <<- "counter"
        EchoPaymentGatewayData.jcell_DEBUG <<- "debug"
        EchoPaymentGatewayData.jcell_EC_ACCOUNT <<- "ec_account"
        EchoPaymentGatewayData.jcell_EC_ACCOUNT_TYPE <<- "ec_account_type"
        EchoPaymentGatewayData.jcell_EC_ADDRESS1 <<- "ec_address1"
        EchoPaymentGatewayData.jcell_EC_ADDRESS2 <<- "ec_address2"
        EchoPaymentGatewayData.jcell_EC_BANK_NAME <<- "ec_bank_name"
        EchoPaymentGatewayData.jcell_EC_CITY <<- "ec_city"
        EchoPaymentGatewayData.jcell_EC_EMAIL <<- "ec_email"
        EchoPaymentGatewayData.jcell_EC_FIRST_NAME <<- "ec_first_name"
        EchoPaymentGatewayData.jcell_EC_ID_COUNTRY <<- "ec_id_country"
        EchoPaymentGatewayData.jcell_EC_ID_EXP_MM <<- "ec_id_exp_mm"
        EchoPaymentGatewayData.jcell_EC_ID_EXP_DD <<- "ec_id_exp_dd"
        EchoPaymentGatewayData.jcell_EC_ID_EXP_YY <<- "ec_id_exp_yy"
        EchoPaymentGatewayData.jcell_EC_ID_NUMBER <<- "ec_id_number"
        EchoPaymentGatewayData.jcell_EC_ID_STATE <<- "ec_id_state"
        EchoPaymentGatewayData.jcell_EC_ID_TYPE <<- "ec_id_type"
        EchoPaymentGatewayData.jcell_EC_LAST_NAME <<- "ec_last_name"
        EchoPaymentGatewayData.jcell_EC_BUSINESS_NAME <<- "ec_BUSINESS_NAME"
        EchoPaymentGatewayData.jcell_EC_LICENSE_NUMBER <<- "ec_LICENSE_NUMBER"
        EchoPaymentGatewayData.jcell_EC_LICENSE_STATE <<- "ec_LICENSE_STATE"
        EchoPaymentGatewayData.jcell_EC_MERCHANT_REF <<- "ec_MERCHANT_REF"
        EchoPaymentGatewayData.jcell_EC_NBDS_CODE <<- "ec_NBDS_CODE"
        EchoPaymentGatewayData.jcell_EC_OTHER_NAME <<- "ec_other_name"
        EchoPaymentGatewayData.jcell_EC_PAYEE <<- "ec_payee"
        EchoPaymentGatewayData.jcell_EC_PAYMENT_TYPE <<- "ec_payment_type"
        EchoPaymentGatewayData.jcell_EC_RT <<- "ec_rt"
        EchoPaymentGatewayData.jcell_EC_SERIAL_NUMBER <<- "ec_serial_number"
        EchoPaymentGatewayData.jcell_EC_STATE <<- "ec_state"
        EchoPaymentGatewayData.jcell_EC_TRANSACTION_DT <<- "ec_transaction_dt"
        EchoPaymentGatewayData.jcell_EC_ZIP <<- "ec_zip"
        EchoPaymentGatewayData.jcell_GRAND_TOTAL <<- "grand_total"
        EchoPaymentGatewayData.jcell_MERCHANT_TRACE_NBR <<- "merchant_trace_nbr"
        EchoPaymentGatewayData.jcell_ORDER_NUMBER <<- "order_number"
        EchoPaymentGatewayData.jcell_ORIGINAL_AMOUNT <<- "original_amount"
        EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_MM <<- "original_trandate_mm"
        EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_DD <<- "original_trandate_dd"
        EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_YYYY <<- "original_trandate_yyyy"
        EchoPaymentGatewayData.jcell_ORIGINAL_REFERENCE <<- "original_reference"
        EchoPaymentGatewayData.jcell_PRODUCT_DESCRIPTION <<- "product_description"
        EchoPaymentGatewayData.jcell_PURCHASE_ORDER_NUMBER <<- "purchase_order_number"
        EchoPaymentGatewayData.jcell_SALES_TAX <<- "sales_tax"
    }
    invisible(NULL)
}
EchoPaymentGatewayData.jstatic_TRANSACTION_TYPE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_TRANSACTION_TYPE }
EchoPaymentGatewayData.jsetstatic_TRANSACTION_TYPE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_TRANSACTION_TYPE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_MERCHANT_ECHO_ID <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_MERCHANT_ECHO_ID }
EchoPaymentGatewayData.jsetstatic_MERCHANT_ECHO_ID <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_MERCHANT_ECHO_ID <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_ORDER_TYPE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORDER_TYPE }
EchoPaymentGatewayData.jsetstatic_ORDER_TYPE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORDER_TYPE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_MERCHANT_PIN <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_MERCHANT_PIN }
EchoPaymentGatewayData.jsetstatic_MERCHANT_PIN <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_MERCHANT_PIN <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_ISP_ECHO_ID <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ISP_ECHO_ID }
EchoPaymentGatewayData.jsetstatic_ISP_ECHO_ID <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ISP_ECHO_ID <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_ISP_PIN <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ISP_PIN }
EchoPaymentGatewayData.jsetstatic_ISP_PIN <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ISP_PIN <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_IP_ADDRESS <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_IP_ADDRESS }
EchoPaymentGatewayData.jsetstatic_BILLING_IP_ADDRESS <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_IP_ADDRESS <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_MERCHANT_EMAIL <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_MERCHANT_EMAIL }
EchoPaymentGatewayData.jsetstatic_MERCHANT_EMAIL <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_MERCHANT_EMAIL <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_AUTHORIZATION <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_AUTHORIZATION }
EchoPaymentGatewayData.jsetstatic_AUTHORIZATION <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_AUTHORIZATION <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_PREFIX <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_PREFIX }
EchoPaymentGatewayData.jsetstatic_BILLING_PREFIX <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_PREFIX <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_NAME <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_NAME }
EchoPaymentGatewayData.jsetstatic_BILLING_NAME <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_NAME <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_FIRST_NAME <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_FIRST_NAME }
EchoPaymentGatewayData.jsetstatic_BILLING_FIRST_NAME <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_FIRST_NAME <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_LAST_NAME <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_LAST_NAME }
EchoPaymentGatewayData.jsetstatic_BILLING_LAST_NAME <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_LAST_NAME <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_COMPANY_NAME <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_COMPANY_NAME }
EchoPaymentGatewayData.jsetstatic_BILLING_COMPANY_NAME <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_COMPANY_NAME <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_ADDRESS1 <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_ADDRESS1 }
EchoPaymentGatewayData.jsetstatic_BILLING_ADDRESS1 <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_ADDRESS1 <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_ADDRESS2 <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_ADDRESS2 }
EchoPaymentGatewayData.jsetstatic_BILLING_ADDRESS2 <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_ADDRESS2 <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_CITY <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_CITY }
EchoPaymentGatewayData.jsetstatic_BILLING_CITY <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_CITY <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_STATE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_STATE }
EchoPaymentGatewayData.jsetstatic_BILLING_STATE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_STATE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_ZIP <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_ZIP }
EchoPaymentGatewayData.jsetstatic_BILLING_ZIP <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_ZIP <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_COUNTRY <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_COUNTRY }
EchoPaymentGatewayData.jsetstatic_BILLING_COUNTRY <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_COUNTRY <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_PHONE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_PHONE }
EchoPaymentGatewayData.jsetstatic_BILLING_PHONE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_PHONE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_FAX <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_FAX }
EchoPaymentGatewayData.jsetstatic_BILLING_FAX <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_FAX <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_BILLING_EMAIL <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_EMAIL }
EchoPaymentGatewayData.jsetstatic_BILLING_EMAIL <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_BILLING_EMAIL <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_CC_NUMBER <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_CC_NUMBER }
EchoPaymentGatewayData.jsetstatic_CC_NUMBER <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_CC_NUMBER <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_CCEXP_MONTH <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_CCEXP_MONTH }
EchoPaymentGatewayData.jsetstatic_CCEXP_MONTH <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_CCEXP_MONTH <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_CCEXP_YEAR <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_CCEXP_YEAR }
EchoPaymentGatewayData.jsetstatic_CCEXP_YEAR <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_CCEXP_YEAR <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_CNP_RECURRING <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_CNP_RECURRING }
EchoPaymentGatewayData.jsetstatic_CNP_RECURRING <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_CNP_RECURRING <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_cnp_security <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_cnp_security }
EchoPaymentGatewayData.jsetstatic_cnp_security <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_cnp_security <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_COUNTER <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_COUNTER }
EchoPaymentGatewayData.jsetstatic_COUNTER <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_COUNTER <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_DEBUG <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_DEBUG }
EchoPaymentGatewayData.jsetstatic_DEBUG <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_DEBUG <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ACCOUNT <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ACCOUNT }
EchoPaymentGatewayData.jsetstatic_EC_ACCOUNT <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ACCOUNT <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ACCOUNT_TYPE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ACCOUNT_TYPE }
EchoPaymentGatewayData.jsetstatic_EC_ACCOUNT_TYPE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ACCOUNT_TYPE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ADDRESS1 <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ADDRESS1 }
EchoPaymentGatewayData.jsetstatic_EC_ADDRESS1 <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ADDRESS1 <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ADDRESS2 <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ADDRESS2 }
EchoPaymentGatewayData.jsetstatic_EC_ADDRESS2 <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ADDRESS2 <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_BANK_NAME <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_BANK_NAME }
EchoPaymentGatewayData.jsetstatic_EC_BANK_NAME <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_BANK_NAME <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_CITY <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_CITY }
EchoPaymentGatewayData.jsetstatic_EC_CITY <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_CITY <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_EMAIL <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_EMAIL }
EchoPaymentGatewayData.jsetstatic_EC_EMAIL <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_EMAIL <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_FIRST_NAME <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_FIRST_NAME }
EchoPaymentGatewayData.jsetstatic_EC_FIRST_NAME <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_FIRST_NAME <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ID_COUNTRY <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_COUNTRY }
EchoPaymentGatewayData.jsetstatic_EC_ID_COUNTRY <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_COUNTRY <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ID_EXP_MM <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_EXP_MM }
EchoPaymentGatewayData.jsetstatic_EC_ID_EXP_MM <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_EXP_MM <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ID_EXP_DD <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_EXP_DD }
EchoPaymentGatewayData.jsetstatic_EC_ID_EXP_DD <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_EXP_DD <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ID_EXP_YY <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_EXP_YY }
EchoPaymentGatewayData.jsetstatic_EC_ID_EXP_YY <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_EXP_YY <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ID_NUMBER <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_NUMBER }
EchoPaymentGatewayData.jsetstatic_EC_ID_NUMBER <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_NUMBER <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ID_STATE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_STATE }
EchoPaymentGatewayData.jsetstatic_EC_ID_STATE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_STATE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ID_TYPE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_TYPE }
EchoPaymentGatewayData.jsetstatic_EC_ID_TYPE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ID_TYPE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_LAST_NAME <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_LAST_NAME }
EchoPaymentGatewayData.jsetstatic_EC_LAST_NAME <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_LAST_NAME <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_BUSINESS_NAME <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_BUSINESS_NAME }
EchoPaymentGatewayData.jsetstatic_EC_BUSINESS_NAME <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_BUSINESS_NAME <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_LICENSE_NUMBER <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_LICENSE_NUMBER }
EchoPaymentGatewayData.jsetstatic_EC_LICENSE_NUMBER <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_LICENSE_NUMBER <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_LICENSE_STATE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_LICENSE_STATE }
EchoPaymentGatewayData.jsetstatic_EC_LICENSE_STATE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_LICENSE_STATE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_MERCHANT_REF <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_MERCHANT_REF }
EchoPaymentGatewayData.jsetstatic_EC_MERCHANT_REF <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_MERCHANT_REF <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_NBDS_CODE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_NBDS_CODE }
EchoPaymentGatewayData.jsetstatic_EC_NBDS_CODE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_NBDS_CODE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_OTHER_NAME <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_OTHER_NAME }
EchoPaymentGatewayData.jsetstatic_EC_OTHER_NAME <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_OTHER_NAME <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_PAYEE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_PAYEE }
EchoPaymentGatewayData.jsetstatic_EC_PAYEE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_PAYEE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_PAYMENT_TYPE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_PAYMENT_TYPE }
EchoPaymentGatewayData.jsetstatic_EC_PAYMENT_TYPE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_PAYMENT_TYPE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_RT <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_RT }
EchoPaymentGatewayData.jsetstatic_EC_RT <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_RT <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_SERIAL_NUMBER <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_SERIAL_NUMBER }
EchoPaymentGatewayData.jsetstatic_EC_SERIAL_NUMBER <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_SERIAL_NUMBER <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_STATE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_STATE }
EchoPaymentGatewayData.jsetstatic_EC_STATE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_STATE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_TRANSACTION_DT <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_TRANSACTION_DT }
EchoPaymentGatewayData.jsetstatic_EC_TRANSACTION_DT <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_TRANSACTION_DT <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_EC_ZIP <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ZIP }
EchoPaymentGatewayData.jsetstatic_EC_ZIP <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_EC_ZIP <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_GRAND_TOTAL <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_GRAND_TOTAL }
EchoPaymentGatewayData.jsetstatic_GRAND_TOTAL <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_GRAND_TOTAL <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_MERCHANT_TRACE_NBR <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_MERCHANT_TRACE_NBR }
EchoPaymentGatewayData.jsetstatic_MERCHANT_TRACE_NBR <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_MERCHANT_TRACE_NBR <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_ORDER_NUMBER <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORDER_NUMBER }
EchoPaymentGatewayData.jsetstatic_ORDER_NUMBER <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORDER_NUMBER <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_ORIGINAL_AMOUNT <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORIGINAL_AMOUNT }
EchoPaymentGatewayData.jsetstatic_ORIGINAL_AMOUNT <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORIGINAL_AMOUNT <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_ORIGINAL_TRANDATE_MM <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_MM }
EchoPaymentGatewayData.jsetstatic_ORIGINAL_TRANDATE_MM <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_MM <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_ORIGINAL_TRANDATE_DD <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_DD }
EchoPaymentGatewayData.jsetstatic_ORIGINAL_TRANDATE_DD <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_DD <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_ORIGINAL_TRANDATE_YYYY <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_YYYY }
EchoPaymentGatewayData.jsetstatic_ORIGINAL_TRANDATE_YYYY <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORIGINAL_TRANDATE_YYYY <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_ORIGINAL_REFERENCE <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORIGINAL_REFERENCE }
EchoPaymentGatewayData.jsetstatic_ORIGINAL_REFERENCE <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_ORIGINAL_REFERENCE <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_PRODUCT_DESCRIPTION <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_PRODUCT_DESCRIPTION }
EchoPaymentGatewayData.jsetstatic_PRODUCT_DESCRIPTION <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_PRODUCT_DESCRIPTION <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_PURCHASE_ORDER_NUMBER <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_PURCHASE_ORDER_NUMBER }
EchoPaymentGatewayData.jsetstatic_PURCHASE_ORDER_NUMBER <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_PURCHASE_ORDER_NUMBER <<- jvalue; invisible(jvalue) }
EchoPaymentGatewayData.jstatic_SALES_TAX <- function() { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_SALES_TAX }
EchoPaymentGatewayData.jsetstatic_SALES_TAX <- function(jvalue) { EchoPaymentGatewayData.jclinit(); EchoPaymentGatewayData.jcell_SALES_TAX <<- jvalue; invisible(jvalue) }

EchoPaymentGatewayData.jfields <- function(this) {
    invisible(NULL)
}

EchoPaymentGatewayData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EchoPaymentGatewayData.jfields(this)
    invisible(this)
}
EchoPaymentGatewayData.jnew_0 <- function() { this <- JR.newObject(EchoPaymentGatewayData.jclass); EchoPaymentGatewayData.jinit_0(this); this }



