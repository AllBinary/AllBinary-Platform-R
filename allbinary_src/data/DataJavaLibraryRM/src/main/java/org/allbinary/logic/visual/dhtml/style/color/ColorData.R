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
# package org.allbinary.logic.visual.dhtml.style.color

ColorData.jclass <- JR.newClass("ColorData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
ColorData.jcell_instance <- NULL
ColorData.jclinitDone <- FALSE
ColorData.jclinit <- function() {
    if (!ColorData.jclinitDone) {
        ColorData.jclinitDone <<- TRUE
        ColorData.jcell_instance <<- ColorData.jnew_0()
    }
    invisible(NULL)
}
ColorData.jstatic_instance <- function() { ColorData.jclinit(); ColorData.jcell_instance }
ColorData.jsetstatic_instance <- function(jvalue) { ColorData.jclinit(); ColorData.jcell_instance <<- jvalue; invisible(jvalue) }

ColorData.jfields <- function(this) {
    this$NAME <- "COLOR_NAME"
    invisible(NULL)
}

ColorData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorData.jfields(this)
    invisible(this)
}
ColorData.jnew_0 <- function() { this <- JR.newObject(ColorData.jclass); ColorData.jinit_0(this); this }

ColorData.jm_getInstance_0 <- function() {
        return(ColorData.jstatic_instance())
}



