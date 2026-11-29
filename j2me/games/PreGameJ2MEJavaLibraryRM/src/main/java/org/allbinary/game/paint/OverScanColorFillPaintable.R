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

OverScanColorFillPaintable.jclass <- JR.newClass("OverScanColorFillPaintable", function() ColorFillPaintable.jclass, function() list(),
    list(), FALSE)
OverScanColorFillPaintable.jclinitDone <- FALSE
OverScanColorFillPaintable.jclinit <- function() {
    if (!OverScanColorFillPaintable.jclinitDone) {
        OverScanColorFillPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OverScanColorFillPaintable.jfields <- function(this) {
    invisible(NULL)
}

OverScanColorFillPaintable.jinit_1 <- function(this, basicColor) {
        ColorFillPaintable.jinit_1(this, basicColor)
        OverScanColorFillPaintable.jfields(this)
    invisible(this)
}
OverScanColorFillPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(OverScanColorFillPaintable.jclass); OverScanColorFillPaintable.jinit_1(this, jp1); this }

OverScanColorFillPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(graphics, "jm_setColor_1", this$colorP)
        JR.send(graphics, "jm_fillRect_4", JR.i32(-JR.send(graphics, "jm_getClipX_0")), JR.i32(-JR.send(graphics, "jm_getClipY_0")), JR.i32(JR.send(this$displayInfoSingleton, "jm_getLastWidth_0") + (JR.imul(JR.send(graphics, "jm_getClipX_0"), 2))), JR.i32(JR.send(this$displayInfoSingleton, "jm_getLastHeight_0") + (JR.imul(JR.send(graphics, "jm_getClipY_0"), 2))))
}
JR.defineMethod(OverScanColorFillPaintable.jclass, "jm_paint_1", OverScanColorFillPaintable.jvm_paint_1)



