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

BasicPaymentType.jclass <- JR.newClass("BasicPaymentType", function() JObject.jclass, function() list(),
    list(name = NULL, value = NULL, paymentGatewayInterfaceFactoryInterface = NULL, paymentGatewayDomNodeFactoryInterface = NULL), FALSE)
BasicPaymentType.jclinitDone <- FALSE
BasicPaymentType.jclinit <- function() {
    if (!BasicPaymentType.jclinitDone) {
        BasicPaymentType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicPaymentType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicPaymentType.jinit_1 <- function(this, paymentMethod) {
    JObject.jinit_0(this)
    BasicPaymentType.jfields(this)
        JR.send(this, "jm_init_1", paymentMethod)
    invisible(this)
}
BasicPaymentType.jnew_1 <- function(jp1) { this <- JR.newObject(BasicPaymentType.jclass); BasicPaymentType.jinit_1(this, jp1); this }

BasicPaymentType.jinit_3 <- function(this, paymentMethod, paymentGatewayInterfaceFactoryInterface, paymentGatewayDomNodeFactoryInterface) {
    JObject.jinit_0(this)
    BasicPaymentType.jfields(this)
        JR.send(this, "jm_init_1", paymentMethod)
        this$paymentGatewayInterfaceFactoryInterface <- paymentGatewayInterfaceFactoryInterface
        this$paymentGatewayDomNodeFactoryInterface <- paymentGatewayDomNodeFactoryInterface
    invisible(this)
}
BasicPaymentType.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(BasicPaymentType.jclass); BasicPaymentType.jinit_3(this, jp1, jp2, jp3); this }

BasicPaymentType.jvm_init_1 <- function(this, paymentMethod) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        UNDERSCORE <- "_"
        JR.send(hashMap, "jm_put_2", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"), UNDERSCORE)
        JR.send(hashMap, "jm_put_2", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"), UNDERSCORE)
        JR.send(hashMap, "jm_put_2", "-", UNDERSCORE)
        replace <- Replace.jnew_1(hashMap)
        this$name <- JR.send(replace, "jm_all_1", paymentMethod)
        this$value <- paymentMethod
        JR.send(BasicPaymentTypeUtil.jm_getInstance_0(), "jm_add_1", this)
}
JR.defineMethod(BasicPaymentType.jclass, "jm_init_1", BasicPaymentType.jvm_init_1)

BasicPaymentType.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(BasicPaymentType.jclass, "jm_getName_0", BasicPaymentType.jvm_getName_0)

BasicPaymentType.jvm_getValue_0 <- function(this) {
        return(this$value)
}
JR.defineMethod(BasicPaymentType.jclass, "jm_getValue_0", BasicPaymentType.jvm_getValue_0)

BasicPaymentType.jvm_getPaymentGatewayInterfaceFactoryInterface_0 <- function(this) {
        if (is.null(this$paymentGatewayInterfaceFactoryInterface)) {
            JR.throw(Exception.jnew_1("PaymentGatewayInterfaceFactoryInterface is Null"))
        }
        return(this$paymentGatewayInterfaceFactoryInterface)
}
JR.defineMethod(BasicPaymentType.jclass, "jm_getPaymentGatewayInterfaceFactoryInterface_0", BasicPaymentType.jvm_getPaymentGatewayInterfaceFactoryInterface_0)

BasicPaymentType.jvm_getPaymentGatewayDomNodeFactoryInterface_0 <- function(this) {
        if (is.null(this$paymentGatewayDomNodeFactoryInterface)) {
            JR.throw(Exception.jnew_1("PaymentGatewayDomNodeFactoryInterface is Null"))
        }
        return(this$paymentGatewayDomNodeFactoryInterface)
}
JR.defineMethod(BasicPaymentType.jclass, "jm_getPaymentGatewayDomNodeFactoryInterface_0", BasicPaymentType.jvm_getPaymentGatewayDomNodeFactoryInterface_0)

BasicPaymentType.jvm_getKey_0 <- function(this) {
        return(JR.send(this, "jm_getName_0"))
}
JR.defineMethod(BasicPaymentType.jclass, "jm_getKey_0", BasicPaymentType.jvm_getKey_0)

BasicPaymentType.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_add_1", this$name)
        JR.send(vector, "jm_add_1", this$value)
        return(vector)
}
JR.defineMethod(BasicPaymentType.jclass, "jm_toVector_0", BasicPaymentType.jvm_toVector_0)

BasicPaymentType.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_NAME()), this$name)
        JR.send(hashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_VALUE()), this$value)
        return(hashMap)
}
JR.defineMethod(BasicPaymentType.jclass, "jm_toHashMap_0", BasicPaymentType.jvm_toHashMap_0)

BasicPaymentType.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(BasicPaymentType.jclass, "jm_toString_0", BasicPaymentType.jvm_toString_0)



