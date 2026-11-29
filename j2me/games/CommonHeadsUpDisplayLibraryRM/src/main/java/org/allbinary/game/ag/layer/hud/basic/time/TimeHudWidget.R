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
# package org.allbinary.game.ag.layer.hud.basic.time

TimeHudWidget.jclass <- JR.newClass("TimeHudWidget", function() BasicHud.jclass, function() list(),
    list(TIME_STRING = NULL, TIME_CHAR_ARRAY = NULL, offset = 0, string = NULL, totalDigits = 0, timer = NULL), FALSE)
TimeHudWidget.jclinitDone <- FALSE
TimeHudWidget.jclinit <- function() {
    if (!TimeHudWidget.jclinitDone) {
        TimeHudWidget.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TimeHudWidget.jfields <- function(this) {
    this$TIME_STRING <- "Time "
    this$TIME_CHAR_ARRAY <- JR.arrayOf(numeric(0), utf8ToInt("T"), utf8ToInt("i"), utf8ToInt("m"), utf8ToInt("e"), 32)
    invisible(NULL)
    this$string <- JR.get(PrimitiveLongSingleton.jm_getInstance_0(), "ZERO")
    this$totalDigits <- 1
    invisible(NULL)
    invisible(NULL)
}

TimeHudWidget.jinit_5 <- function(this, location, direction, bufferZone, basicColor, timer) {
        BasicHud.jinit_4(this, location, direction, bufferZone, basicColor)
        TimeHudWidget.jfields(this)
        this$timer <- timer
        JR.send(this, "jm_set_0")
        this$updateMaxHeight <- 14
    invisible(this)
}
TimeHudWidget.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(TimeHudWidget.jclass); TimeHudWidget.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

TimeHudWidget.jm_getInstance_4 <- function(location, direction, basicColor, timer) {
        return(TimeHudWidget.jnew_5(location, direction, 2, basicColor, timer))
}

TimeHudWidget.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$updateMaxWidth <- JR.imul(JR.send(font, "jm_getSize_0"), 5)
        this$offset <- JR.i32(JR.send(font, "jm_stringWidth_1", this$TIME_STRING) + MyFontProcessor.jm_defaultStringWidth_2(font, 3))
        JR.sendSuper(TimeHudWidget.jclass, this, "jm_updateMeasurement_1", graphics)
}
JR.defineMethod(TimeHudWidget.jclass, "jm_updateMeasurement_1", TimeHudWidget.jvm_updateMeasurement_1)

TimeHudWidget.jvm_update_0 <- function(this) {
        JR.send(this$timer, "jm_update_0")
        JR.send(this, "jm_set_0")
}
JR.defineMethod(TimeHudWidget.jclass, "jm_update_0", TimeHudWidget.jvm_update_0)

TimeHudWidget.jvm_set_0 <- function(this) {
        this$string <- JR.send(this$timer, "jm_getTimeChars_0")
        this$totalDigits <- JR.send(this$timer, "jm_getCurrentTotalDigits_0")
}
JR.defineMethod(TimeHudWidget.jclass, "jm_set_0", TimeHudWidget.jvm_set_0)

TimeHudWidget.jvm_getTimer_0 <- function(this) {
        return(this$timer)
}
JR.defineMethod(TimeHudWidget.jclass, "jm_getTimer_0", TimeHudWidget.jvm_getTimer_0)

TimeHudWidget.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(TimeHudWidget.jclass, this, "jm_paintDX_8", graphics, this$TIME_CHAR_ARRAY, 0, JR.alength(this$TIME_CHAR_ARRAY), this$string, 0, this$totalDigits, this$offset)
}
JR.defineMethod(TimeHudWidget.jclass, "jm_paint_1", TimeHudWidget.jvm_paint_1)



