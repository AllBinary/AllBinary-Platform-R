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

ColorFillPaintableFactory.jclass <- JR.newClass("ColorFillPaintableFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ColorFillPaintableFactory.jcell_instance <- NULL
ColorFillPaintableFactory.jclinitDone <- FALSE
ColorFillPaintableFactory.jclinit <- function() {
    if (!ColorFillPaintableFactory.jclinitDone) {
        ColorFillPaintableFactory.jclinitDone <<- TRUE
        ColorFillPaintableFactory.jcell_instance <<- ColorFillPaintableFactory.jnew_0()
    }
    invisible(NULL)
}
ColorFillPaintableFactory.jstatic_instance <- function() { ColorFillPaintableFactory.jclinit(); ColorFillPaintableFactory.jcell_instance }
ColorFillPaintableFactory.jsetstatic_instance <- function(jvalue) { ColorFillPaintableFactory.jclinit(); ColorFillPaintableFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ColorFillPaintableFactory.jfields <- function(this) {
    invisible(NULL)
}
ColorFillPaintableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorFillPaintableFactory.jfields(this)
    invisible(this)
}
ColorFillPaintableFactory.jnew_0 <- function() { this <- JR.newObject(ColorFillPaintableFactory.jclass); ColorFillPaintableFactory.jinit_0(this); this }

ColorFillPaintableFactory.jm_getInstance_0 <- function() {
        return(ColorFillPaintableFactory.jstatic_instance())
}

ColorFillPaintableFactory.jvm_getInstance_2 <- function(this, basicColor, forThreedCanvas) {
        operatingSystem <- JR.send(OperatingSystemFactory.jm_getInstance_0(), "jm_getOperatingSystemInstance_0")
        if (JR.send(operatingSystem, "jm_isOverScan_0")) {
            return(OverScanColorFillPaintable.jnew_1(basicColor))
        } else {
            return(ColorFillPaintable.jnew_1(basicColor))
        }
}
JR.defineMethod(ColorFillPaintableFactory.jclass, "jm_getInstance_2", ColorFillPaintableFactory.jvm_getInstance_2)



