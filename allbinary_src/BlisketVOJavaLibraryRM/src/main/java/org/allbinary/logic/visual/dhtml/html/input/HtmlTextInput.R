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

HtmlTextInput.jclass <- JR.newClass("HtmlTextInput", function() HtmlLengthInput.jclass, function() list(),
    list(), FALSE)
HtmlTextInput.jclinitDone <- FALSE
HtmlTextInput.jclinit <- function() {
    if (!HtmlTextInput.jclinitDone) {
        HtmlTextInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlTextInput.jfields <- function(this) {
    invisible(NULL)
}

HtmlTextInput.jinit_4 <- function(this, before, name, value, after) {
        HtmlLengthInput.jinit_5(this, before, JR.get(HtmlInputData.jm_getInstance_0(), "TEXT"), name, value, after)
        HtmlTextInput.jfields(this)
        JR.send(this, "jm_setSize_1", 19)
        JR.send(this, "jm_setMaxLength_1", 60)
    invisible(this)
}
HtmlTextInput.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HtmlTextInput.jclass); HtmlTextInput.jinit_4(this, jp1, jp2, jp3, jp4); this }



