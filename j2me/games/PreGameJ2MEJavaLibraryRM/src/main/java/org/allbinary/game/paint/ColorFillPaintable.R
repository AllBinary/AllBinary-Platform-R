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
# package org.allbinary.game.paint

ColorFillPaintable.jclass <- JR.newClass("ColorFillPaintable", function() ColorFillBasePaintable.jclass, function() list(),
    list(displayInfoSingleton = NULL), FALSE)
ColorFillPaintable.jclinitDone <- FALSE
ColorFillPaintable.jclinit <- function() {
    if (!ColorFillPaintable.jclinitDone) {
        ColorFillPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorFillPaintable.jfields <- function(this) {
    this$displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
    invisible(NULL)
}

ColorFillPaintable.jinit_1 <- function(this, basicColor) {
        ColorFillBasePaintable.jinit_1(this, basicColor)
        ColorFillPaintable.jfields(this)
    invisible(this)
}
ColorFillPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(ColorFillPaintable.jclass); ColorFillPaintable.jinit_1(this, jp1); this }

ColorFillPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(graphics, "jm_setColor_1", this$colorP)
        JR.send(graphics, "jm_fillRect_4", 0, 0, JR.send(this$displayInfoSingleton, "jm_getLastWidth_0"), JR.send(this$displayInfoSingleton, "jm_getLastHeight_0"))
}
JR.defineMethod(ColorFillPaintable.jclass, "jm_paint_1", ColorFillPaintable.jvm_paint_1)



