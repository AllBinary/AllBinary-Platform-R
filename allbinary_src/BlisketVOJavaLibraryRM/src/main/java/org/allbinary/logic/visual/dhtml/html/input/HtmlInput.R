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
# package org.allbinary.logic.visual.dhtml.html.input

HtmlInput.jclass <- JR.newClass("HtmlInput", function() HtmlTag.jclass, function() list(),
    list(END = NULL, STARTINPUT = NULL, ENDINPUT = NULL, TYPE = NULL, NAME = NULL, before = NULL, type = NULL, name = NULL, after = NULL), FALSE)
HtmlInput.jclinitDone <- FALSE
HtmlInput.jclinit <- function() {
    if (!HtmlInput.jclinitDone) {
        HtmlInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlInput.jfields <- function(this) {
    this$END <- ">"
    this$STARTINPUT <- "<INPUT "
    this$ENDINPUT <- "</INPUT>"
    this$TYPE <- "TYPE=\""
    this$NAME <- "NAME=\""
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HtmlInput.jinit_4 <- function(this, before, type, name, after) {
    HtmlTag.jinit_0(this)
    HtmlInput.jfields(this)
        this$before <- before
        this$type <- type
        this$name <- name
        this$after <- after
    invisible(this)
}
HtmlInput.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HtmlInput.jclass); HtmlInput.jinit_4(this, jp1, jp2, jp3, jp4); this }

HtmlInput.jvm_toString_0 <- function(this) {
        stringUtil <- StringUtil.jm_getInstance_0()
        result <- JR.get(stringUtil, "EMPTY_STRING")
        attributeKeys <- JR.send(JR.send(this$otherAttributes, "jm_keySet_0"), "jm_toArray_0")
        attributeSize <- JR.alength(attributeKeys)
        result <- this$before
        result <- JR.concat(result, JR.str(this$STARTINPUT))
        result <- JR.concat(result, JR.str(this$TYPE))
        result <- JR.concat(result, JR.str(this$type))
        result <- JR.concat(result, JR.str("\" "))
        result <- JR.concat(result, JR.str(this$NAME))
        result <- JR.concat(result, JR.str(this$name))
        result <- JR.concat(result, JR.str("\" "))
        {
            i <- 0
            while (i < attributeSize) {
            key <- JR.aget(attributeKeys, i)
            value <- JR.send(this$otherAttributes, "jm_get_1", key)
            if (!is.null(value) && JR.compareTo(value, JR.get(stringUtil, "EMPTY_STRING")) != 0) {
                result <- JR.concat(result, JR.str(key))
                result <- JR.concat(result, JR.str("=\""))
                result <- JR.concat(result, JR.str(value))
                result <- JR.concat(result, JR.str("\" "))
            }
                i <- JR.i32(i + 1)
            }
        }
        result <- JR.concat(result, JR.str(this$END))
        result <- JR.concat(result, JR.str(this$ENDINPUT))
        result <- JR.concat(result, JR.str(this$after))
        return(result)
}
JR.defineMethod(HtmlInput.jclass, "jm_toString_0", HtmlInput.jvm_toString_0)



