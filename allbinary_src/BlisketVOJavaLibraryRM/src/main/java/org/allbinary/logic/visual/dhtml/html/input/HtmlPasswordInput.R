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

HtmlPasswordInput.jclass <- JR.newClass("HtmlPasswordInput", function() HtmlLengthInput.jclass, function() list(),
    list(), FALSE)
HtmlPasswordInput.jclinitDone <- FALSE
HtmlPasswordInput.jclinit <- function() {
    if (!HtmlPasswordInput.jclinitDone) {
        HtmlPasswordInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlPasswordInput.jfields <- function(this) {
    invisible(NULL)
}

HtmlPasswordInput.jinit_4 <- function(this, before, name, value, after) {
        HtmlLengthInput.jinit_5(this, before, JR.get(HtmlInputData.jm_getInstance_0(), "PASSWORD"), name, value, after)
        HtmlPasswordInput.jfields(this)
        JR.send(this, "jm_setSize_1", 32)
        JR.send(this, "jm_setMaxLength_1", 128)
    invisible(this)
}
HtmlPasswordInput.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HtmlPasswordInput.jclass); HtmlPasswordInput.jinit_4(this, jp1, jp2, jp3, jp4); this }



