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

HtmlMetaAttributeValuesData.jclass <- JR.newClass("HtmlMetaAttributeValuesData", function() JObject.jclass, function() list(),
    list(ABSTRACT = NULL, DESCRIPTION = NULL, KEYWORDS = NULL), FALSE)
HtmlMetaAttributeValuesData.jcell_instance <- NULL
HtmlMetaAttributeValuesData.jclinitDone <- FALSE
HtmlMetaAttributeValuesData.jclinit <- function() {
    if (!HtmlMetaAttributeValuesData.jclinitDone) {
        HtmlMetaAttributeValuesData.jclinitDone <<- TRUE
        HtmlMetaAttributeValuesData.jcell_instance <<- HtmlMetaAttributeValuesData.jnew_0()
    }
    invisible(NULL)
}
HtmlMetaAttributeValuesData.jstatic_instance <- function() { HtmlMetaAttributeValuesData.jclinit(); HtmlMetaAttributeValuesData.jcell_instance }
HtmlMetaAttributeValuesData.jsetstatic_instance <- function(jvalue) { HtmlMetaAttributeValuesData.jclinit(); HtmlMetaAttributeValuesData.jcell_instance <<- jvalue; invisible(jvalue) }

HtmlMetaAttributeValuesData.jfields <- function(this) {
    this$ABSTRACT <- "abstract"
    this$DESCRIPTION <- "description"
    this$KEYWORDS <- "keywords"
    invisible(NULL)
}

HtmlMetaAttributeValuesData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HtmlMetaAttributeValuesData.jfields(this)
    invisible(this)
}
HtmlMetaAttributeValuesData.jnew_0 <- function() { this <- JR.newObject(HtmlMetaAttributeValuesData.jclass); HtmlMetaAttributeValuesData.jinit_0(this); this }

HtmlMetaAttributeValuesData.jm_getInstance_0 <- function() {
        return(HtmlMetaAttributeValuesData.jstatic_instance())
}



