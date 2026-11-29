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
# package org.allbinary.logic.string

StringValidationUtil.jclass <- JR.newClass("StringValidationUtil", function() JObject.jclass, function() list(),
    list(stringUtil = NULL, tsUtil = NULL), FALSE)
StringValidationUtil.jcell_instance <- NULL
StringValidationUtil.jclinitDone <- FALSE
StringValidationUtil.jclinit <- function() {
    if (!StringValidationUtil.jclinitDone) {
        StringValidationUtil.jclinitDone <<- TRUE
        StringValidationUtil.jcell_instance <<- StringValidationUtil.jnew_0()
    }
    invisible(NULL)
}
StringValidationUtil.jstatic_instance <- function() { StringValidationUtil.jclinit(); StringValidationUtil.jcell_instance }
StringValidationUtil.jsetstatic_instance <- function(jvalue) { StringValidationUtil.jclinit(); StringValidationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

StringValidationUtil.jfields <- function(this) {
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$tsUtil <- TsUtil.jm_getInstance_0()
    invisible(NULL)
}

StringValidationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StringValidationUtil.jfields(this)
    invisible(this)
}
StringValidationUtil.jnew_0 <- function() { this <- JR.newObject(StringValidationUtil.jclass); StringValidationUtil.jinit_0(this); this }

StringValidationUtil.jm_getInstance_0 <- function() {
        return(StringValidationUtil.jstatic_instance())
}

StringValidationUtil.jvm_containsSpaces_1 <- function(this, value) {
        if (JR.indexOf(value, 32) >= 0) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(StringValidationUtil.jclass, "jm_containsSpaces_1", StringValidationUtil.jvm_containsSpaces_1)

StringValidationUtil.jvm_isNumber_1 <- function(this, value) {
        numberOfDecimalPoints <- 0
        {
            index <- 0
            while (index < JR.length(value)) {
            digit <- JR.charAt(value, index)
            if (!JR.send(this, "jm_isNumberFromChar_1", digit) && digit != utf8ToInt(".")) {
                return(FALSE)
            }
            if (digit == utf8ToInt(".")) {
                numberOfDecimalPoints <- JR.i32(numberOfDecimalPoints + 1)
                if (numberOfDecimalPoints > 1) {
                    return(FALSE)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(TRUE)
}
JR.defineMethod(StringValidationUtil.jclass, "jm_isNumber_1", StringValidationUtil.jvm_isNumber_1)

StringValidationUtil.jvm_isNumberFromChar_1 <- function(this, digit) {
        if (digit != utf8ToInt("0") && digit != utf8ToInt("1") && digit != utf8ToInt("2") && digit != utf8ToInt("3") && digit != utf8ToInt("4") && digit != utf8ToInt("5") && digit != utf8ToInt("6") && digit != utf8ToInt("7") && digit != utf8ToInt("8") && digit != utf8ToInt("9")) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(StringValidationUtil.jclass, "jm_isNumberFromChar_1", StringValidationUtil.jvm_isNumberFromChar_1)

StringValidationUtil.jvm_isValidRequired_3 <- function(this, value, min, max) {
        if (JR.length(value) < min || JR.length(value) > max) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(StringValidationUtil.jclass, "jm_isValidRequired_3", StringValidationUtil.jvm_isValidRequired_3)

StringValidationUtil.jvm_isValidRequiredNumber_3 <- function(this, value, min, max) {
        if (JR.send(this, "jm_isEmpty_1", value) || JR.length(value) < min || JR.length(value) > max) {
            return(FALSE)
        }
        if (!JR.send(this, "jm_isNumber_1", value)) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(StringValidationUtil.jclass, "jm_isValidRequiredNumber_3", StringValidationUtil.jvm_isValidRequiredNumber_3)

StringValidationUtil.jvm_isValidNotRequired_3 <- function(this, value, min, max) {
        if (JR.length(value) > 0) {
            if (JR.length(value) < min || JR.length(value) > max) {
                return(FALSE)
            }
        }
        return(TRUE)
}
JR.defineMethod(StringValidationUtil.jclass, "jm_isValidNotRequired_3", StringValidationUtil.jvm_isValidNotRequired_3)

StringValidationUtil.jvm_isValidNotRequiredNumber_3 <- function(this, value, min, max) {
        if (JR.length(value) > 0) {
            if (JR.send(this$tsUtil, "jm_compareTo_2", value, JR.get(this$stringUtil, "NULL_STRING")) == 0 || JR.length(value) < min || JR.length(value) > max) {
                return(FALSE)
            }
            if (!JR.send(this, "jm_isNumber_1", value)) {
                return(FALSE)
            }
        }
        return(TRUE)
}
JR.defineMethod(StringValidationUtil.jclass, "jm_isValidNotRequiredNumber_3", StringValidationUtil.jvm_isValidNotRequiredNumber_3)

StringValidationUtil.jvm_isEmpty_1 <- function(this, string) {
        if (JR.send(this$tsUtil, "jm_compareTo_2", string, JR.get(this$stringUtil, "NULL_STRING")) != 0 && JR.send(this$tsUtil, "jm_compareTo_2", string, JR.get(this$stringUtil, "EMPTY_STRING")) != 0) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(StringValidationUtil.jclass, "jm_isEmpty_1", StringValidationUtil.jvm_isEmpty_1)



