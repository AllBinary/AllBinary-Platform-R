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

RTSLayerHudPaintable.jclass <- JR.newClass("RTSLayerHudPaintable", function() SelectionHudPaintable.jclass, function() list(UpdateMyFontInterface.jclass),
    list(weaponProperties = NULL, rtsLayer = NULL, costY = 0, costY1 = 0, fontHeight = 0), FALSE)
RTSLayerHudPaintable.jcell_instance <- NULL
RTSLayerHudPaintable.jclinitDone <- FALSE
RTSLayerHudPaintable.jclinit <- function() {
    if (!RTSLayerHudPaintable.jclinitDone) {
        RTSLayerHudPaintable.jclinitDone <<- TRUE
        RTSLayerHudPaintable.jcell_instance <<- RTSLayerHudPaintable.jnew_0()
    }
    invisible(NULL)
}
RTSLayerHudPaintable.jstatic_instance <- function() { RTSLayerHudPaintable.jclinit(); RTSLayerHudPaintable.jcell_instance }
RTSLayerHudPaintable.jsetstatic_instance <- function(jvalue) { RTSLayerHudPaintable.jclinit(); RTSLayerHudPaintable.jcell_instance <<- jvalue; invisible(jvalue) }

RTSLayerHudPaintable.jfields <- function(this) {
    this$weaponProperties <- JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0")
    this$rtsLayer <- CollidableDestroyableDamageableLayer.jm_getNullInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RTSLayerHudPaintable.jinit_0 <- function(this) {
    SelectionHudPaintable.jinit_0(this)
    RTSLayerHudPaintable.jfields(this)
    invisible(this)
}
RTSLayerHudPaintable.jnew_0 <- function() { this <- JR.newObject(RTSLayerHudPaintable.jclass); RTSLayerHudPaintable.jinit_0(this); this }

RTSLayerHudPaintable.jm_getInstance_0 <- function() {
        return(RTSLayerHudPaintable.jstatic_instance())
}

RTSLayerHudPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        JR.sendSuper(RTSLayerHudPaintable.jclass, this, "jm_updateMeasurement_1", graphics)
        font <- JR.send(graphics, "jm_getFont_0")
        this$fontHeight <- JR.send(font, "jm_getHeight_0")
        this$costY1 <- (JR.i32(this$y + (JR.imul((JR.i32(JR.alength(this$weaponProperties) + 1)), this$fontHeight))))
        if (!AndroidUtil.jm_isAndroid_0()) {
            this$costY <- this$costY1
        } else {
            this$costY <- (JR.i32(this$y + (JR.imul((JR.i32(JR.alength(this$weaponProperties) + 2)), this$fontHeight))))
        }
}
JR.defineMethod(RTSLayerHudPaintable.jclass, "jm_updateMeasurement_1", RTSLayerHudPaintable.jvm_updateMeasurement_1)

RTSLayerHudPaintable.jvm_updateSelectionInfo_0 <- function(this) {
        JR.send(this, "jm_setName_1", JR.send(JR.send(this, "jm_getRtsLayer_0"), "jm_getName_0"))
        partInterface <- JR.aget(JR.send(JR.send(this, "jm_getRtsLayer_0"), "jm_getPartInterfaceArray_0"), 0)
        this$weaponProperties <- JR.send(JR.send(partInterface, "jm_getWeaponProperties_0"), "jm_toStringArray_0")
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(RTSLayerHudPaintable.jclass, "jm_updateSelectionInfo_0", RTSLayerHudPaintable.jvm_updateSelectionInfo_0)

RTSLayerHudPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(RTSLayerHudPaintable.jclass, this, "jm_paint_1", graphics)
        size <- JR.alength(this$weaponProperties)
        {
            index <- 0
            while (index < size) {
            JR.send(graphics, "jm_drawString_4", JR.aget(this$weaponProperties, index), this$textX, JR.i32(this$y + (JR.imul((JR.i32(index + 1)), this$fontHeight))), 0)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(RTSLayerHudPaintable.jclass, "jm_paint_1", RTSLayerHudPaintable.jvm_paint_1)

RTSLayerHudPaintable.jvm_setRtsLayer_1 <- function(this, rtsLayer) {
        this$rtsLayer <- rtsLayer
}
JR.defineMethod(RTSLayerHudPaintable.jclass, "jm_setRtsLayer_1", RTSLayerHudPaintable.jvm_setRtsLayer_1)

RTSLayerHudPaintable.jvm_getRtsLayer_0 <- function(this) {
        return(this$rtsLayer)
}
JR.defineMethod(RTSLayerHudPaintable.jclass, "jm_getRtsLayer_0", RTSLayerHudPaintable.jvm_getRtsLayer_0)



