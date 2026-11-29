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

CssPropertyData.jclass <- JR.newClass("CssPropertyData", function() JObject.jclass, function() list(),
    list(NAME = NULL, VALUES = NULL), FALSE)
CssPropertyData.jcell_instance <- NULL
CssPropertyData.jclinitDone <- FALSE
CssPropertyData.jclinit <- function() {
    if (!CssPropertyData.jclinitDone) {
        CssPropertyData.jclinitDone <<- TRUE
        CssPropertyData.jcell_instance <<- CssPropertyData.jnew_0()
    }
    invisible(NULL)
}
CssPropertyData.jstatic_instance <- function() { CssPropertyData.jclinit(); CssPropertyData.jcell_instance }
CssPropertyData.jsetstatic_instance <- function(jvalue) { CssPropertyData.jclinit(); CssPropertyData.jcell_instance <<- jvalue; invisible(jvalue) }

CssPropertyData.jfields <- function(this) {
    this$NAME <- "CSS_PROPERTY_NAME"
    this$VALUES <- "CSS_PROPERTY_VALUES"
    invisible(NULL)
}

CssPropertyData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CssPropertyData.jfields(this)
    invisible(this)
}
CssPropertyData.jnew_0 <- function() { this <- JR.newObject(CssPropertyData.jclass); CssPropertyData.jinit_0(this); this }

CssPropertyData.jm_getInstance_0 <- function() {
        return(CssPropertyData.jstatic_instance())
}



