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
# package org.allbinary.logic.visual.dhtml.html.head.meta

HtmlMetasData.jclass <- JR.newClass("HtmlMetasData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
HtmlMetasData.jcell_instance <- NULL
HtmlMetasData.jclinitDone <- FALSE
HtmlMetasData.jclinit <- function() {
    if (!HtmlMetasData.jclinitDone) {
        HtmlMetasData.jclinitDone <<- TRUE
        HtmlMetasData.jcell_instance <<- HtmlMetasData.jnew_0()
    }
    invisible(NULL)
}
HtmlMetasData.jstatic_instance <- function() { HtmlMetasData.jclinit(); HtmlMetasData.jcell_instance }
HtmlMetasData.jsetstatic_instance <- function(jvalue) { HtmlMetasData.jclinit(); HtmlMetasData.jcell_instance <<- jvalue; invisible(jvalue) }

HtmlMetasData.jfields <- function(this) {
    this$NAME <- "HTMLMETAS_NAME"
    invisible(NULL)
}

HtmlMetasData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HtmlMetasData.jfields(this)
    invisible(this)
}
HtmlMetasData.jnew_0 <- function() { this <- JR.newObject(HtmlMetasData.jclass); HtmlMetasData.jinit_0(this); this }

HtmlMetasData.jm_getInstance_0 <- function() {
        return(HtmlMetasData.jstatic_instance())
}



