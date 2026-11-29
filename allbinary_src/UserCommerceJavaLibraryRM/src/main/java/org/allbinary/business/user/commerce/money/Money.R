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
# package org.allbinary.business.user.commerce.money

Money.jclass <- JR.newClass("Money", function() JObject.jclass, function() list(),
    list(units = NULL, DEFAULT_CURRENCY = NULL), FALSE)
Money.jclinitDone <- FALSE
Money.jclinit <- function() {
    if (!Money.jclinitDone) {
        Money.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Money.jfields <- function(this) {
    invisible(NULL)
    this$DEFAULT_CURRENCY <- "USD"
    invisible(NULL)
}

Money.jinit_1 <- function(this, jp1) {
    invisible(this)
}
Money.jnew_1 <- function(jp1) { this <- JR.newObject(Money.jclass); Money.jinit_1(this, jp1); this }

Money.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Money.jfields(this)
        this$units <- 0
    invisible(this)
}
Money.jnew_0 <- function() { this <- JR.newObject(Money.jclass); Money.jinit_0(this); this }

Money.jvm_isValid_0 <- function(this) {
        if (!is.null(this$units) && JR.send(this$units, "jm_longValue_0") > 0 && JR.send(this$units, "jm_longValue_0") < Long.jstatic_MAX_VALUE()) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(Money.jclass, "jm_isValid_0", Money.jvm_isValid_0)

Money.jvm_add_1 <- function(this, jp1) {
}
JR.defineMethod(Money.jclass, "jm_add_1", Money.jvm_add_1)

Money.jvm_subtract_1 <- function(this, usDollarStr) {
        this$units <- JR.i64(JR.send(this$units, "jm_longValue_0") - JR.send(this, "jm_convertUsdToUnits_1", usDollarStr))
}
JR.defineMethod(Money.jclass, "jm_subtract_1", Money.jvm_subtract_1)

Money.jvm_multiply_1 <- function(this, jp1) {
}
JR.defineMethod(Money.jclass, "jm_multiply_1", Money.jvm_multiply_1)

Money.jvm_convertUnitsTo_1 <- function(this, currency) {
        stringBuffer <- StringMaker.jnew_0()
        if (JR.compareTo(currency, this$DEFAULT_CURRENCY) == 0) {
            dollar <- JR.ldiv(JR.send(this$units, "jm_longValue_0"), 100)
            cents <- JR.i64(JR.send(this$units, "jm_longValue_0") - (JR.i64(dollar * 100)))
            JR.send(stringBuffer, "jm_append_1", JR.toString(dollar))
            JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
            if (cents < 10) {
                JR.send(stringBuffer, "jm_append_1", JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
            }
            JR.send(stringBuffer, "jm_append_1", JR.toString(cents))
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(Money.jclass, "jm_convertUnitsTo_1", Money.jvm_convertUnitsTo_1)

Money.jvm_convertUsdToUnits_1 <- function(this, usDollarStr) {
        localUnit <- 0
        index <- JR.indexOf(usDollarStr, JR.get(AbPathData.jm_getInstance_0(), "EXTENSION_SEP"))
        stringUtil <- StringUtil.jm_getInstance_0()
        dollarStr <- JR.get(stringUtil, "EMPTY_STRING")
        centsStr <- JR.get(stringUtil, "EMPTY_STRING")
        if (index < 1) {
            dollarStr <- JR.newString(usDollarStr)
            centsStr <- "00"
        } else {
            dollarStr <- JR.newString(JR.substring(usDollarStr, 0, index))
            centsStr <- JR.newString(JR.substring(usDollarStr, JR.i32(index + 1)))
        }
        localUnit <- JR.send(JR.i64(JR.send(dollarStr, "jm_longValue_0") * 100), "jm_longValue_0")
        localUnit <- JR.i64(localUnit + (JR.send(centsStr, "jm_longValue_0")))
        return(localUnit)
}
JR.defineMethod(Money.jclass, "jm_convertUsdToUnits_1", Money.jvm_convertUsdToUnits_1)

Money.jvm_getUnits_0 <- function(this) {
        return(JR.send(this$units, "jm_longValue_0"))
}
JR.defineMethod(Money.jclass, "jm_getUnits_0", Money.jvm_getUnits_0)

Money.jvm_getUnitsLong_0 <- function(this) {
        return(this$units)
}
JR.defineMethod(Money.jclass, "jm_getUnitsLong_0", Money.jvm_getUnitsLong_0)

Money.jvm_toString_0 <- function(this) {
        return(JR.newString(JR.send(this, "jm_convertUnitsTo_1", this$DEFAULT_CURRENCY)))
}
JR.defineMethod(Money.jclass, "jm_toString_0", Money.jvm_toString_0)



