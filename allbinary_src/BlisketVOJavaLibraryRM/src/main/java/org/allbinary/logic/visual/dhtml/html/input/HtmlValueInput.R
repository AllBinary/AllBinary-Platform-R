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

HtmlValueInput.jclass <- JR.newClass("HtmlValueInput", function() HtmlInput.jclass, function() list(),
    list(value = NULL, VALUE = NULL), FALSE)
HtmlValueInput.jclinitDone <- FALSE
HtmlValueInput.jclinit <- function() {
    if (!HtmlValueInput.jclinitDone) {
        HtmlValueInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlValueInput.jfields <- function(this) {
    invisible(NULL)
    this$VALUE <- "VALUE"
    invisible(NULL)
}

HtmlValueInput.jinit_5 <- function(this, before, type, name, value, after) {
        HtmlInput.jinit_4(this, before, type, name, after)
        HtmlValueInput.jfields(this)
        stringUtil <- StringUtil.jm_getInstance_0()
        this$value <- JR.get(stringUtil, "EMPTY_STRING")
        JR.send(this, "jm_addAttribute_2", this$VALUE, value)
    invisible(this)
}
HtmlValueInput.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(HtmlValueInput.jclass); HtmlValueInput.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }



