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

HtmlMetaAttributesData.jclass <- JR.newClass("HtmlMetaAttributesData", function() JObject.jclass, function() list(),
    list(NAME_VALUE = NULL, HTTP_EQUIV_VALUE = NULL), FALSE)
HtmlMetaAttributesData.jcell_instance <- NULL
HtmlMetaAttributesData.jclinitDone <- FALSE
HtmlMetaAttributesData.jclinit <- function() {
    if (!HtmlMetaAttributesData.jclinitDone) {
        HtmlMetaAttributesData.jclinitDone <<- TRUE
        HtmlMetaAttributesData.jcell_instance <<- HtmlMetaAttributesData.jnew_0()
    }
    invisible(NULL)
}
HtmlMetaAttributesData.jstatic_instance <- function() { HtmlMetaAttributesData.jclinit(); HtmlMetaAttributesData.jcell_instance }
HtmlMetaAttributesData.jsetstatic_instance <- function(jvalue) { HtmlMetaAttributesData.jclinit(); HtmlMetaAttributesData.jcell_instance <<- jvalue; invisible(jvalue) }

HtmlMetaAttributesData.jfields <- function(this) {
    this$NAME_VALUE <- "name"
    this$HTTP_EQUIV_VALUE <- "http-equiv"
    invisible(NULL)
}

HtmlMetaAttributesData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HtmlMetaAttributesData.jfields(this)
    invisible(this)
}
HtmlMetaAttributesData.jnew_0 <- function() { this <- JR.newObject(HtmlMetaAttributesData.jclass); HtmlMetaAttributesData.jinit_0(this); this }

HtmlMetaAttributesData.jm_getInstance_0 <- function() {
        return(HtmlMetaAttributesData.jstatic_instance())
}



