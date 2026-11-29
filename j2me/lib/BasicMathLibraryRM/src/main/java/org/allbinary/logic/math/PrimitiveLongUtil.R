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

PrimitiveLongUtil.jclass <- JR.newClass("PrimitiveLongUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, powerOfTen = 0, maxValue = 0, maxDigits = 0, charArray = NULL, currentTotalDigits = 0, primitiveLongSingleton = NULL), FALSE)
PrimitiveLongUtil.jclinitDone <- FALSE
PrimitiveLongUtil.jclinit <- function() {
    if (!PrimitiveLongUtil.jclinitDone) {
        PrimitiveLongUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PrimitiveLongUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$primitiveLongSingleton <- PrimitiveLongSingleton.jm_getInstance_0()
    invisible(NULL)
}

PrimitiveLongUtil.jinit_2 <- function(this, powerOfTen, unused) {
    JObject.jinit_0(this)
    PrimitiveLongUtil.jfields(this)
        this$maxDigits <- JR.send(MathUtil.jm_getInstance_0(), "jm_getTotalDigits_1", powerOfTen)
        this$powerOfTen <- powerOfTen
        this$maxValue <- JR.i32((JR.imul(powerOfTen, 10)) - 1)
        this$charArray <- JR.newArray(0, this$maxDigits)
    invisible(this)
}
PrimitiveLongUtil.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PrimitiveLongUtil.jclass); PrimitiveLongUtil.jinit_2(this, jp1, jp2); this }

PrimitiveLongUtil.jm_createPowerOfTen_1 <- function(powerOfTen) {
        primitiveLongUtil <- PrimitiveLongUtil.jnew_2(powerOfTen, JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
        if (JR.irem(powerOfTen, 10) != 0) {
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), primitiveLongUtil, JR.get(commonStrings, "CONSTRUCTOR"), Exception.jnew_1("Max must be power of 10"))
        }
        return(primitiveLongUtil)
}

PrimitiveLongUtil.jvm_getCharArray_1 <- function(this, value) {
        if (value < 10) {
            JR.send(this, "jm_setCurrentTotalDigits_1", 1)
            return(JR.aget(JR.get(this$primitiveLongSingleton, "NUMBER_CHAR_ARRAYS"), value))
        }
        if (value > this$maxValue) {
            JR.send(this, "jm_setCurrentTotalDigits_1", 3)
            return(JR.get(this$primitiveLongSingleton, "UNK"))
        }
        index <- 0
        div <- this$powerOfTen
        lastValue <- 0
        while (div >= 1) {
            digit <- JR.idiv((JR.i32(value - lastValue)), div)
            if (digit >= 0 && digit < 10) {
                if (digit == 0 && index == 0) {
                    invisible(NULL)
                } else {
                    JR.aset(this$charArray, { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue }, JR.aget(JR.get(this$primitiveLongSingleton, "NUMBER_CHAR_ARRAY"), digit))
                }
                lastValue <- JR.i32(lastValue + (JR.imul(digit, div)))
            }
            div <- JR.idiv(div, 10)
        }
        JR.send(this, "jm_setCurrentTotalDigits_1", index)
        return(this$charArray)
}
JR.defineMethod(PrimitiveLongUtil.jclass, "jm_getCharArray_1", PrimitiveLongUtil.jvm_getCharArray_1)

PrimitiveLongUtil.jvm_setCurrentTotalDigits_1 <- function(this, currentTotalDigits) {
        this$currentTotalDigits <- currentTotalDigits
}
JR.defineMethod(PrimitiveLongUtil.jclass, "jm_setCurrentTotalDigits_1", PrimitiveLongUtil.jvm_setCurrentTotalDigits_1)

PrimitiveLongUtil.jvm_getCurrentTotalDigits_0 <- function(this) {
        return(this$currentTotalDigits)
}
JR.defineMethod(PrimitiveLongUtil.jclass, "jm_getCurrentTotalDigits_0", PrimitiveLongUtil.jvm_getCurrentTotalDigits_0)

PrimitiveLongUtil.jvm_getMaxDigits_0 <- function(this) {
        return(this$maxDigits)
}
JR.defineMethod(PrimitiveLongUtil.jclass, "jm_getMaxDigits_0", PrimitiveLongUtil.jvm_getMaxDigits_0)



