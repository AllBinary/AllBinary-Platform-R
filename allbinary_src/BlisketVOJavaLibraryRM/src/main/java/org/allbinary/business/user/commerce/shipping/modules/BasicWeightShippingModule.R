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
# package org.allbinary.business.user.commerce.shipping.modules

BasicWeightShippingModule.jclass <- JR.newClass("BasicWeightShippingModule", function() JObject.jclass, function() list(ShippingInterface.jclass),
    list(commonStrings = NULL, name = NULL, description = NULL), FALSE)
BasicWeightShippingModule.jclinitDone <- FALSE
BasicWeightShippingModule.jclinit <- function() {
    if (!BasicWeightShippingModule.jclinitDone) {
        BasicWeightShippingModule.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicWeightShippingModule.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$name <- "Basic Shipping (5 to 7 working days)"
    this$description <- "We will soon provide a variety of shipping methods."
    invisible(NULL)
}

BasicWeightShippingModule.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicWeightShippingModule.jfields(this)
    invisible(this)
}
BasicWeightShippingModule.jnew_0 <- function() { this <- JR.newObject(BasicWeightShippingModule.jclass); BasicWeightShippingModule.jinit_0(this); this }

BasicWeightShippingModule.jvm_getCost_1 <- function(this, order) {
        basket <- JR.send(order, "jm_getBasket_0")
        money <- Money.jnew_0()
        JR.send(money, "jm_add_1", JR.send(basket, "jm_getTotalWeight_0"))
        JR.send(money, "jm_multiply_1", 1)
        JR.send(money, "jm_add_1", "3.50")
        return(money)
}
JR.defineMethod(BasicWeightShippingModule.jclass, "jm_getCost_1", BasicWeightShippingModule.jvm_getCost_1)

BasicWeightShippingModule.jvm_getDescription_0 <- function(this) {
        return(this$description)
}
JR.defineMethod(BasicWeightShippingModule.jclass, "jm_getDescription_0", BasicWeightShippingModule.jvm_getDescription_0)

BasicWeightShippingModule.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(BasicWeightShippingModule.jclass, "jm_getName_0", BasicWeightShippingModule.jvm_getName_0)



