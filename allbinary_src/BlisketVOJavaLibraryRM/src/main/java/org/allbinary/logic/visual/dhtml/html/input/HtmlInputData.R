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

HtmlInputData.jclass <- JR.newClass("HtmlInputData", function() JObject.jclass, function() list(),
    list(TEXT = NULL, RADIO = NULL, CHECKBOX = NULL, HIDDEN = NULL, IMAGE = NULL, PASSWORD = NULL, RESET = NULL, SUBMIT = NULL, TYPES = NULL), FALSE)
HtmlInputData.jcell_instance <- NULL
HtmlInputData.jclinitDone <- FALSE
HtmlInputData.jclinit <- function() {
    if (!HtmlInputData.jclinitDone) {
        HtmlInputData.jclinitDone <<- TRUE
        HtmlInputData.jcell_instance <<- HtmlInputData.jnew_0()
    }
    invisible(NULL)
}
HtmlInputData.jstatic_instance <- function() { HtmlInputData.jclinit(); HtmlInputData.jcell_instance }
HtmlInputData.jsetstatic_instance <- function(jvalue) { HtmlInputData.jclinit(); HtmlInputData.jcell_instance <<- jvalue; invisible(jvalue) }

HtmlInputData.jfields <- function(this) {
    this$TEXT <- "text"
    this$RADIO <- "radio"
    this$CHECKBOX <- "checkbox"
    this$HIDDEN <- "hidden"
    this$IMAGE <- "image"
    this$PASSWORD <- "password"
    this$RESET <- "reset"
    this$SUBMIT <- "submit"
    this$TYPES <- JR.arrayOf(list(), this$TEXT, this$RADIO, this$CHECKBOX, this$HIDDEN, this$IMAGE, this$PASSWORD, this$RADIO, this$RESET, this$SUBMIT)
    invisible(NULL)
}
HtmlInputData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HtmlInputData.jfields(this)
    invisible(this)
}
HtmlInputData.jnew_0 <- function() { this <- JR.newObject(HtmlInputData.jclass); HtmlInputData.jinit_0(this); this }

HtmlInputData.jm_getInstance_0 <- function() {
        return(HtmlInputData.jstatic_instance())
}



