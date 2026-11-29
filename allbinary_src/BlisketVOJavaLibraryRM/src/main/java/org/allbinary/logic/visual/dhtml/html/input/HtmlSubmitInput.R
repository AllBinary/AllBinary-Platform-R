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

HtmlSubmitInput.jclass <- JR.newClass("HtmlSubmitInput", function() HtmlValueInput.jclass, function() list(),
    list(), FALSE)
HtmlSubmitInput.jclinitDone <- FALSE
HtmlSubmitInput.jclinit <- function() {
    if (!HtmlSubmitInput.jclinitDone) {
        HtmlSubmitInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HtmlSubmitInput.jfields <- function(this) {
    invisible(NULL)
}

HtmlSubmitInput.jinit_4 <- function(this, before, name, value, after) {
        HtmlValueInput.jinit_5(this, before, JR.get(HtmlInputData.jm_getInstance_0(), "SUBMIT"), name, value, after)
        HtmlSubmitInput.jfields(this)
    invisible(this)
}
HtmlSubmitInput.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HtmlSubmitInput.jclass); HtmlSubmitInput.jinit_4(this, jp1, jp2, jp3, jp4); this }



