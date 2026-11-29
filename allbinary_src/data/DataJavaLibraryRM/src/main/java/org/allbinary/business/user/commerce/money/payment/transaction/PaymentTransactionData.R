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
# package org.allbinary.business.user.commerce.money.payment.transaction

PaymentTransactionData.jclass <- JR.newClass("PaymentTransactionData", function() JObject.jclass, function() list(),
    list(), FALSE)
PaymentTransactionData.jcell_NAME <- NULL
PaymentTransactionData.jclinitDone <- FALSE
PaymentTransactionData.jclinit <- function() {
    if (!PaymentTransactionData.jclinitDone) {
        PaymentTransactionData.jclinitDone <<- TRUE
        PaymentTransactionData.jcell_NAME <<- "PAYMENTTRANSACTION_NAME"
    }
    invisible(NULL)
}
PaymentTransactionData.jstatic_NAME <- function() { PaymentTransactionData.jclinit(); PaymentTransactionData.jcell_NAME }
PaymentTransactionData.jsetstatic_NAME <- function(jvalue) { PaymentTransactionData.jclinit(); PaymentTransactionData.jcell_NAME <<- jvalue; invisible(jvalue) }

PaymentTransactionData.jfields <- function(this) {
    invisible(NULL)
}

PaymentTransactionData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentTransactionData.jfields(this)
    invisible(this)
}
PaymentTransactionData.jnew_0 <- function() { this <- JR.newObject(PaymentTransactionData.jclass); PaymentTransactionData.jinit_0(this); this }



