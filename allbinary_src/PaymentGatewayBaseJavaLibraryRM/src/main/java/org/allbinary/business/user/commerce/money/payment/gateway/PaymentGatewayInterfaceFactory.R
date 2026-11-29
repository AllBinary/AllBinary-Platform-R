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

PaymentGatewayInterfaceFactory.jclass <- JR.newClass("PaymentGatewayInterfaceFactory", function() JObject.jclass, function() list(PaymentGatewayInterfaceFactoryInterface.jclass),
    list(logUtil = NULL), FALSE)
PaymentGatewayInterfaceFactory.jclinitDone <- FALSE
PaymentGatewayInterfaceFactory.jclinit <- function() {
    if (!PaymentGatewayInterfaceFactory.jclinitDone) {
        PaymentGatewayInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayInterfaceFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PaymentGatewayInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentGatewayInterfaceFactory.jfields(this)
    invisible(this)
}
PaymentGatewayInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(PaymentGatewayInterfaceFactory.jclass); PaymentGatewayInterfaceFactory.jinit_0(this); this }

PaymentGatewayInterfaceFactory.jvm_getInstance_1 <- function(this, jp1) {
}
JR.defineMethod(PaymentGatewayInterfaceFactory.jclass, "jm_getInstance_1", PaymentGatewayInterfaceFactory.jvm_getInstance_1)



