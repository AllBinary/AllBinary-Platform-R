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

PaymentGatewayMapping.jclass <- JR.newClass("PaymentGatewayMapping", function() JObject.jclass, function() list(TableMappingInterface.jclass),
    list(paymentGatewayInterface = NULL), FALSE)
PaymentGatewayMapping.jclinitDone <- FALSE
PaymentGatewayMapping.jclinit <- function() {
    if (!PaymentGatewayMapping.jclinitDone) {
        PaymentGatewayMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayMapping.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PaymentGatewayMapping.jinit_1 <- function(this, paymentGatewayInterface) {
    JObject.jinit_0(this)
    PaymentGatewayMapping.jfields(this)
        this$paymentGatewayInterface <- paymentGatewayInterface
    invisible(this)
}
PaymentGatewayMapping.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentGatewayMapping.jclass); PaymentGatewayMapping.jinit_1(this, jp1); this }

PaymentGatewayMapping.jvm_toHashMap_0 <- function(this) {
        return(JR.send(this$paymentGatewayInterface, "jm_toHashMap_1", FALSE))
}
JR.defineMethod(PaymentGatewayMapping.jclass, "jm_toHashMap_0", PaymentGatewayMapping.jvm_toHashMap_0)

PaymentGatewayMapping.jvm_toVector_0 <- function(this) {
        return(JR.send(this$paymentGatewayInterface, "jm_toVector_1", FALSE))
}
JR.defineMethod(PaymentGatewayMapping.jclass, "jm_toVector_0", PaymentGatewayMapping.jvm_toVector_0)

PaymentGatewayMapping.jvm_getKey_0 <- function(this) {
        return(JR.send(this$paymentGatewayInterface, "jm_getKey_0"))
}
JR.defineMethod(PaymentGatewayMapping.jclass, "jm_getKey_0", PaymentGatewayMapping.jvm_getKey_0)



