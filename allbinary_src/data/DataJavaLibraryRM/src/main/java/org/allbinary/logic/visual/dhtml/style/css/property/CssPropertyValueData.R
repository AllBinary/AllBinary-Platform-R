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
# package org.allbinary.logic.visual.dhtml.style.css.property

CssPropertyValueData.jclass <- JR.newClass("CssPropertyValueData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
CssPropertyValueData.jcell_instance <- NULL
CssPropertyValueData.jclinitDone <- FALSE
CssPropertyValueData.jclinit <- function() {
    if (!CssPropertyValueData.jclinitDone) {
        CssPropertyValueData.jclinitDone <<- TRUE
        CssPropertyValueData.jcell_instance <<- CssPropertyValueData.jnew_0()
    }
    invisible(NULL)
}
CssPropertyValueData.jstatic_instance <- function() { CssPropertyValueData.jclinit(); CssPropertyValueData.jcell_instance }
CssPropertyValueData.jsetstatic_instance <- function(jvalue) { CssPropertyValueData.jclinit(); CssPropertyValueData.jcell_instance <<- jvalue; invisible(jvalue) }

CssPropertyValueData.jfields <- function(this) {
    this$NAME <- "CSS_PROPERTY_VALUE"
    invisible(NULL)
}

CssPropertyValueData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CssPropertyValueData.jfields(this)
    invisible(this)
}
CssPropertyValueData.jnew_0 <- function() { this <- JR.newObject(CssPropertyValueData.jclass); CssPropertyValueData.jinit_0(this); this }

CssPropertyValueData.jm_getInstance_0 <- function() {
        return(CssPropertyValueData.jstatic_instance())
}



