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
# package org.allbinary.graphics.color

ColorChangeEventHandler.jclass <- JR.newClass("ColorChangeEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
ColorChangeEventHandler.jcell_eventHandler <- NULL
ColorChangeEventHandler.jclinitDone <- FALSE
ColorChangeEventHandler.jclinit <- function() {
    if (!ColorChangeEventHandler.jclinitDone) {
        ColorChangeEventHandler.jclinitDone <<- TRUE
        ColorChangeEventHandler.jcell_eventHandler <<- ColorChangeEventHandler.jnew_0()
    }
    invisible(NULL)
}
ColorChangeEventHandler.jstatic_eventHandler <- function() { ColorChangeEventHandler.jclinit(); ColorChangeEventHandler.jcell_eventHandler }
ColorChangeEventHandler.jsetstatic_eventHandler <- function(jvalue) { ColorChangeEventHandler.jclinit(); ColorChangeEventHandler.jcell_eventHandler <<- jvalue; invisible(jvalue) }

ColorChangeEventHandler.jfields <- function(this) {
    invisible(NULL)
}

ColorChangeEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    ColorChangeEventHandler.jfields(this)
    invisible(this)
}
ColorChangeEventHandler.jnew_0 <- function() { this <- JR.newObject(ColorChangeEventHandler.jclass); ColorChangeEventHandler.jinit_0(this); this }

ColorChangeEventHandler.jm_getInstance_0 <- function() {
        return(ColorChangeEventHandler.jstatic_eventHandler())
}



