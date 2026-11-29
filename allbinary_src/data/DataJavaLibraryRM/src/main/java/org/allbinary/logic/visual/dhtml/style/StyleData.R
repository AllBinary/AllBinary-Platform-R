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

StyleData.jclass <- JR.newClass("StyleData", function() JObject.jclass, function() list(),
    list(NAME = NULL, NAMEMAXLEN = 0), FALSE)
StyleData.jcell_instance <- NULL
StyleData.jclinitDone <- FALSE
StyleData.jclinit <- function() {
    if (!StyleData.jclinitDone) {
        StyleData.jclinitDone <<- TRUE
        StyleData.jcell_instance <<- StyleData.jnew_0()
    }
    invisible(NULL)
}
StyleData.jstatic_instance <- function() { StyleData.jclinit(); StyleData.jcell_instance }
StyleData.jsetstatic_instance <- function(jvalue) { StyleData.jclinit(); StyleData.jcell_instance <<- jvalue; invisible(jvalue) }

StyleData.jfields <- function(this) {
    this$NAME <- "STYLE_NAME"
    this$NAMEMAXLEN <- 255
    invisible(NULL)
}

StyleData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StyleData.jfields(this)
    invisible(this)
}
StyleData.jnew_0 <- function() { this <- JR.newObject(StyleData.jclass); StyleData.jinit_0(this); this }

StyleData.jm_getInstance_0 <- function() {
        return(StyleData.jstatic_instance())
}



