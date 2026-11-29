# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

UpgradableRTSLayerHudPaintable.jclass <- JR.newClass("UpgradableRTSLayerHudPaintable", function() SelectionHudPaintable.jclass, function() list(),
    list(PERCENT = NULL, rtsLayer = NULL, costY = 0, costY1 = 0, percentCompleteX2 = 0, rtsLayerCompositePaintableLateInit = NULL, charHeight = 0, charWidth = 0, percentComplete = 0, percentCompleteX = 0, percentCompleteArray = NULL, currentTotalDigits = 0), FALSE)
UpgradableRTSLayerHudPaintable.jcell_instance <- NULL
UpgradableRTSLayerHudPaintable.jclinitDone <- FALSE
UpgradableRTSLayerHudPaintable.jclinit <- function() {
    if (!UpgradableRTSLayerHudPaintable.jclinitDone) {
        UpgradableRTSLayerHudPaintable.jclinitDone <<- TRUE
        UpgradableRTSLayerHudPaintable.jcell_instance <<- UpgradableRTSLayerHudPaintable.jnew_0()
    }
    invisible(NULL)
}
UpgradableRTSLayerHudPaintable.jstatic_instance <- function() { UpgradableRTSLayerHudPaintable.jclinit(); UpgradableRTSLayerHudPaintable.jcell_instance }
UpgradableRTSLayerHudPaintable.jsetstatic_instance <- function(jvalue) { UpgradableRTSLayerHudPaintable.jclinit(); UpgradableRTSLayerHudPaintable.jcell_instance <<- jvalue; invisible(jvalue) }

UpgradableRTSLayerHudPaintable.jfields <- function(this) {
    this$PERCENT <- "%"
    this$rtsLayer <- CollidableDestroyableDamageableLayer.jm_getNullInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$percentCompleteArray <- JR.send(CharArrayFactory.jm_getInstance_0(), "jm_getZeroCharArray_0")
    invisible(NULL)
    invisible(NULL)
}

UpgradableRTSLayerHudPaintable.jinit_0 <- function(this) {
    SelectionHudPaintable.jinit_0(this)
    UpgradableRTSLayerHudPaintable.jfields(this)
    invisible(this)
}
UpgradableRTSLayerHudPaintable.jnew_0 <- function() { this <- JR.newObject(UpgradableRTSLayerHudPaintable.jclass); UpgradableRTSLayerHudPaintable.jinit_0(this); this }

UpgradableRTSLayerHudPaintable.jm_getInstance_0 <- function() {
        return(UpgradableRTSLayerHudPaintable.jstatic_instance())
}

UpgradableRTSLayerHudPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        JR.sendSuper(UpgradableRTSLayerHudPaintable.jclass, this, "jm_updateMeasurement_1", graphics)
        font <- JR.send(graphics, "jm_getFont_0")
        this$charHeight <- JR.send(font, "jm_getHeight_0")
        this$charWidth <- MyFontProcessor.jm_defaultCharWidth_1(font)
}
JR.defineMethod(UpgradableRTSLayerHudPaintable.jclass, "jm_updateMeasurement_1", UpgradableRTSLayerHudPaintable.jvm_updateMeasurement_1)

UpgradableRTSLayerHudPaintable.jvm_update_0 <- function(this) {
        JR.sendSuper(UpgradableRTSLayerHudPaintable.jclass, this, "jm_update_0")
        commonButtons <- CommonButtons.jm_getInstance_0()
        this$costY <- (JR.i32(this$y + JR.get(commonButtons, "STANDARD_BUTTON_SIZE")))
        this$costY1 <- (JR.i32(JR.i32(this$y + JR.get(commonButtons, "STANDARD_BUTTON_SIZE")) - this$charHeight))
        this$percentCompleteX2 <- JR.i32(JR.i32(this$imageX + JR.get(commonButtons, "STANDARD_BUTTON_SIZE")) - this$charWidth)
        displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
        if (JR.send(displayInfoSingleton, "jm_getLastWidth_0") > 320) {
            this$rtsLayerCompositePaintableLateInit <- UpgradableWideRTSLayerPaintable.jnew_1(this)
        } else {
            this$rtsLayerCompositePaintableLateInit <- RTSLayerCompositePaintable.jnew_1(this)
        }
}
JR.defineMethod(UpgradableRTSLayerHudPaintable.jclass, "jm_update_0", UpgradableRTSLayerHudPaintable.jvm_update_0)

UpgradableRTSLayerHudPaintable.jvm_updateSelectionInfo_0 <- function(this) {
        rtsLayer <- JR.send(this, "jm_getRtsLayer_0")
        JR.send(this$rtsLayerCompositePaintableLateInit, "jm_update_1", rtsLayer)
        JR.send(this, "jm_setAnimationInterface_1", JR.send(rtsLayer, "jm_getVerticleBuildAnimationInterface_0"))
        JR.send(this, "jm_setName_1", JR.send(rtsLayer, "jm_getName_0"))
}
JR.defineMethod(UpgradableRTSLayerHudPaintable.jclass, "jm_updateSelectionInfo_0", UpgradableRTSLayerHudPaintable.jvm_updateSelectionInfo_0)

UpgradableRTSLayerHudPaintable.jvm_updateInfo_0 <- function(this) {
        rtsLayer <- JR.send(this, "jm_getRtsLayer_0")
        this$percentComplete <- JR.send(rtsLayer, "jm_getPercentComplete_0")
        if (this$percentComplete < 10) {
            this$percentCompleteX <- 32
        } else if (this$percentComplete < 100) {
            this$percentCompleteX <- 24
        } else {
            this$percentCompleteX <- 16
        }
        this$percentCompleteArray <- JR.send(JR.send(this, "jm_getPrimitiveLongUtil_0"), "jm_getCharArray_1", this$percentComplete)
        this$currentTotalDigits <- JR.send(JR.send(this, "jm_getPrimitiveLongUtil_0"), "jm_getCurrentTotalDigits_0")
}
JR.defineMethod(UpgradableRTSLayerHudPaintable.jclass, "jm_updateInfo_0", UpgradableRTSLayerHudPaintable.jvm_updateInfo_0)

UpgradableRTSLayerHudPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(UpgradableRTSLayerHudPaintable.jclass, this, "jm_paint_1", graphics)
        JR.send(this$rtsLayerCompositePaintableLateInit, "jm_paint_1", graphics)
        JR.send(graphics, "jm_drawChars_6", this$percentCompleteArray, 0, this$currentTotalDigits, JR.i32(this$imageX + this$percentCompleteX), this$costY, 0)
        JR.send(graphics, "jm_drawString_4", this$PERCENT, this$percentCompleteX2, this$costY, 0)
        JR.send(JR.send(this, "jm_getAnimationInterface_0"), "jm_paintXY_3", graphics, this$imageX, this$y)
}
JR.defineMethod(UpgradableRTSLayerHudPaintable.jclass, "jm_paint_1", UpgradableRTSLayerHudPaintable.jvm_paint_1)

UpgradableRTSLayerHudPaintable.jvm_setRtsLayer_1 <- function(this, rtsLayer) {
        this$rtsLayer <- rtsLayer
}
JR.defineMethod(UpgradableRTSLayerHudPaintable.jclass, "jm_setRtsLayer_1", UpgradableRTSLayerHudPaintable.jvm_setRtsLayer_1)

UpgradableRTSLayerHudPaintable.jvm_getRtsLayer_0 <- function(this) {
        return(this$rtsLayer)
}
JR.defineMethod(UpgradableRTSLayerHudPaintable.jclass, "jm_getRtsLayer_0", UpgradableRTSLayerHudPaintable.jvm_getRtsLayer_0)



