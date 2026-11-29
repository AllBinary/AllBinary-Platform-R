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

FedExShippingModule.jclass <- JR.newClass("FedExShippingModule", function() JObject.jclass, function() list(ShippingInterface.jclass),
    list(name = NULL, description = NULL), FALSE)
FedExShippingModule.jclinitDone <- FALSE
FedExShippingModule.jclinit <- function() {
    if (!FedExShippingModule.jclinitDone) {
        FedExShippingModule.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FedExShippingModule.jfields <- function(this) {
    this$name <- "FedEx"
    this$description <- "Fast Mail"
    invisible(NULL)
}

FedExShippingModule.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FedExShippingModule.jfields(this)
    invisible(this)
}
FedExShippingModule.jnew_0 <- function() { this <- JR.newObject(FedExShippingModule.jclass); FedExShippingModule.jinit_0(this); this }

FedExShippingModule.jvm_getCost_1 <- function(this, order) {
        return(Money.jnew_0())
}
JR.defineMethod(FedExShippingModule.jclass, "jm_getCost_1", FedExShippingModule.jvm_getCost_1)

FedExShippingModule.jvm_getDescription_0 <- function(this) {
        return(this$description)
}
JR.defineMethod(FedExShippingModule.jclass, "jm_getDescription_0", FedExShippingModule.jvm_getDescription_0)

FedExShippingModule.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(FedExShippingModule.jclass, "jm_getName_0", FedExShippingModule.jvm_getName_0)



