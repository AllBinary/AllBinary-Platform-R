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
# package org.allbinary.graphics.form.item.validation

NumberTextFieldItemValidator.jclass <- JR.newClass("NumberTextFieldItemValidator", function() ValidatorBase.jclass, function() list(),
    list(textFieldItem = NULL, min = 0, max = 0, maxChars = 0), FALSE)
NumberTextFieldItemValidator.jclinitDone <- FALSE
NumberTextFieldItemValidator.jclinit <- function() {
    if (!NumberTextFieldItemValidator.jclinitDone) {
        NumberTextFieldItemValidator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NumberTextFieldItemValidator.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

NumberTextFieldItemValidator.jinit_4 <- function(this, textFieldItem, maxChars, min, max) {
    ValidatorBase.jinit_0(this)
    NumberTextFieldItemValidator.jfields(this)
        this$textFieldItem <- textFieldItem
        this$min <- min
        this$max <- max
        this$maxChars <- maxChars
    invisible(this)
}
NumberTextFieldItemValidator.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(NumberTextFieldItemValidator.jclass); NumberTextFieldItemValidator.jinit_4(this, jp1, jp2, jp3, jp4); this }

NumberTextFieldItemValidator.jvm_isNumberValid_1 <- function(this, value) {
        return(JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_"))
}
JR.defineMethod(NumberTextFieldItemValidator.jclass, "jm_isNumberValid_1", NumberTextFieldItemValidator.jvm_isNumberValid_1)

NumberTextFieldItemValidator.jvm_toNumberVector_1 <- function(this, value) {
        return(BasicArrayListD.jnew_0())
}
JR.defineMethod(NumberTextFieldItemValidator.jclass, "jm_toNumberVector_1", NumberTextFieldItemValidator.jvm_toNumberVector_1)

NumberTextFieldItemValidator.jvm_isValid_0 <- function(this) {
        result <- JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_")
        string <- JR.send(this$textFieldItem, "jm_getString_0")
        textLength <- JR.length(string)
        if (textLength > 0 && textLength < this$maxChars) {
            jcaught1 <- tryCatch({
                Integer.jm_parseInt_1(JR.send(this$textFieldItem, "jm_getString_0"))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, NumberFormatException.jclass)) {
                    e <- jcaught1
                result <- JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_")
                } else JR.throw(jcaught1)
            }
        } else {
            if (textLength < 1) {
                result <- JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_")
            } else if (textLength > this$maxChars) {
                result <- JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_")
            }
        }
        return(result)
}
JR.defineMethod(NumberTextFieldItemValidator.jclass, "jm_isValid_0", NumberTextFieldItemValidator.jvm_isValid_0)

NumberTextFieldItemValidator.jvm_toList_0 <- function(this) {
        list <- BasicArrayListD.jnew_0()
        string <- JR.send(this$textFieldItem, "jm_getString_0")
        textLength <- JR.length(string)
        label <- JR.send(this$textFieldItem, "jm_getLabel_0")
        name <- JR.substring(label, 0, JR.i32(JR.length(label) - 2))
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        stringMaker <- StringMaker.jnew_0()
        if (textLength > 0 && textLength < this$maxChars) {
            jcaught1 <- tryCatch({
                number <- JR.send(smallIntegerSingletonFactory, "jm_createInstance_1", Integer.jm_parseInt_1(JR.send(this$textFieldItem, "jm_getString_0")))
                if (JR.send(number, "jm_intValue_0") > this$min) {
                    JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                    JR.send(list, "jm_add_1", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", name), "jm_append_1", " is to small")))
                } else if (JR.send(number, "jm_intValue_0") > this$max) {
                    JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                    JR.send(list, "jm_add_1", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", name), "jm_append_1", " is to large")))
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, NumberFormatException.jclass)) {
                    e <- jcaught1
                JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                JR.send(list, "jm_add_1", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", name), "jm_append_1", " is not a number")))
                } else JR.throw(jcaught1)
            }
        } else {
            if (textLength < 1) {
                JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                JR.send(list, "jm_add_1", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", name), "jm_append_1", " is to short")))
            } else if (textLength > this$maxChars) {
                JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                JR.send(list, "jm_add_1", JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", name), "jm_append_1", " is to long")))
            }
        }
        return(list)
}
JR.defineMethod(NumberTextFieldItemValidator.jclass, "jm_toList_0", NumberTextFieldItemValidator.jvm_toList_0)



