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

HtmlTable.jclass <- JR.newClass("HtmlTable", function() HtmlTag.jclass, function() list(),
    list(END = NULL, START = NULL, ENDTAG = NULL, CLASS = NULL, DIRECTION = NULL, ID = NULL, LANG = NULL, UNITS = NULL, BORDER = NULL, CELLPADDING = NULL, CELLSPACING = NULL, COLS = NULL, FLOAT = NULL, FRAME = NULL, RULES = NULL, STYLE = NULL, BORDERCOLLAPSE = NULL, numberOfColumns = 0, before = NULL, border = NULL, cellpadding = NULL, cellspacing = NULL, style = NULL, name = NULL, after = NULL, htmlRowsVector = NULL), FALSE)
HtmlTable.jclinitDone <- FALSE
HtmlTable.jclinit <- function() {
    if (!HtmlTable.jclinitDone) {
        HtmlTable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlTable.jfields <- function(this) {
    this$END <- ">"
    this$START <- "<table "
    this$ENDTAG <- "</table>"
    this$CLASS <- "class"
    this$DIRECTION <- "dir"
    this$ID <- "id"
    this$LANG <- "lang"
    this$UNITS <- "units"
    this$BORDER <- "border"
    this$CELLPADDING <- "cellpadding"
    this$CELLSPACING <- "cellspacing"
    this$COLS <- "cols"
    this$FLOAT <- "float"
    this$FRAME <- "frame"
    this$RULES <- "rules"
    this$STYLE <- "style"
    this$BORDERCOLLAPSE <- "border-collapse: collapse"
    this$numberOfColumns <- 0
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HtmlTable.jinit_4 <- function(this, before, cellpadding, cellspacing, after) {
    HtmlTag.jinit_0(this)
    HtmlTable.jfields(this)
        this$before <- before
        this$cellpadding <- cellpadding
        this$cellspacing <- cellspacing
        this$after <- after
        this$htmlRowsVector <- BasicArrayListD.jnew_0()
        JR.send(this, "jm_addAttribute_2", this$BORDER, JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO"))
        JR.send(this, "jm_addAttribute_2", this$CELLPADDING, this$cellpadding)
        JR.send(this, "jm_addAttribute_2", this$CELLSPACING, this$cellspacing)
        JR.send(this, "jm_addAttribute_2", this$STYLE, this$BORDERCOLLAPSE)
    invisible(this)
}
HtmlTable.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HtmlTable.jclass); HtmlTable.jinit_4(this, jp1, jp2, jp3, jp4); this }

HtmlTable.jvm_addRow_1 <- function(this, htmlRow) {
        if (this$numberOfColumns < JR.send(htmlRow, "jm_getNumberOfColumns_0")) {
            this$numberOfColumns <- JR.send(htmlRow, "jm_getNumberOfColumns_0")
        }
        JR.send(this$htmlRowsVector, "jm_add_1", htmlRow)
}
JR.defineMethod(HtmlTable.jclass, "jm_addRow_1", HtmlTable.jvm_addRow_1)

HtmlTable.jvm_toString_0 <- function(this) {
        stringUtil <- StringUtil.jm_getInstance_0()
        result <- JR.get(stringUtil, "EMPTY_STRING")
        attributeKeys <- JR.send(JR.send(this$otherAttributes, "jm_keySet_0"), "jm_toArray_0")
        result <- this$before
        result <- JR.concat(result, JR.str(this$START))
        result <- JR.concat(result, JR.str(" "))
        {
            i <- 0
            while (i < JR.alength(attributeKeys)) {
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
        size <- JR.send(this$htmlRowsVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            result <- JR.concat(result, JR.str(JR.toString(JR.send(this$htmlRowsVector, "jm_get_1", i))))
            result <- JR.concat(result, JR.str(" "))
                i <- JR.i32(i + 1)
            }
        }
        result <- JR.concat(result, JR.str(this$ENDTAG))
        result <- JR.concat(result, JR.str(this$after))
        return(result)
}
JR.defineMethod(HtmlTable.jclass, "jm_toString_0", HtmlTable.jvm_toString_0)



