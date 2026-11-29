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
# package org.allbinary.business.user.commerce.shipping

ShippingMethods.jclass <- JR.newClass("ShippingMethods", function() JObject.jclass, function() list(ShippingMethodsInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, shippingVector = NULL, defaultShippingMethodInterface = NULL), FALSE)
ShippingMethods.jclinitDone <- FALSE
ShippingMethods.jclinit <- function() {
    if (!ShippingMethods.jclinitDone) {
        ShippingMethods.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShippingMethods.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ShippingMethods.jinit_2 <- function(this, abeClientInformation, storeFrontInterface) {
    JObject.jinit_0(this)
    ShippingMethods.jfields(this)
        this$defaultShippingMethodInterface <- JR.send(ShippingMethodsFactory.jnew_2(abeClientInformation, storeFrontInterface), "jm_getDefaultInstance_0")
        this$shippingVector <- JR.send(ShippingMethodsFactory.jnew_2(abeClientInformation, storeFrontInterface), "jm_getInstance_0")
    invisible(this)
}
ShippingMethods.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ShippingMethods.jclass); ShippingMethods.jinit_2(this, jp1, jp2); this }

ShippingMethods.jvm_get_0 <- function(this) {
        return(this$shippingVector)
}
JR.defineMethod(ShippingMethods.jclass, "jm_get_0", ShippingMethods.jvm_get_0)

ShippingMethods.jvm_getShippingInterface_1 <- function(this, name) {
        shipping <- NULL
        size <- JR.send(this$shippingVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            shipping <- JR.send(this$shippingVector, "jm_get_1", index)
            if (JR.compareTo(name, JR.send(shipping, "jm_getName_0")) == 0) {
                return(shipping)
            }
                index <- JR.i32(index + 1)
            }
        }
        error <- JR.concat("Error Finding Shipping: ", JR.str(name))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SHIPPINGERROR"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "EXCEPTION"), this, "getShippingInterface(String name)")
        }
        JR.throw(Exception.jnew_1(error))
}
JR.defineMethod(ShippingMethods.jclass, "jm_getShippingInterface_1", ShippingMethods.jvm_getShippingInterface_1)

ShippingMethods.jvm_getDefault_0 <- function(this) {
        return(this$defaultShippingMethodInterface)
}
JR.defineMethod(ShippingMethods.jclass, "jm_getDefault_0", ShippingMethods.jvm_getDefault_0)



