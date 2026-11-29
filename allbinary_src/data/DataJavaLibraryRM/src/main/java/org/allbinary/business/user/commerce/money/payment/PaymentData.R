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
# package org.allbinary.business.user.commerce.money.payment

PaymentData.jclass <- JR.newClass("PaymentData", function() JObject.jclass, function() list(),
    list(), FALSE)
PaymentData.jcell_MIN <- 0
PaymentData.jcell_MAX <- 0
PaymentData.jcell_ADDNEW <- NULL
PaymentData.jcell_VIEW <- NULL
PaymentData.jcell_SELECT <- NULL
PaymentData.jcell_CHANGE <- NULL
PaymentData.jcell_PAYMENT <- NULL
PaymentData.jcell_METHOD <- NULL
PaymentData.jcell_ID <- NULL
PaymentData.jcell_NUMBER <- NULL
PaymentData.jcell_NAME <- NULL
PaymentData.jcell_TYPE <- NULL
PaymentData.jcell_EXPIRATION <- NULL
PaymentData.jcell_TENDERTYPE <- NULL
PaymentData.jcell_TRANSACTIONTYPE <- NULL
PaymentData.jcell_ABA <- NULL
PaymentData.jcell_ACCOUNT <- NULL
PaymentData.jcell_ACCOUNTTYPE <- NULL
PaymentData.jcell_AUTHORIZATIONCODE <- NULL
PaymentData.jcell_CHECKNUMBER <- NULL
PaymentData.jcell_CHECKTYPE <- NULL
PaymentData.jcell_DRIVERSLICENSE <- NULL
PaymentData.jcell_MAGNETICINKCHECKREADER <- NULL
PaymentData.jclinitDone <- FALSE
PaymentData.jclinit <- function() {
    if (!PaymentData.jclinitDone) {
        PaymentData.jclinitDone <<- TRUE
        PaymentData.jcell_MIN <<- 4
        PaymentData.jcell_MAX <<- 19
        PaymentData.jcell_ADDNEW <<- "Add New Payment"
        PaymentData.jcell_VIEW <<- "View Payment"
        PaymentData.jcell_SELECT <<- "Select Payment"
        PaymentData.jcell_CHANGE <<- "Change Payment"
        PaymentData.jcell_PAYMENT <<- "PAYMENT"
        PaymentData.jcell_METHOD <<- "PAYMENT_METHOD"
        PaymentData.jcell_ID <<- "PAYMENT_ID"
        PaymentData.jcell_NUMBER <<- "PAYMENT_NUMBER"
        PaymentData.jcell_NAME <<- "PAYMENT_NAME"
        PaymentData.jcell_TYPE <<- "PAYMENT_TYPE"
        PaymentData.jcell_EXPIRATION <<- "PAYMENT_EXPIRATION"
        PaymentData.jcell_TENDERTYPE <<- "PAYMENT_TENDERTYPE"
        PaymentData.jcell_TRANSACTIONTYPE <<- "PAYMENT_TRANSACTIONTYPE"
        PaymentData.jcell_ABA <<- "PAYMENT_ABA"
        PaymentData.jcell_ACCOUNT <<- "PAYMENT_ACCOUNT"
        PaymentData.jcell_ACCOUNTTYPE <<- "PAYMENT_ACCOUNTTYPE"
        PaymentData.jcell_AUTHORIZATIONCODE <<- "PAYMENT_AUTHORIZATIONCODE"
        PaymentData.jcell_CHECKNUMBER <<- "PAYMENT_CHECKNUMBER"
        PaymentData.jcell_CHECKTYPE <<- "PAYMENT_CHECKTYPE"
        PaymentData.jcell_DRIVERSLICENSE <<- "PAYMENT_DRIVERSLICENSE"
        PaymentData.jcell_MAGNETICINKCHECKREADER <<- "PAYMENT_MAGNETICINKCHECKREADER"
    }
    invisible(NULL)
}
PaymentData.jstatic_MIN <- function() { PaymentData.jclinit(); PaymentData.jcell_MIN }
PaymentData.jsetstatic_MIN <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_MIN <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_MAX <- function() { PaymentData.jclinit(); PaymentData.jcell_MAX }
PaymentData.jsetstatic_MAX <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_MAX <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_ADDNEW <- function() { PaymentData.jclinit(); PaymentData.jcell_ADDNEW }
PaymentData.jsetstatic_ADDNEW <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_ADDNEW <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_VIEW <- function() { PaymentData.jclinit(); PaymentData.jcell_VIEW }
PaymentData.jsetstatic_VIEW <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_VIEW <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_SELECT <- function() { PaymentData.jclinit(); PaymentData.jcell_SELECT }
PaymentData.jsetstatic_SELECT <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_SELECT <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_CHANGE <- function() { PaymentData.jclinit(); PaymentData.jcell_CHANGE }
PaymentData.jsetstatic_CHANGE <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_CHANGE <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_PAYMENT <- function() { PaymentData.jclinit(); PaymentData.jcell_PAYMENT }
PaymentData.jsetstatic_PAYMENT <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_PAYMENT <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_METHOD <- function() { PaymentData.jclinit(); PaymentData.jcell_METHOD }
PaymentData.jsetstatic_METHOD <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_METHOD <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_ID <- function() { PaymentData.jclinit(); PaymentData.jcell_ID }
PaymentData.jsetstatic_ID <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_ID <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_NUMBER <- function() { PaymentData.jclinit(); PaymentData.jcell_NUMBER }
PaymentData.jsetstatic_NUMBER <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_NUMBER <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_NAME <- function() { PaymentData.jclinit(); PaymentData.jcell_NAME }
PaymentData.jsetstatic_NAME <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_NAME <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_TYPE <- function() { PaymentData.jclinit(); PaymentData.jcell_TYPE }
PaymentData.jsetstatic_TYPE <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_TYPE <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_EXPIRATION <- function() { PaymentData.jclinit(); PaymentData.jcell_EXPIRATION }
PaymentData.jsetstatic_EXPIRATION <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_EXPIRATION <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_TENDERTYPE <- function() { PaymentData.jclinit(); PaymentData.jcell_TENDERTYPE }
PaymentData.jsetstatic_TENDERTYPE <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_TENDERTYPE <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_TRANSACTIONTYPE <- function() { PaymentData.jclinit(); PaymentData.jcell_TRANSACTIONTYPE }
PaymentData.jsetstatic_TRANSACTIONTYPE <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_TRANSACTIONTYPE <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_ABA <- function() { PaymentData.jclinit(); PaymentData.jcell_ABA }
PaymentData.jsetstatic_ABA <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_ABA <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_ACCOUNT <- function() { PaymentData.jclinit(); PaymentData.jcell_ACCOUNT }
PaymentData.jsetstatic_ACCOUNT <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_ACCOUNT <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_ACCOUNTTYPE <- function() { PaymentData.jclinit(); PaymentData.jcell_ACCOUNTTYPE }
PaymentData.jsetstatic_ACCOUNTTYPE <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_ACCOUNTTYPE <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_AUTHORIZATIONCODE <- function() { PaymentData.jclinit(); PaymentData.jcell_AUTHORIZATIONCODE }
PaymentData.jsetstatic_AUTHORIZATIONCODE <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_AUTHORIZATIONCODE <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_CHECKNUMBER <- function() { PaymentData.jclinit(); PaymentData.jcell_CHECKNUMBER }
PaymentData.jsetstatic_CHECKNUMBER <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_CHECKNUMBER <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_CHECKTYPE <- function() { PaymentData.jclinit(); PaymentData.jcell_CHECKTYPE }
PaymentData.jsetstatic_CHECKTYPE <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_CHECKTYPE <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_DRIVERSLICENSE <- function() { PaymentData.jclinit(); PaymentData.jcell_DRIVERSLICENSE }
PaymentData.jsetstatic_DRIVERSLICENSE <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_DRIVERSLICENSE <<- jvalue; invisible(jvalue) }
PaymentData.jstatic_MAGNETICINKCHECKREADER <- function() { PaymentData.jclinit(); PaymentData.jcell_MAGNETICINKCHECKREADER }
PaymentData.jsetstatic_MAGNETICINKCHECKREADER <- function(jvalue) { PaymentData.jclinit(); PaymentData.jcell_MAGNETICINKCHECKREADER <<- jvalue; invisible(jvalue) }

PaymentData.jfields <- function(this) {
    invisible(NULL)
}
PaymentData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentData.jfields(this)
    invisible(this)
}
PaymentData.jnew_0 <- function() { this <- JR.newObject(PaymentData.jclass); PaymentData.jinit_0(this); this }



