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

HtmlRadioInput.jclass <- JR.newClass("HtmlRadioInput", function() HtmlValueInput.jclass, function() list(),
    list(CHECKED = NULL), FALSE)
HtmlRadioInput.jclinitDone <- FALSE
HtmlRadioInput.jclinit <- function() {
    if (!HtmlRadioInput.jclinitDone) {
        HtmlRadioInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlRadioInput.jfields <- function(this) {
    this$CHECKED <- "checked"
    invisible(NULL)
}

HtmlRadioInput.jinit_4 <- function(this, before, name, value, after) {
        HtmlValueInput.jinit_5(this, before, JR.get(HtmlInputData.jm_getInstance_0(), "RADIO"), name, value, after)
        HtmlRadioInput.jfields(this)
    invisible(this)
}
HtmlRadioInput.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HtmlRadioInput.jclass); HtmlRadioInput.jinit_4(this, jp1, jp2, jp3, jp4); this }

HtmlRadioInput.jvm_setSelected_0 <- function(this) {
        JR.sendSuper(HtmlRadioInput.jclass, this, "jm_addAttribute_2", this$CHECKED, JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_STRING"))
}
JR.defineMethod(HtmlRadioInput.jclass, "jm_setSelected_0", HtmlRadioInput.jvm_setSelected_0)



