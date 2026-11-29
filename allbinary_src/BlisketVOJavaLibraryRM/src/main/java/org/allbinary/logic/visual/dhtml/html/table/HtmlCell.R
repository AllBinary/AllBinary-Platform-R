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
# package org.allbinary.logic.visual.dhtml.html.table

HtmlCell.jclass <- JR.newClass("HtmlCell", function() HtmlTag.jclass, function() list(),
    list(END = NULL, START = NULL, ENDTAG = NULL, HEIGHT = NULL, WIDTH = NULL, height = NULL, width = NULL, before = NULL, body = NULL, after = NULL), FALSE)
HtmlCell.jclinitDone <- FALSE
HtmlCell.jclinit <- function() {
    if (!HtmlCell.jclinitDone) {
        HtmlCell.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlCell.jfields <- function(this) {
    this$END <- ">"
    this$START <- "<td "
    this$ENDTAG <- "</td>"
    this$HEIGHT <- "height"
    this$WIDTH <- "width"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HtmlCell.jinit_4 <- function(this, before, width, height, after) {
    HtmlTag.jinit_0(this)
    HtmlCell.jfields(this)
        this$before <- JR.newString(before)
        this$after <- JR.newString(after)
        this$height <- JR.newString(height)
        this$width <- JR.newString(width)
        JR.send(this, "jm_addAttribute_2", this$HEIGHT, this$height)
        JR.send(this, "jm_addAttribute_2", this$WIDTH, this$width)
    invisible(this)
}
HtmlCell.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HtmlCell.jclass); HtmlCell.jinit_4(this, jp1, jp2, jp3, jp4); this }

HtmlCell.jvm_addText_1 <- function(this, body) {
        this$body <- body
}
JR.defineMethod(HtmlCell.jclass, "jm_addText_1", HtmlCell.jvm_addText_1)

HtmlCell.jvm_toString_0 <- function(this) {
        stringUtil <- StringUtil.jm_getInstance_0()
        result <- JR.get(stringUtil, "EMPTY_STRING")
        attributeKeys <- JR.send(JR.send(this$otherAttributes, "jm_keySet_0"), "jm_toArray_0")
        attributeSize <- JR.alength(attributeKeys)
        result <- this$before
        result <- JR.concat(result, JR.str(this$START))
        result <- JR.concat(result, JR.str(" "))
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
        result <- JR.concat(result, JR.str(this$body))
        result <- JR.concat(result, JR.str(this$ENDTAG))
        result <- JR.concat(result, JR.str(this$after))
        return(result)
}
JR.defineMethod(HtmlCell.jclass, "jm_toString_0", HtmlCell.jvm_toString_0)



