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
# package org.allbinary.midlet

MidletFactoryInterface.jclass <- JR.newClass("MidletFactoryInterface", function() JObject.jclass, function() list(),
    list(), FALSE)
MidletFactoryInterface.jclinitDone <- FALSE
MidletFactoryInterface.jclinit <- function() {
    if (!MidletFactoryInterface.jclinitDone) {
        MidletFactoryInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MidletFactoryInterface.jfields <- function(this) {
    invisible(NULL)
}
MidletFactoryInterface.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MidletFactoryInterface.jfields(this)
    invisible(this)
}
MidletFactoryInterface.jnew_0 <- function() { this <- JR.newObject(MidletFactoryInterface.jclass); MidletFactoryInterface.jinit_0(this); this }

MidletFactoryInterface.jvm_getInstance_0 <- function(this) {
        return(AllBinaryMidlet.jm_getNullInstance_0())
}
JR.defineMethod(MidletFactoryInterface.jclass, "jm_getInstance_0", MidletFactoryInterface.jvm_getInstance_0)



