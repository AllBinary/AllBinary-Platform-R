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
# package org.allbinary.business.user.commerce.money.payment.gateway

PaymentGatewayEncryptedMapping.jclass <- JR.newClass("PaymentGatewayEncryptedMapping", function() JObject.jclass, function() list(TableMappingInterface.jclass),
    list(paymentGatewayInterface = NULL), FALSE)
PaymentGatewayEncryptedMapping.jclinitDone <- FALSE
PaymentGatewayEncryptedMapping.jclinit <- function() {
    if (!PaymentGatewayEncryptedMapping.jclinitDone) {
        PaymentGatewayEncryptedMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayEncryptedMapping.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PaymentGatewayEncryptedMapping.jinit_1 <- function(this, paymentGatewayInterface) {
    JObject.jinit_0(this)
    PaymentGatewayEncryptedMapping.jfields(this)
        this$paymentGatewayInterface <- paymentGatewayInterface
    invisible(this)
}
PaymentGatewayEncryptedMapping.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentGatewayEncryptedMapping.jclass); PaymentGatewayEncryptedMapping.jinit_1(this, jp1); this }

PaymentGatewayEncryptedMapping.jvm_toHashMap_0 <- function(this) {
        return(JR.send(this$paymentGatewayInterface, "jm_toHashMap_1", TRUE))
}
JR.defineMethod(PaymentGatewayEncryptedMapping.jclass, "jm_toHashMap_0", PaymentGatewayEncryptedMapping.jvm_toHashMap_0)

PaymentGatewayEncryptedMapping.jvm_toVector_0 <- function(this) {
        return(JR.send(this$paymentGatewayInterface, "jm_toVector_1", TRUE))
}
JR.defineMethod(PaymentGatewayEncryptedMapping.jclass, "jm_toVector_0", PaymentGatewayEncryptedMapping.jvm_toVector_0)

PaymentGatewayEncryptedMapping.jvm_getKey_0 <- function(this) {
        return(JR.send(this$paymentGatewayInterface, "jm_getKey_0"))
}
JR.defineMethod(PaymentGatewayEncryptedMapping.jclass, "jm_getKey_0", PaymentGatewayEncryptedMapping.jvm_getKey_0)



