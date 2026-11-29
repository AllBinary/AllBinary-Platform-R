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
# package org.allbinary.logic.java

PrimitiveArrayToString.jclass <- JR.newClass("PrimitiveArrayToString", function() JObject.jclass, function() list(),
    list(), FALSE)
PrimitiveArrayToString.jclinitDone <- FALSE
PrimitiveArrayToString.jclinit <- function() {
    if (!PrimitiveArrayToString.jclinitDone) {
        PrimitiveArrayToString.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PrimitiveArrayToString.jfields <- function(this) {
    invisible(NULL)
}
PrimitiveArrayToString.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PrimitiveArrayToString.jfields(this)
    invisible(this)
}
PrimitiveArrayToString.jnew_0 <- function() { this <- JR.newObject(PrimitiveArrayToString.jclass); PrimitiveArrayToString.jinit_0(this); this }

PrimitiveArrayToString.jm_toString_1 <- function(floats) {
        stringBuffer <- StringMaker.jnew_0()
        {
            index <- 0
            while (index < JR.alength(floats)) {
            JR.send(stringBuffer, "jm_appendfloat_1", JR.aget(floats, index))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}



