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

PaymentGatewayPrimaryKey.jclass <- JR.newClass("PaymentGatewayPrimaryKey", function() JObject.jclass, function() list(Serializable.jclass),
    list(storeName = NULL, name = NULL), FALSE)
PaymentGatewayPrimaryKey.jclinitDone <- FALSE
PaymentGatewayPrimaryKey.jclinit <- function() {
    if (!PaymentGatewayPrimaryKey.jclinitDone) {
        PaymentGatewayPrimaryKey.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayPrimaryKey.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PaymentGatewayPrimaryKey.jinit_2 <- function(this, storeName, gatewayName) {
    JObject.jinit_0(this)
    PaymentGatewayPrimaryKey.jfields(this)
        JR.send(this, "jm_setStoreName_1", storeName)
        JR.send(this, "jm_setName_1", gatewayName)
    invisible(this)
}
PaymentGatewayPrimaryKey.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PaymentGatewayPrimaryKey.jclass); PaymentGatewayPrimaryKey.jinit_2(this, jp1, jp2); this }

PaymentGatewayPrimaryKey.jvm_getStoreName_0 <- function(this) {
        return(this$storeName)
}
JR.defineMethod(PaymentGatewayPrimaryKey.jclass, "jm_getStoreName_0", PaymentGatewayPrimaryKey.jvm_getStoreName_0)

PaymentGatewayPrimaryKey.jvm_setStoreName_1 <- function(this, storeName) {
        this$storeName <- storeName
}
JR.defineMethod(PaymentGatewayPrimaryKey.jclass, "jm_setStoreName_1", PaymentGatewayPrimaryKey.jvm_setStoreName_1)

PaymentGatewayPrimaryKey.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(PaymentGatewayPrimaryKey.jclass, "jm_getName_0", PaymentGatewayPrimaryKey.jvm_getName_0)

PaymentGatewayPrimaryKey.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(PaymentGatewayPrimaryKey.jclass, "jm_setName_1", PaymentGatewayPrimaryKey.jvm_setName_1)

PaymentGatewayPrimaryKey.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send("PaymentGatewayPrimaryKey", "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.send("StoreFront", "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " =")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getStoreName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.send("PaymentGateway", "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", "=")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(PaymentGatewayPrimaryKey.jclass, "jm_toString_0", PaymentGatewayPrimaryKey.jvm_toString_0)



