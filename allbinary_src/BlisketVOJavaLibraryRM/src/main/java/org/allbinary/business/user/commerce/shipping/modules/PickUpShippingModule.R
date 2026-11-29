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

PickUpShippingModule.jclass <- JR.newClass("PickUpShippingModule", function() JObject.jclass, function() list(ShippingInterface.jclass),
    list(commonStrings = NULL, name = NULL, description = NULL), FALSE)
PickUpShippingModule.jclinitDone <- FALSE
PickUpShippingModule.jclinit <- function() {
    if (!PickUpShippingModule.jclinitDone) {
        PickUpShippingModule.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PickUpShippingModule.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$name <- "No Shipping (For Pickup Orders Only)"
    this$description <- "This shipping method is for pickup orders only."
    invisible(NULL)
}

PickUpShippingModule.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PickUpShippingModule.jfields(this)
    invisible(this)
}
PickUpShippingModule.jnew_0 <- function() { this <- JR.newObject(PickUpShippingModule.jclass); PickUpShippingModule.jinit_0(this); this }

PickUpShippingModule.jvm_getCost_1 <- function(this, order) {
        return(Money.jnew_0())
}
JR.defineMethod(PickUpShippingModule.jclass, "jm_getCost_1", PickUpShippingModule.jvm_getCost_1)

PickUpShippingModule.jvm_getDescription_0 <- function(this) {
        return(this$description)
}
JR.defineMethod(PickUpShippingModule.jclass, "jm_getDescription_0", PickUpShippingModule.jvm_getDescription_0)

PickUpShippingModule.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(PickUpShippingModule.jclass, "jm_getName_0", PickUpShippingModule.jvm_getName_0)



