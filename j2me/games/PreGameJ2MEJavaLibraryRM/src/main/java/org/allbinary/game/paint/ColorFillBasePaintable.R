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

ColorFillBasePaintable.jclass <- JR.newClass("ColorFillBasePaintable", function() Paintable.jclass, function() list(ColorCompositeInterface.jclass),
    list(basicColor = NULL, colorP = 0), FALSE)
ColorFillBasePaintable.jclinitDone <- FALSE
ColorFillBasePaintable.jclinit <- function() {
    if (!ColorFillBasePaintable.jclinitDone) {
        ColorFillBasePaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorFillBasePaintable.jfields <- function(this) {
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")
    invisible(NULL)
    invisible(NULL)
}

ColorFillBasePaintable.jinit_1 <- function(this, basicColor) {
    Paintable.jinit_0(this)
    ColorFillBasePaintable.jfields(this)
        JR.send(this, "jm_setBasicColorP_1", basicColor)
    invisible(this)
}
ColorFillBasePaintable.jnew_1 <- function(jp1) { this <- JR.newObject(ColorFillBasePaintable.jclass); ColorFillBasePaintable.jinit_1(this, jp1); this }

ColorFillBasePaintable.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
        JR.send(this, "jm_setColor_1", JR.send(JR.send(this, "jm_getBasicColorP_0"), "jm_intValue_0"))
}
JR.defineMethod(ColorFillBasePaintable.jclass, "jm_setBasicColorP_1", ColorFillBasePaintable.jvm_setBasicColorP_1)

ColorFillBasePaintable.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(ColorFillBasePaintable.jclass, "jm_getBasicColorP_0", ColorFillBasePaintable.jvm_getBasicColorP_0)

ColorFillBasePaintable.jvm_getColor_0 <- function(this) {
        return(this$colorP)
}
JR.defineMethod(ColorFillBasePaintable.jclass, "jm_getColor_0", ColorFillBasePaintable.jvm_getColor_0)

ColorFillBasePaintable.jvm_setColor_1 <- function(this, color) {
        this$colorP <- color
}
JR.defineMethod(ColorFillBasePaintable.jclass, "jm_setColor_1", ColorFillBasePaintable.jvm_setColor_1)

ColorFillBasePaintable.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(ColorFillBasePaintable.jclass, "jm_paint_1", ColorFillBasePaintable.jvm_paint_1)



