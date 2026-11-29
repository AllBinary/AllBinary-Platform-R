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

HtmlLengthInput.jclass <- JR.newClass("HtmlLengthInput", function() HtmlValueInput.jclass, function() list(),
    list(MAXLENGTH = NULL, SIZE = NULL, length = NULL, size = NULL), FALSE)
HtmlLengthInput.jclinitDone <- FALSE
HtmlLengthInput.jclinit <- function() {
    if (!HtmlLengthInput.jclinitDone) {
        HtmlLengthInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlLengthInput.jfields <- function(this) {
    this$MAXLENGTH <- "MAXLENGTH"
    this$SIZE <- "SIZE"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HtmlLengthInput.jinit_5 <- function(this, before, type, name, value, after) {
        HtmlValueInput.jinit_5(this, before, type, name, value, after)
        HtmlLengthInput.jfields(this)
    invisible(this)
}
HtmlLengthInput.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(HtmlLengthInput.jclass); HtmlLengthInput.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

HtmlLengthInput.jvm_setMaxLength_1 <- function(this, length) {
        JR.alength(this) <- JR.newString(JR.toString(length))
        JR.send(this, "jm_addAttribute_2", this$MAXLENGTH, JR.alength(this))
}
JR.defineMethod(HtmlLengthInput.jclass, "jm_setMaxLength_1", HtmlLengthInput.jvm_setMaxLength_1)

HtmlLengthInput.jvm_setSize_1 <- function(this, size) {
        this$size <- JR.newString(JR.toString(size))
        JR.send(this, "jm_addAttribute_2", this$MAXLENGTH, this$size)
}
JR.defineMethod(HtmlLengthInput.jclass, "jm_setSize_1", HtmlLengthInput.jvm_setSize_1)



