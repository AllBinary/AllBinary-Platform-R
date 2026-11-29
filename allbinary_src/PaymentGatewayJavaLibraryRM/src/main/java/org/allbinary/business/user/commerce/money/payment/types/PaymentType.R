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
# package org.allbinary.business.user.commerce.money.payment.types

PaymentType.jclass <- JR.newClass("PaymentType", function() JObject.jclass, function() list(),
    list(basicPaymentType = NULL, paymentTransactionInterfaceFactoryInterface = NULL, paymentProcessorInterfaceFactoryInterface = NULL), FALSE)
PaymentType.jclinitDone <- FALSE
PaymentType.jclinit <- function() {
    if (!PaymentType.jclinitDone) {
        PaymentType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PaymentType.jinit_1 <- function(this, basicPaymentType) {
    JObject.jinit_0(this)
    PaymentType.jfields(this)
        this$basicPaymentType <- basicPaymentType
        this$paymentTransactionInterfaceFactoryInterface <- NULL
        this$paymentProcessorInterfaceFactoryInterface <- NULL
        JR.send(PaymentTypeUtil.jm_getInstance_0(), "jm_add_1", this)
    invisible(this)
}
PaymentType.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentType.jclass); PaymentType.jinit_1(this, jp1); this }

PaymentType.jinit_3 <- function(this, basicPaymentType, paymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface) {
    JObject.jinit_0(this)
    PaymentType.jfields(this)
        this$basicPaymentType <- basicPaymentType
        this$paymentTransactionInterfaceFactoryInterface <- paymentTransactionInterfaceFactoryInterface
        this$paymentProcessorInterfaceFactoryInterface <- paymentProcessorInterfaceFactoryInterface
        JR.send(PaymentTypeUtil.jm_getInstance_0(), "jm_add_1", this)
    invisible(this)
}
PaymentType.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(PaymentType.jclass); PaymentType.jinit_3(this, jp1, jp2, jp3); this }

PaymentType.jvm_getPaymentTransactionInterfaceFactoryInterface_0 <- function(this) {
        if (is.null(this$paymentTransactionInterfaceFactoryInterface)) {
            JR.throw(Exception.jnew_1("PaymentTransactionInterfaceFactoryInterface is Null"))
        }
        return(this$paymentTransactionInterfaceFactoryInterface)
}
JR.defineMethod(PaymentType.jclass, "jm_getPaymentTransactionInterfaceFactoryInterface_0", PaymentType.jvm_getPaymentTransactionInterfaceFactoryInterface_0)

PaymentType.jvm_getPaymentProcessorInterfaceFactoryInterface_0 <- function(this) {
        if (is.null(this$paymentProcessorInterfaceFactoryInterface)) {
            JR.throw(Exception.jnew_1("PaymentProcessorInterfaceFactoryInterface is Null"))
        }
        return(this$paymentProcessorInterfaceFactoryInterface)
}
JR.defineMethod(PaymentType.jclass, "jm_getPaymentProcessorInterfaceFactoryInterface_0", PaymentType.jvm_getPaymentProcessorInterfaceFactoryInterface_0)

PaymentType.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_addAllList_1", JR.send(JR.send(this, "jm_getBasicPaymentType_0"), "jm_toVector_0"))
        if (!is.null(this$paymentTransactionInterfaceFactoryInterface)) {
            JR.send(vector, "jm_add_1", JR.className(this$paymentTransactionInterfaceFactoryInterface))
        }
        if (!is.null(this$paymentProcessorInterfaceFactoryInterface)) {
            JR.send(vector, "jm_add_1", JR.className(this$paymentProcessorInterfaceFactoryInterface))
        }
        return(vector)
}
JR.defineMethod(PaymentType.jclass, "jm_toVector_0", PaymentType.jvm_toVector_0)

PaymentType.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_putAll_1", JR.send(JR.send(this, "jm_getBasicPaymentType_0"), "jm_toHashMap_0"))
        if (!is.null(this$paymentTransactionInterfaceFactoryInterface)) {
            JR.send(hashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE()), JR.className(this$paymentTransactionInterfaceFactoryInterface))
        }
        if (!is.null(this$paymentProcessorInterfaceFactoryInterface)) {
            JR.send(hashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE()), JR.className(this$paymentProcessorInterfaceFactoryInterface))
        }
        return(hashMap)
}
JR.defineMethod(PaymentType.jclass, "jm_toHashMap_0", PaymentType.jvm_toHashMap_0)

PaymentType.jvm_getBasicPaymentType_0 <- function(this) {
        return(this$basicPaymentType)
}
JR.defineMethod(PaymentType.jclass, "jm_getBasicPaymentType_0", PaymentType.jvm_getBasicPaymentType_0)



