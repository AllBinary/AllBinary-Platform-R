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

UpsShippingModule.jclass <- JR.newClass("UpsShippingModule", function() JObject.jclass, function() list(ShippingInterface.jclass),
    list(name = NULL, description = NULL), FALSE)
UpsShippingModule.jclinitDone <- FALSE
UpsShippingModule.jclinit <- function() {
    if (!UpsShippingModule.jclinitDone) {
        UpsShippingModule.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpsShippingModule.jfields <- function(this) {
    this$name <- "UPS"
    this$description <- "Brown Mail"
    invisible(NULL)
}

UpsShippingModule.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UpsShippingModule.jfields(this)
    invisible(this)
}
UpsShippingModule.jnew_0 <- function() { this <- JR.newObject(UpsShippingModule.jclass); UpsShippingModule.jinit_0(this); this }

UpsShippingModule.jvm_getCost_1 <- function(this, order) {
        return(Money.jnew_0())
}
JR.defineMethod(UpsShippingModule.jclass, "jm_getCost_1", UpsShippingModule.jvm_getCost_1)

UpsShippingModule.jvm_getDescription_0 <- function(this) {
        return(this$description)
}
JR.defineMethod(UpsShippingModule.jclass, "jm_getDescription_0", UpsShippingModule.jvm_getDescription_0)

UpsShippingModule.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(UpsShippingModule.jclass, "jm_getName_0", UpsShippingModule.jvm_getName_0)



