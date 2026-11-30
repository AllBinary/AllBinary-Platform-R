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
# package org.allbinary.logic.java.bool

BooleanUtil.jclass <- JR.newClass("BooleanUtil", function() JObject.jclass, function() list(),
    list(tsUtil = NULL), FALSE)
BooleanUtil.jcell_instance <- NULL
BooleanUtil.jclinitDone <- FALSE
BooleanUtil.jclinit <- function() {
    if (!BooleanUtil.jclinitDone) {
        BooleanUtil.jclinitDone <<- TRUE
        BooleanUtil.jcell_instance <<- BooleanUtil.jnew_0()
    }
    invisible(NULL)
}
BooleanUtil.jstatic_instance <- function() { BooleanUtil.jclinit(); BooleanUtil.jcell_instance }
BooleanUtil.jsetstatic_instance <- function(jvalue) { BooleanUtil.jclinit(); BooleanUtil.jcell_instance <<- jvalue; invisible(jvalue) }

BooleanUtil.jfields <- function(this) {
    this$tsUtil <- TsUtil.jm_getInstance_0()
    invisible(NULL)
}

BooleanUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BooleanUtil.jfields(this)
    invisible(this)
}
BooleanUtil.jnew_0 <- function() { this <- JR.newObject(BooleanUtil.jclass); BooleanUtil.jinit_0(this); this }

BooleanUtil.jm_getInstance_0 <- function() {
        return(BooleanUtil.jstatic_instance())
}

BooleanUtil.jvm_getFromString_1 <- function(this, booleanString) {
        stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
        booleanFactory <- BooleanFactory.jm_getInstance_0()
        if (JR.send(stringValidationUtil, "jm_isEmpty_1", booleanString)) {
            return(FALSE)
        }
        booleanStringLowerCase <- JR.toLowerCase(booleanString)
        if (JR.send(this$tsUtil, "jm_compareTo_2", booleanStringLowerCase, JR.get(booleanFactory, "TRUE_STRING")) == 0) {
            return(TRUE)
        } else if (JR.send(this$tsUtil, "jm_compareTo_2", booleanStringLowerCase, JR.get(booleanFactory, "FALSE_STRING")) == 0) {
            return(FALSE)
        } else {
            JR.throw(Exception.jnew_1("Invalid booleanString - Must be true or false"))
        }
}
JR.defineMethod(BooleanUtil.jclass, "jm_getFromString_1", BooleanUtil.jvm_getFromString_1)

BooleanUtil.jvm_isStringBoolean_1 <- function(this, booleanString) {
        booleanFactory <- BooleanFactory.jm_getInstance_0()
        booleanStringLowerCase <- JR.toLowerCase(booleanString)
        if (JR.same(JR.compareTo(booleanStringLowerCase, JR.get(booleanFactory, "TRUE_STRING")), 0) || JR.same(JR.compareTo(booleanStringLowerCase, JR.get(booleanFactory, "FALSE_STRING")), 0)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(BooleanUtil.jclass, "jm_isStringBoolean_1", BooleanUtil.jvm_isStringBoolean_1)

BooleanUtil.jvm_toStringFromBooleanArray_1 <- function(this, booleanArray) {
        stringMaker <- StringMaker.jnew_0()
        size <- JR.alength(booleanArray)
        {
            index <- 0
            while (index < size) {
            JR.send(stringMaker, "jm_appendboolean_1", JR.aget(booleanArray, index))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringMaker))
}
JR.defineMethod(BooleanUtil.jclass, "jm_toStringFromBooleanArray_1", BooleanUtil.jvm_toStringFromBooleanArray_1)



