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
# package org.allbinary.logic.math

PrimitiveIntUtil.jclass <- JR.newClass("PrimitiveIntUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
PrimitiveIntUtil.jclinitDone <- FALSE
PrimitiveIntUtil.jclinit <- function() {
    if (!PrimitiveIntUtil.jclinitDone) {
        PrimitiveIntUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PrimitiveIntUtil.jfields <- function(this) {
    invisible(NULL)
}

PrimitiveIntUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PrimitiveIntUtil.jfields(this)
    invisible(this)
}
PrimitiveIntUtil.jnew_0 <- function() { this <- JR.newObject(PrimitiveIntUtil.jclass); PrimitiveIntUtil.jinit_0(this); this }

PrimitiveIntUtil.jm_getArrayInstance_0 <- function() {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY"))
}

PrimitiveIntUtil.jm_getTwoDimensionalArrayInstance_0 <- function() {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY_ARRAY"))
}



