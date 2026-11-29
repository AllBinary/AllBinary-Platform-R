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

HtmlMetaAttributeDataFactory.jclass <- JR.newClass("HtmlMetaAttributeDataFactory", function() JObject.jclass, function() list(),
    list(NAME = NULL, HTTP_EQUIV = NULL, CONTENT = NULL), FALSE)
HtmlMetaAttributeDataFactory.jcell_instance <- NULL
HtmlMetaAttributeDataFactory.jclinitDone <- FALSE
HtmlMetaAttributeDataFactory.jclinit <- function() {
    if (!HtmlMetaAttributeDataFactory.jclinitDone) {
        HtmlMetaAttributeDataFactory.jclinitDone <<- TRUE
        HtmlMetaAttributeDataFactory.jcell_instance <<- HtmlMetaAttributeDataFactory.jnew_0()
    }
    invisible(NULL)
}
HtmlMetaAttributeDataFactory.jstatic_instance <- function() { HtmlMetaAttributeDataFactory.jclinit(); HtmlMetaAttributeDataFactory.jcell_instance }
HtmlMetaAttributeDataFactory.jsetstatic_instance <- function(jvalue) { HtmlMetaAttributeDataFactory.jclinit(); HtmlMetaAttributeDataFactory.jcell_instance <<- jvalue; invisible(jvalue) }

HtmlMetaAttributeDataFactory.jfields <- function(this) {
    this$NAME <- HtmlMetaAttributeData.jnew_2(0, "HTMLMETA_ATTRIBUTE_NAME")
    this$HTTP_EQUIV <- HtmlMetaAttributeData.jnew_2(1, "HTMLMETA_ATTRIBUTE_HTTPEQUIV")
    this$CONTENT <- HtmlMetaAttributeData.jnew_2(2, "HTMLMETA_ATTRIBUTE_CONTENT")
    invisible(NULL)
}

HtmlMetaAttributeDataFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HtmlMetaAttributeDataFactory.jfields(this)
    invisible(this)
}
HtmlMetaAttributeDataFactory.jnew_0 <- function() { this <- JR.newObject(HtmlMetaAttributeDataFactory.jclass); HtmlMetaAttributeDataFactory.jinit_0(this); this }

HtmlMetaAttributeDataFactory.jm_getInstance_0 <- function() {
        return(HtmlMetaAttributeDataFactory.jstatic_instance())
}



