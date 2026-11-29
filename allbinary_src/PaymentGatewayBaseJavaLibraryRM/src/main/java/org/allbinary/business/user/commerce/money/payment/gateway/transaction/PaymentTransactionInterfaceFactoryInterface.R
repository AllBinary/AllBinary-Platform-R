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

PaymentTransactionInterfaceFactoryInterface.jclass <- JR.newClass("PaymentTransactionInterfaceFactoryInterface", function() NULL, function() list(),
    list(), TRUE)
PaymentTransactionInterfaceFactoryInterface.jclinitDone <- FALSE
PaymentTransactionInterfaceFactoryInterface.jclinit <- function() {
    if (!PaymentTransactionInterfaceFactoryInterface.jclinitDone) {
        PaymentTransactionInterfaceFactoryInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(PaymentTransactionInterfaceFactoryInterface.jclass, "jm_getInstance_1")
JR.declareMethod(PaymentTransactionInterfaceFactoryInterface.jclass, "jm_getSaleTransaction_1")
JR.declareMethod(PaymentTransactionInterfaceFactoryInterface.jclass, "jm_getCreditTransaction_1")
JR.declareMethod(PaymentTransactionInterfaceFactoryInterface.jclass, "jm_getAuthorizationTransaction_1")
JR.declareMethod(PaymentTransactionInterfaceFactoryInterface.jclass, "jm_getCaptureDelayedTransaction_1")
JR.declareMethod(PaymentTransactionInterfaceFactoryInterface.jclass, "jm_getVoidTransaction_1")
JR.declareMethod(PaymentTransactionInterfaceFactoryInterface.jclass, "jm_getInquiryTransaction_1")



