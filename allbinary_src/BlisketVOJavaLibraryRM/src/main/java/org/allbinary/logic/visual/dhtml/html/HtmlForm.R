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
# package org.allbinary.logic.visual.dhtml.html

HtmlForm.jclass <- JR.newClass("HtmlForm", function() JObject.jclass, function() list(),
    list(FORMBEGIN = NULL, END = NULL, FORMEND = NULL, ACTION = NULL, GET = NULL, POST = NULL, METHODS = NULL, METHOD = NULL, method = NULL, action = NULL, inputs = NULL), FALSE)
HtmlForm.jclinitDone <- FALSE
HtmlForm.jclinit <- function() {
    if (!HtmlForm.jclinitDone) {
        HtmlForm.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlForm.jfields <- function(this) {
    this$FORMBEGIN <- "<form "
    this$END <- ">"
    this$FORMEND <- "</form>"
    this$ACTION <- "ACTION=\""
    this$GET <- "GET\""
    this$POST <- "POST\""
    this$METHODS <- JR.arrayOf(list(), this$GET, this$POST)
    this$METHOD <- "METHOD=\""
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HtmlForm.jinit_1 <- function(this, action) {
    JObject.jinit_0(this)
    HtmlForm.jfields(this)
        this$action <- action
        this$inputs <- BasicArrayListD.jnew_0()
    invisible(this)
}
HtmlForm.jnew_1 <- function(jp1) { this <- JR.newObject(HtmlForm.jclass); HtmlForm.jinit_1(this, jp1); this }

HtmlForm.jvm_setPost_0 <- function(this) {
        this$method <- this$POST
}
JR.defineMethod(HtmlForm.jclass, "jm_setPost_0", HtmlForm.jvm_setPost_0)

HtmlForm.jvm_setGet_0 <- function(this) {
        this$method <- this$GET
}
JR.defineMethod(HtmlForm.jclass, "jm_setGet_0", HtmlForm.jvm_setGet_0)

HtmlForm.jvm_addInput_1 <- function(this, htmlInput) {
        JR.send(this$inputs, "jm_add_1", htmlInput)
}
JR.defineMethod(HtmlForm.jclass, "jm_addInput_1", HtmlForm.jvm_addInput_1)

HtmlForm.jvm_addTable_1 <- function(this, htmlTable) {
        JR.send(this$inputs, "jm_add_1", htmlTable)
}
JR.defineMethod(HtmlForm.jclass, "jm_addTable_1", HtmlForm.jvm_addTable_1)

HtmlForm.jvm_toString_0 <- function(this) {
        stringUtil <- StringUtil.jm_getInstance_0()
        result <- JR.get(stringUtil, "EMPTY_STRING")
        inputArray <- JR.send(this$inputs, "jm_toArray_0")
        inputSize <- JR.alength(inputArray)
        result <- this$FORMBEGIN
        result <- JR.concat(result, JR.str(this$METHOD))
        result <- JR.concat(result, JR.str(this$method))
        result <- JR.concat(result, JR.str("\" "))
        result <- JR.concat(result, JR.str(this$ACTION))
        result <- JR.concat(result, JR.str(this$action))
        result <- JR.concat(result, JR.str("\" "))
        result <- JR.concat(result, JR.str(this$END))
        {
            i <- 0
            while (i < inputSize) {
            result <- JR.concat(result, JR.str(JR.toString(JR.aget(inputArray, i))))
            result <- JR.concat(result, JR.str(" "))
                i <- JR.i32(i + 1)
            }
        }
        result <- JR.concat(result, JR.str(this$FORMEND))
        return(result)
}
JR.defineMethod(HtmlForm.jclass, "jm_toString_0", HtmlForm.jvm_toString_0)



