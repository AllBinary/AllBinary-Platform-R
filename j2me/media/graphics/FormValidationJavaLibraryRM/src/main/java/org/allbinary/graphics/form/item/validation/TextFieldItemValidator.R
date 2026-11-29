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

TextFieldItemValidator.jclass <- JR.newClass("TextFieldItemValidator", function() ValidatorBase.jclass, function() list(),
    list(textFieldItem = NULL, min = 0, max = 0, allowOnEmpty = FALSE), FALSE)
TextFieldItemValidator.jclinitDone <- FALSE
TextFieldItemValidator.jclinit <- function() {
    if (!TextFieldItemValidator.jclinitDone) {
        TextFieldItemValidator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TextFieldItemValidator.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TextFieldItemValidator.jinit_4 <- function(this, textFieldItem, min, max, allowOnEmpty) {
    ValidatorBase.jinit_0(this)
    TextFieldItemValidator.jfields(this)
        this$textFieldItem <- textFieldItem
        this$min <- min
        this$max <- max
        this$allowOnEmpty <- allowOnEmpty
    invisible(this)
}
TextFieldItemValidator.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(TextFieldItemValidator.jclass); TextFieldItemValidator.jinit_4(this, jp1, jp2, jp3, jp4); this }

TextFieldItemValidator.jvm_isValid_0 <- function(this) {
        booleanFactory <- BooleanFactory.jm_getInstance_0()
        result <- JR.get(booleanFactory, "TRUE_")
        string <- JR.send(this$textFieldItem, "jm_getString_0")
        textLength <- JR.length(string)
        if ((textLength == 0 && this$allowOnEmpty) || textLength > this$min && textLength < this$max) {
            invisible(NULL)
        } else {
            if (textLength < this$min) {
                result <- JR.get(booleanFactory, "FALSE_")
            } else if (textLength > this$max) {
                result <- JR.get(booleanFactory, "FALSE_")
            }
        }
        return(result)
}
JR.defineMethod(TextFieldItemValidator.jclass, "jm_isValid_0", TextFieldItemValidator.jvm_isValid_0)

TextFieldItemValidator.jvm_toList_0 <- function(this) {
        list <- BasicArrayListD.jnew_0()
        string <- JR.send(this$textFieldItem, "jm_getString_0")
        textLength <- JR.length(string)
        if (textLength > this$min && textLength < this$max) {
            invisible(NULL)
        } else {
            label <- JR.send(this$textFieldItem, "jm_getLabel_0")
            name <- JR.substring(label, 0, JR.i32(JR.length(label) - 2))
            if (textLength < this$min) {
                JR.send(list, "jm_add_1", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", name), "jm_append_1", " is to short")))
            } else if (textLength > this$max) {
                JR.send(list, "jm_add_1", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", name), "jm_append_1", " is to long")))
            }
        }
        return(list)
}
JR.defineMethod(TextFieldItemValidator.jclass, "jm_toList_0", TextFieldItemValidator.jvm_toList_0)



