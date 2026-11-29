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
# package org.allbinary.logic.communication.log

#NoPlatform
PreLogUtil.jclass <- JR.newClass("PreLogUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
PreLogUtil.jclinitDone <- FALSE
PreLogUtil.jclinit <- function() {
    if (!PreLogUtil.jclinitDone) {
        PreLogUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PreLogUtil.jfields <- function(this) {
    invisible(NULL)
}

PreLogUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PreLogUtil.jfields(this)
    invisible(this)
}
PreLogUtil.jnew_0 <- function() { this <- JR.newObject(PreLogUtil.jclass); PreLogUtil.jinit_0(this); this }

PreLogUtil.jm_put_3 <- function(specialMessage, anyType, functionName) {
        PreLogUtil.jm_putOE_4(specialMessage, anyType, functionName, JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}

PreLogUtil.jm_putOE_4 <- function(specialMessage, anyType, functionName, exception) {
        JR.throw(RuntimeException.jnew_0())
}

PreLogUtil.jm_putSE_4 <- function(specialMessage, className, functionName, exception) {
        JR.throw(RuntimeException.jnew_0())
}



