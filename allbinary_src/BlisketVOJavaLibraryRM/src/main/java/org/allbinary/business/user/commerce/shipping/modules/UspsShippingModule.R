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

UspsShippingModule.jclass <- JR.newClass("UspsShippingModule", function() JObject.jclass, function() list(ShippingInterface.jclass),
    list(name = NULL, description = NULL), FALSE)
UspsShippingModule.jclinitDone <- FALSE
UspsShippingModule.jclinit <- function() {
    if (!UspsShippingModule.jclinitDone) {
        UspsShippingModule.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UspsShippingModule.jfields <- function(this) {
    this$name <- "USPS"
    this$description <- "Snail Mail"
    invisible(NULL)
}

UspsShippingModule.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UspsShippingModule.jfields(this)
    invisible(this)
}
UspsShippingModule.jnew_0 <- function() { this <- JR.newObject(UspsShippingModule.jclass); UspsShippingModule.jinit_0(this); this }

UspsShippingModule.jvm_getCost_1 <- function(this, order) {
        return(Money.jnew_0())
}
JR.defineMethod(UspsShippingModule.jclass, "jm_getCost_1", UspsShippingModule.jvm_getCost_1)

UspsShippingModule.jvm_getDescription_0 <- function(this) {
        return(this$description)
}
JR.defineMethod(UspsShippingModule.jclass, "jm_getDescription_0", UspsShippingModule.jvm_getDescription_0)

UspsShippingModule.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(UspsShippingModule.jclass, "jm_getName_0", UspsShippingModule.jvm_getName_0)



