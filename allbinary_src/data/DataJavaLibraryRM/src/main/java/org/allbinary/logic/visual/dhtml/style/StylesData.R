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
# package org.allbinary.logic.visual.dhtml.style

StylesData.jclass <- JR.newClass("StylesData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
StylesData.jcell_instance <- NULL
StylesData.jclinitDone <- FALSE
StylesData.jclinit <- function() {
    if (!StylesData.jclinitDone) {
        StylesData.jclinitDone <<- TRUE
        StylesData.jcell_instance <<- StylesData.jnew_0()
    }
    invisible(NULL)
}
StylesData.jstatic_instance <- function() { StylesData.jclinit(); StylesData.jcell_instance }
StylesData.jsetstatic_instance <- function(jvalue) { StylesData.jclinit(); StylesData.jcell_instance <<- jvalue; invisible(jvalue) }

StylesData.jfields <- function(this) {
    this$NAME <- "STYLES_NAME"
    invisible(NULL)
}

StylesData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StylesData.jfields(this)
    invisible(this)
}
StylesData.jnew_0 <- function() { this <- JR.newObject(StylesData.jclass); StylesData.jinit_0(this); this }

StylesData.jm_getInstance_0 <- function() {
        return(StylesData.jstatic_instance())
}



