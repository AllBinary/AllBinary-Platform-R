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

#SwtToJ2ME
FullScreenPaintable.jclass <- JR.newClass("FullScreenPaintable", function() Paintable.jclass, function() list(UpdateMyFontInterface.jclass),
    list(displayInfo = NULL, myFontProcessor = NULL, FULLSCREEN_TEXT = NULL, anchor = 0, Y = 0, beginWidth = 0), FALSE)
FullScreenPaintable.jclinitDone <- FALSE
FullScreenPaintable.jclinit <- function() {
    if (!FullScreenPaintable.jclinitDone) {
        FullScreenPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FullScreenPaintable.jfields <- function(this) {
    this$displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$FULLSCREEN_TEXT <- "F11 - Toggle Fullscreen"
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

FullScreenPaintable.jinit_0 <- function(this) {
    Paintable.jinit_0(this)
    FullScreenPaintable.jfields(this)
    invisible(this)
}
FullScreenPaintable.jnew_0 <- function() { this <- JR.newObject(FullScreenPaintable.jclass); FullScreenPaintable.jinit_0(this); this }

FullScreenPaintable.jm_getInstance_0 <- function() {
        return(FullScreenPaintable.jnew_0())
}

FullScreenPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$Y <- JR.imul(4, JR.send(font, "jm_getHeight_0"))
        this$beginWidth <- (JR.shr(JR.send(font, "jm_stringWidth_1", this$FULLSCREEN_TEXT), 1))
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(FullScreenPaintable.jclass, "jm_updateMeasurement_1", FullScreenPaintable.jvm_updateMeasurement_1)

FullScreenPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        halfWidth <- JR.send(this$displayInfo, "jm_getLastHalfWidth_0")
        height <- JR.send(this$displayInfo, "jm_getLastHeight_0")
        JR.send(graphics, "jm_drawString_4", this$FULLSCREEN_TEXT, JR.i32(halfWidth - this$beginWidth), JR.i32(height - this$Y), this$anchor)
}
JR.defineMethod(FullScreenPaintable.jclass, "jm_paint_1", FullScreenPaintable.jvm_paint_1)



