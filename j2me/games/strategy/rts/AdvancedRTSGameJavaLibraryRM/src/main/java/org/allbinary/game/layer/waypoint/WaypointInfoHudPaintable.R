# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.waypoint

WaypointInfoHudPaintable.jclass <- JR.newClass("WaypointInfoHudPaintable", function() SelectionHudPaintable.jclass, function() list(),
    list(keyvalueDrawString = NULL, rtsLayerP = NULL, textLine2Y = 0), FALSE)
WaypointInfoHudPaintable.jclinitDone <- FALSE
WaypointInfoHudPaintable.jclinit <- function() {
    if (!WaypointInfoHudPaintable.jclinitDone) {
        WaypointInfoHudPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WaypointInfoHudPaintable.jfields <- function(this) {
    invisible(NULL)
    this$rtsLayerP <- NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()
    invisible(NULL)
    invisible(NULL)
}

WaypointInfoHudPaintable.jinit_0 <- function(this) {
    SelectionHudPaintable.jinit_0(this)
    WaypointInfoHudPaintable.jfields(this)
        this$keyvalueDrawString <- KeyValueDrawString.jnew_2("Owner: ", this$textX)
    invisible(this)
}
WaypointInfoHudPaintable.jnew_0 <- function() { this <- JR.newObject(WaypointInfoHudPaintable.jclass); WaypointInfoHudPaintable.jinit_0(this); this }

WaypointInfoHudPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        JR.sendSuper(WaypointInfoHudPaintable.jclass, this, "jm_updateMeasurement_1", graphics)
        font <- JR.send(graphics, "jm_getFont_0")
        this$textLine2Y <- (JR.i32(this$y + JR.send(font, "jm_getHeight_0")))
}
JR.defineMethod(WaypointInfoHudPaintable.jclass, "jm_updateMeasurement_1", WaypointInfoHudPaintable.jvm_updateMeasurement_1)

WaypointInfoHudPaintable.jvm_updateSelectionInfo_0 <- function(this) {
        rtsLayer <- this$rtsLayerP
        JR.send(this, "jm_setName_1", JR.send(rtsLayer, "jm_getName_0"))
        JR.send(this, "jm_setAnimationInterface_1", JR.send(rtsLayer, "jm_getVerticleBuildAnimationInterface_0"))
        JR.send(this$keyvalueDrawString, "jm_update_1", JR.send(JR.send(rtsLayer, "jm_getParentLayer_0"), "jm_getName_0"))
}
JR.defineMethod(WaypointInfoHudPaintable.jclass, "jm_updateSelectionInfo_0", WaypointInfoHudPaintable.jvm_updateSelectionInfo_0)

WaypointInfoHudPaintable.jvm_setRtsLayer_1 <- function(this, rtsLayer) {
        this$rtsLayerP <- rtsLayer
}
JR.defineMethod(WaypointInfoHudPaintable.jclass, "jm_setRtsLayer_1", WaypointInfoHudPaintable.jvm_setRtsLayer_1)

WaypointInfoHudPaintable.jvm_getRtsLayer_0 <- function(this) {
        return(this$rtsLayerP)
}
JR.defineMethod(WaypointInfoHudPaintable.jclass, "jm_getRtsLayer_0", WaypointInfoHudPaintable.jvm_getRtsLayer_0)

WaypointInfoHudPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(WaypointInfoHudPaintable.jclass, this, "jm_paint_1", graphics)
        JR.send(this$keyvalueDrawString, "jm_paint_2", graphics, this$textLine2Y)
        JR.send(JR.send(this, "jm_getAnimationInterface_0"), "jm_paintXY_3", graphics, this$imageX, this$y)
}
JR.defineMethod(WaypointInfoHudPaintable.jclass, "jm_paint_1", WaypointInfoHudPaintable.jvm_paint_1)



