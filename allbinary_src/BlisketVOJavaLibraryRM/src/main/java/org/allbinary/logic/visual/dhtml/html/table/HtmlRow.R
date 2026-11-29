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

HtmlRow.jclass <- JR.newClass("HtmlRow", function() HtmlTag.jclass, function() list(),
    list(END = NULL, START = NULL, ENDTAG = NULL, numberOfColumns = 0, before = NULL, after = NULL, htmlCellsVector = NULL), FALSE)
HtmlRow.jclinitDone <- FALSE
HtmlRow.jclinit <- function() {
    if (!HtmlRow.jclinitDone) {
        HtmlRow.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlRow.jfields <- function(this) {
    this$END <- ">"
    this$START <- "<tr "
    this$ENDTAG <- "</tr>"
    this$numberOfColumns <- 0
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HtmlRow.jinit_2 <- function(this, before, after) {
    HtmlTag.jinit_0(this)
    HtmlRow.jfields(this)
        this$before <- JR.newString(before)
        this$after <- JR.newString(after)
        this$htmlCellsVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
HtmlRow.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(HtmlRow.jclass); HtmlRow.jinit_2(this, jp1, jp2); this }

HtmlRow.jvm_addCell_1 <- function(this, htmlCell) {
        JR.send(this$htmlCellsVector, "jm_add_1", htmlCell)
        this$numberOfColumns <- JR.i32(this$numberOfColumns + 1)
}
JR.defineMethod(HtmlRow.jclass, "jm_addCell_1", HtmlRow.jvm_addCell_1)

HtmlRow.jvm_getNumberOfColumns_0 <- function(this) {
        return(this$numberOfColumns)
}
JR.defineMethod(HtmlRow.jclass, "jm_getNumberOfColumns_0", HtmlRow.jvm_getNumberOfColumns_0)

HtmlRow.jvm_toString_0 <- function(this) {
        stringUtil <- StringUtil.jm_getInstance_0()
        result <- JR.get(stringUtil, "EMPTY_STRING")
        attributeKeys <- JR.send(JR.send(this$otherAttributes, "jm_keySet_0"), "jm_toArray_0")
        attributeSize <- JR.alength(attributeKeys)
        cellSize <- JR.send(this$htmlCellsVector, "jm_size_0")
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
        {
            i <- 0
            while (i < cellSize) {
            result <- JR.concat(result, JR.str(JR.toString(JR.send(this$htmlCellsVector, "jm_get_1", i))))
            result <- JR.concat(result, JR.str(" "))
                i <- JR.i32(i + 1)
            }
        }
        result <- JR.concat(result, JR.str(this$ENDTAG))
        result <- JR.concat(result, JR.str(this$after))
        return(result)
}
JR.defineMethod(HtmlRow.jclass, "jm_toString_0", HtmlRow.jvm_toString_0)



