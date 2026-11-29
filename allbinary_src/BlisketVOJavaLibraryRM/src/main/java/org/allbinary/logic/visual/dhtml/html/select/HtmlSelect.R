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
# package org.allbinary.logic.visual.dhtml.html.select

HtmlSelect.jclass <- JR.newClass("HtmlSelect", function() HtmlTag.jclass, function() list(),
    list(END = NULL, STARTSELECT = NULL, ENDSELECT = NULL, SIZE = NULL, NAME = NULL, STARTOPTION = NULL, SELETED = NULL, ENDOPTION = NULL, before = NULL, name = NULL, after = NULL, size = NULL, selected = NULL, options = NULL, multiple = NULL, isMultipleSelect = FALSE), FALSE)
HtmlSelect.jclinitDone <- FALSE
HtmlSelect.jclinit <- function() {
    if (!HtmlSelect.jclinitDone) {
        HtmlSelect.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlSelect.jfields <- function(this) {
    this$END <- ">"
    this$STARTSELECT <- "<SELECT "
    this$ENDSELECT <- "</SELECT>"
    this$SIZE <- "SIZE=\""
    this$NAME <- "NAME=\""
    this$STARTOPTION <- "<OPTION"
    this$SELETED <- "SELECTED"
    this$ENDOPTION <- "</OPTION>"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$multiple <- "multiple"
    this$isMultipleSelect <- FALSE
    invisible(NULL)
}

HtmlSelect.jinit_4 <- function(this, before, size, name, after) {
    HtmlTag.jinit_0(this)
    HtmlSelect.jfields(this)
        this$before <- before
        this$size <- size
        this$name <- name
        this$after <- after
        this$options <- BasicArrayListD.jnew_0()
    invisible(this)
}
HtmlSelect.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HtmlSelect.jclass); HtmlSelect.jinit_4(this, jp1, jp2, jp3, jp4); this }

HtmlSelect.jvm_addOption_1 <- function(this, key) {
        JR.send(this$options, "jm_add_1", key)
}
JR.defineMethod(HtmlSelect.jclass, "jm_addOption_1", HtmlSelect.jvm_addOption_1)

HtmlSelect.jvm_addOptions_1 <- function(this, fileName) {
        jcaught1 <- tryCatch({
            lineReader <- LineReader.jnew_1(fileName)
            while (JR.send(lineReader, "jm_hasNext_0")) {
                option <- JR.send(lineReader, "jm_next_0")
                JR.send(this, "jm_addOption_1", option)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this, "jm_addOption_1", "Error")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(HtmlSelect.jclass, "jm_addOptions_1", HtmlSelect.jvm_addOptions_1)

HtmlSelect.jvm_setSelected_1 <- function(this, selected) {
        this$selected <- selected
}
JR.defineMethod(HtmlSelect.jclass, "jm_setSelected_1", HtmlSelect.jvm_setSelected_1)

HtmlSelect.jvm_isMultiple_0 <- function(this) {
        return(this$isMultipleSelect)
}
JR.defineMethod(HtmlSelect.jclass, "jm_isMultiple_0", HtmlSelect.jvm_isMultiple_0)

HtmlSelect.jvm_setMultiple_1 <- function(this, value) {
        this$isMultipleSelect <- value
}
JR.defineMethod(HtmlSelect.jclass, "jm_setMultiple_1", HtmlSelect.jvm_setMultiple_1)

HtmlSelect.jvm_getOptions_0 <- function(this) {
        stringUtil <- StringUtil.jm_getInstance_0()
        result <- JR.get(stringUtil, "EMPTY_STRING")
        optionsArray <- JR.send(this$options, "jm_toArray_0")
        optionsSize <- JR.alength(optionsArray)
        {
            i <- 0
            while (i < optionsSize) {
            value <- JR.aget(optionsArray, i)
            if (!is.null(value) && JR.compareTo(value, JR.get(stringUtil, "EMPTY_STRING")) != 0) {
                result <- JR.concat(result, JR.str(this$STARTOPTION))
                result <- JR.concat(result, JR.str(this$END))
                result <- JR.concat(result, JR.str(value))
                result <- JR.concat(result, JR.str(this$ENDOPTION))
            }
                i <- JR.i32(i + 1)
            }
        }
        return(result)
}
JR.defineMethod(HtmlSelect.jclass, "jm_getOptions_0", HtmlSelect.jvm_getOptions_0)

HtmlSelect.jvm_toString_0 <- function(this) {
        stringUtil <- StringUtil.jm_getInstance_0()
        result <- JR.get(stringUtil, "EMPTY_STRING")
        attributeKeys <- JR.send(JR.send(this$otherAttributes, "jm_keySet_0"), "jm_toArray_0")
        attributeSize <- JR.alength(attributeKeys)
        result <- this$before
        result <- JR.concat(result, JR.str(this$STARTSELECT))
        result <- JR.concat(result, JR.str(this$NAME))
        result <- JR.concat(result, JR.str(this$name))
        result <- JR.concat(result, JR.str("\" "))
        result <- JR.concat(result, JR.str(this$SIZE))
        result <- JR.concat(result, JR.str(this$size))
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
        if (JR.send(this, "jm_isMultiple_0")) {
            result <- JR.concat(result, JR.str(JR.concat(JR.str(JR.concat(" ", JR.str(this$multiple))), " ")))
        }
        result <- JR.concat(result, JR.str(this$END))
        result <- JR.concat(result, JR.str(JR.send(this, "jm_getOptions_0")))
        result <- JR.concat(result, JR.str(this$ENDSELECT))
        result <- JR.concat(result, JR.str(this$after))
        return(result)
}
JR.defineMethod(HtmlSelect.jclass, "jm_toString_0", HtmlSelect.jvm_toString_0)



