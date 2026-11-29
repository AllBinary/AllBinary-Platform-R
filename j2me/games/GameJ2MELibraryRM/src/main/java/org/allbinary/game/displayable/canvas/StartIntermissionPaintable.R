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
# package org.allbinary.game.displayable.canvas

StartIntermissionPaintable.jclass <- JR.newClass("StartIntermissionPaintable", function() InitUpdatePaintable.jclass, function() list(UpdateMyFontInterface.jclass),
    list(fontDebugFactory = NULL, basicSetColorUtil = NULL, gameCanvas = NULL, stringArray = NULL, fontSize = 0, font = NULL, lastWidth = NULL, updateMyFontProcessor = NULL, myFontProcessor = NULL, basicColor = NULL, color = 0, lineYOffsetArray = NULL, hasChanged = FALSE, anchor = 0, fontHeightP = 0, BEGIN_LEVEL = NULL, EMPTY_STRING = NULL), FALSE)
StartIntermissionPaintable.jclinitDone <- FALSE
StartIntermissionPaintable.jclinit <- function() {
    if (!StartIntermissionPaintable.jclinitDone) {
        StartIntermissionPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StartIntermissionPaintable.jfields <- function(this) {
    this$fontDebugFactory <- FontDebugFactory.jm_getInstance_0()
    this$basicSetColorUtil <- BasicColorSetUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK")
    invisible(NULL)
    this$lineYOffsetArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY")
    this$hasChanged <- TRUE
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
    this$BEGIN_LEVEL <- "Begin Level "
    this$EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

StartIntermissionPaintable.jinit_4 <- function(this, gameCanvas, stringArray, basicColor, font) {
    InitUpdatePaintable.jinit_0(this)
    StartIntermissionPaintable.jfields(this)
        this$gameCanvas <- gameCanvas
        this$stringArray <- stringArray
        this$lastWidth <- JR.newArray(0, JR.alength(this$stringArray))
        JR.send(this, "jm_setBasicColorP_1", basicColor)
        this$color <- JR.send(basicColor, "jm_intValue_0")
        this$fontSize <- JR.send(font, "jm_getSize_0")
        this$font <- font
    invisible(this)
}
StartIntermissionPaintable.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(StartIntermissionPaintable.jclass); StartIntermissionPaintable.jinit_4(this, jp1, jp2, jp3, jp4); this }

StartIntermissionPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$fontHeightP <- JR.send(font, "jm_getHeight_0")
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(StartIntermissionPaintable.jclass, "jm_updateMeasurement_1", StartIntermissionPaintable.jvm_updateMeasurement_1)

StartIntermissionPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        existingFont <- JR.send(graphics, "jm_getFont_0")
        JR.send(this$fontDebugFactory, "jm_setFont_2", this$font, graphics)
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, this$basicColor, this$color)
        beginWidth <- 0
        {
            index <- JR.i32(JR.alength(this$lineYOffsetArray) - 1)
            while (index >= 0) {
            if (this$hasChanged) {
                JR.aset(this$lastWidth, index, (JR.shr(JR.send(JR.send(graphics, "jm_getFont_0"), "jm_stringWidth_1", JR.aget(this$stringArray, index)), 1)))
            }
            beginWidth <- JR.aget(this$lastWidth, index)
            JR.send(graphics, "jm_drawString_4", JR.aget(this$stringArray, index), JR.i32(JR.send(displayInfo, "jm_getLastHalfWidth_0") - beginWidth), JR.i32(JR.send(displayInfo, "jm_getLastHalfHeight_0") - JR.aget(this$lineYOffsetArray, index)), this$anchor)
                index <- JR.i32(index - 1)
            }
        }
        this$hasChanged <- FALSE
        JR.send(this$fontDebugFactory, "jm_setFont_2", existingFont, graphics)
}
JR.defineMethod(StartIntermissionPaintable.jclass, "jm_paint_1", StartIntermissionPaintable.jvm_paint_1)

StartIntermissionPaintable.jvm_update_0 <- function(this) {
        level <- JR.send(JR.send(JR.send(this$gameCanvas, "jm_getLayerManager_0"), "jm_getGameInfo_0"), "jm_getCurrentLevel_0")
        JR.aset(this$stringArray, 0, JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$BEGIN_LEVEL), "jm_appendint_1", level)))
        {
            index <- JR.i32(JR.alength(this$stringArray) - 1)
            while (index >= 1) {
            JR.aset(this$stringArray, index, this$EMPTY_STRING)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(StartIntermissionPaintable.jclass, "jm_update_0", StartIntermissionPaintable.jvm_update_0)

StartIntermissionPaintable.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
}
JR.defineMethod(StartIntermissionPaintable.jclass, "jm_setBasicColorP_1", StartIntermissionPaintable.jvm_setBasicColorP_1)

StartIntermissionPaintable.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(StartIntermissionPaintable.jclass, "jm_getBasicColorP_0", StartIntermissionPaintable.jvm_getBasicColorP_0)



