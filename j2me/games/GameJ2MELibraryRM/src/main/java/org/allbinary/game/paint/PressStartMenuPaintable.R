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

PressStartMenuPaintable.jclass <- JR.newClass("PressStartMenuPaintable", function() Paintable.jclass, function() list(UpdateMyFontInterface.jclass),
    list(displayInfo = NULL, PRESS_START = NULL, KEY_START = NULL, MENU_START = NULL, myFontProcessor = NULL, startString = NULL, timeDelayHelper = NULL, flash = FALSE, anchor = 0, beginWidth = 0, line = 0), FALSE)
PressStartMenuPaintable.jclinitDone <- FALSE
PressStartMenuPaintable.jclinit <- function() {
    if (!PressStartMenuPaintable.jclinitDone) {
        PressStartMenuPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PressStartMenuPaintable.jfields <- function(this) {
    this$displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
    this$PRESS_START <- "Press Screen To Start"
    this$KEY_START <- "Press or Click F2 To Begin"
    this$MENU_START <- "Press Start From The Menu To Begin"
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$startString <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(1100)
    invisible(NULL)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PressStartMenuPaintable.jinit_0 <- function(this) {
    Paintable.jinit_0(this)
    PressStartMenuPaintable.jfields(this)
        if (JR.send(TouchScreenFactory.jm_getInstance_0(), "jm_isTouch_0")) {
            this$startString <- this$PRESS_START
        } else if (AppletUtil.jm_isAppletLoader_1(this)) {
            this$startString <- this$KEY_START
        } else {
            this$startString <- this$MENU_START
        }
    invisible(this)
}
PressStartMenuPaintable.jnew_0 <- function() { this <- JR.newObject(PressStartMenuPaintable.jclass); PressStartMenuPaintable.jinit_0(this); this }

PressStartMenuPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$beginWidth <- (JR.shr(JR.send(JR.send(graphics, "jm_getFont_0"), "jm_stringWidth_1", this$startString), 1))
        this$line <- JR.i32((JR.imul(4, MyFontProcessor.jm_defaultCharWidth_1(font))) + (JR.shr(JR.send(font, "jm_getHeight_0"), 1)))
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(PressStartMenuPaintable.jclass, "jm_updateMeasurement_1", PressStartMenuPaintable.jvm_updateMeasurement_1)

PressStartMenuPaintable.jvm_paint_1 <- function(this, graphics) {
        if (JR.send(this$timeDelayHelper, "jm_isTimeTNT_0")) {
            if (JR.send(this, "jm_isFlash_0")) {
                JR.send(this, "jm_setFlash_1", FALSE)
            } else {
                JR.send(this, "jm_setFlash_1", TRUE)
            }
        }
        if (JR.send(this, "jm_isFlash_0")) {
            JR.send(this$myFontProcessor, "jm_process_1", graphics)
            JR.send(graphics, "jm_drawString_4", this$startString, JR.i32(JR.send(this$displayInfo, "jm_getLastHalfWidth_0") - this$beginWidth), JR.i32(JR.send(this$displayInfo, "jm_getLastHeight_0") - this$line), this$anchor)
        }
}
JR.defineMethod(PressStartMenuPaintable.jclass, "jm_paint_1", PressStartMenuPaintable.jvm_paint_1)

PressStartMenuPaintable.jvm_setFlash_1 <- function(this, flash) {
        this$flash <- flash
}
JR.defineMethod(PressStartMenuPaintable.jclass, "jm_setFlash_1", PressStartMenuPaintable.jvm_setFlash_1)

PressStartMenuPaintable.jvm_isFlash_0 <- function(this) {
        return(this$flash)
}
JR.defineMethod(PressStartMenuPaintable.jclass, "jm_isFlash_0", PressStartMenuPaintable.jvm_isFlash_0)



