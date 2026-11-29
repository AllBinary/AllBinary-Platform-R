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

HtmlMetaData.jclass <- JR.newClass("HtmlMetaData", function() JObject.jclass, function() list(),
    list(NAME = NULL, LABEL = NULL, VALUE = NULL), FALSE)
HtmlMetaData.jcell_instance <- NULL
HtmlMetaData.jclinitDone <- FALSE
HtmlMetaData.jclinit <- function() {
    if (!HtmlMetaData.jclinitDone) {
        HtmlMetaData.jclinitDone <<- TRUE
        HtmlMetaData.jcell_instance <<- HtmlMetaData.jnew_0()
    }
    invisible(NULL)
}
HtmlMetaData.jstatic_instance <- function() { HtmlMetaData.jclinit(); HtmlMetaData.jcell_instance }
HtmlMetaData.jsetstatic_instance <- function(jvalue) { HtmlMetaData.jclinit(); HtmlMetaData.jcell_instance <<- jvalue; invisible(jvalue) }

HtmlMetaData.jfields <- function(this) {
    this$NAME <- "HTMLMETA_NAME"
    this$LABEL <- "HTMLMETA_LABEL"
    this$VALUE <- "meta"
    invisible(NULL)
}

HtmlMetaData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HtmlMetaData.jfields(this)
    invisible(this)
}
HtmlMetaData.jnew_0 <- function() { this <- JR.newObject(HtmlMetaData.jclass); HtmlMetaData.jinit_0(this); this }

HtmlMetaData.jm_getInstance_0 <- function() {
        return(HtmlMetaData.jstatic_instance())
}



