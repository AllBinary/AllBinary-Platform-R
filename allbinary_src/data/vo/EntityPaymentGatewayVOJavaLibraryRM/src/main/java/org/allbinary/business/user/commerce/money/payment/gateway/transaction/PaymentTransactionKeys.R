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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

PaymentTransactionKeys.jclass <- JR.newClass("PaymentTransactionKeys", function() JObject.jclass, function() list(),
    list(key = NULL), FALSE)
PaymentTransactionKeys.jclinitDone <- FALSE
PaymentTransactionKeys.jclinit <- function() {
    if (!PaymentTransactionKeys.jclinitDone) {
        PaymentTransactionKeys.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentTransactionKeys.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PaymentTransactionKeys.jinit_1 <- function(this, value) {
    JObject.jinit_0(this)
    PaymentTransactionKeys.jfields(this)
        this$key <- value
    invisible(this)
}
PaymentTransactionKeys.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentTransactionKeys.jclass); PaymentTransactionKeys.jinit_1(this, jp1); this }

PaymentTransactionKeys.jvm_toString_0 <- function(this) {
        return(this$key)
}
JR.defineMethod(PaymentTransactionKeys.jclass, "jm_toString_0", PaymentTransactionKeys.jvm_toString_0)



