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
# package org.allbinary.logic.visual.dhtml.style.css

CssElementData.jclass <- JR.newClass("CssElementData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
CssElementData.jcell_instance <- NULL
CssElementData.jclinitDone <- FALSE
CssElementData.jclinit <- function() {
    if (!CssElementData.jclinitDone) {
        CssElementData.jclinitDone <<- TRUE
        CssElementData.jcell_instance <<- CssElementData.jnew_0()
    }
    invisible(NULL)
}
CssElementData.jstatic_instance <- function() { CssElementData.jclinit(); CssElementData.jcell_instance }
CssElementData.jsetstatic_instance <- function(jvalue) { CssElementData.jclinit(); CssElementData.jcell_instance <<- jvalue; invisible(jvalue) }

CssElementData.jfields <- function(this) {
    this$NAME <- "CSS_ELEMENT_NAME"
    invisible(NULL)
}

CssElementData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CssElementData.jfields(this)
    invisible(this)
}
CssElementData.jnew_0 <- function() { this <- JR.newObject(CssElementData.jclass); CssElementData.jinit_0(this); this }

CssElementData.jm_getInstance_0 <- function() {
        return(CssElementData.jstatic_instance())
}



