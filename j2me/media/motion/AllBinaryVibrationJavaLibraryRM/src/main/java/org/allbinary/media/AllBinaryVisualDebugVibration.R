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
# package org.allbinary.media

AllBinaryVisualDebugVibration.jclass <- JR.newClass("AllBinaryVisualDebugVibration", function() AllBinaryVibrationME.jclass, function() list(UpdateMyFontInterface.jclass),
    list(displayInfoSingleton = NULL, timeDelayHelper = NULL, VIBRATING = NULL, myFontProcessor = NULL, anchor = 0, width = 0), FALSE)
AllBinaryVisualDebugVibration.jclinitDone <- FALSE
AllBinaryVisualDebugVibration.jclinit <- function() {
    if (!AllBinaryVisualDebugVibration.jclinitDone) {
        AllBinaryVisualDebugVibration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryVisualDebugVibration.jfields <- function(this) {
    this$displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(Integer.jstatic_MAX_VALUE())
    this$VIBRATING <- "Vibrating"
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
    invisible(NULL)
}
AllBinaryVisualDebugVibration.jinit_0 <- function(this) {
    AllBinaryVibrationME.jinit_0(this)
    AllBinaryVisualDebugVibration.jfields(this)
    invisible(this)
}
AllBinaryVisualDebugVibration.jnew_0 <- function() { this <- JR.newObject(AllBinaryVisualDebugVibration.jclass); AllBinaryVisualDebugVibration.jinit_0(this); this }

AllBinaryVisualDebugVibration.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$width <- JR.send(font, "jm_stringWidth_1", this$VIBRATING)
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(AllBinaryVisualDebugVibration.jclass, "jm_updateMeasurement_1", AllBinaryVisualDebugVibration.jvm_updateMeasurement_1)

AllBinaryVisualDebugVibration.jvm_vibrate_3 <- function(this, duration, type, volume) {
        JR.set(this$timeDelayHelper, "delay", duration)
}
JR.defineMethod(AllBinaryVisualDebugVibration.jclass, "jm_vibrate_3", AllBinaryVisualDebugVibration.jvm_vibrate_3)

AllBinaryVisualDebugVibration.jvm_paint_1 <- function(this, graphics) {
        if (JR.send(this$timeDelayHelper, "jm_isTimeTNT_0")) {
            JR.set(this$timeDelayHelper, "delay", Integer.jstatic_MAX_VALUE())
            JR.send(this$myFontProcessor, "jm_process_1", graphics)
            JR.send(graphics, "jm_drawString_4", this$VIBRATING, JR.i32(JR.send(this$displayInfoSingleton, "jm_getLastHalfWidth_0") - (JR.shr(this$width, 1))), 0, this$anchor)
        }
}
JR.defineMethod(AllBinaryVisualDebugVibration.jclass, "jm_paint_1", AllBinaryVisualDebugVibration.jvm_paint_1)



