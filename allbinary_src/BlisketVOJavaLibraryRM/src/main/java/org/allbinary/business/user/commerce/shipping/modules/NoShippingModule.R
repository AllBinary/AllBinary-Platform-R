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

NoShippingModule.jclass <- JR.newClass("NoShippingModule", function() JObject.jclass, function() list(ShippingInterface.jclass),
    list(commonStrings = NULL, name = NULL, description = NULL), FALSE)
NoShippingModule.jclinitDone <- FALSE
NoShippingModule.jclinit <- function() {
    if (!NoShippingModule.jclinitDone) {
        NoShippingModule.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoShippingModule.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$name <- "No Shipping"
    this$description <- "This shipping method is for items that are not shipped."
    invisible(NULL)
}

NoShippingModule.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NoShippingModule.jfields(this)
    invisible(this)
}
NoShippingModule.jnew_0 <- function() { this <- JR.newObject(NoShippingModule.jclass); NoShippingModule.jinit_0(this); this }

NoShippingModule.jvm_getCost_1 <- function(this, order) {
        return(Money.jnew_0())
}
JR.defineMethod(NoShippingModule.jclass, "jm_getCost_1", NoShippingModule.jvm_getCost_1)

NoShippingModule.jvm_getDescription_0 <- function(this) {
        return(this$description)
}
JR.defineMethod(NoShippingModule.jclass, "jm_getDescription_0", NoShippingModule.jvm_getDescription_0)

NoShippingModule.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(NoShippingModule.jclass, "jm_getName_0", NoShippingModule.jvm_getName_0)



