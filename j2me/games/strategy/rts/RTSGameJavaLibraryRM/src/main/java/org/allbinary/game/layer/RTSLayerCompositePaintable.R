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

RTSLayerCompositePaintable.jclass <- JR.newClass("RTSLayerCompositePaintable", function() Paintable.jclass, function() list(),
    list(upgradeCost = NULL, downGradeCost = NULL, UPGRADE = NULL, DOWNGRADE = NULL, upgradableRTSLayerHudPaintable = NULL), FALSE)
RTSLayerCompositePaintable.jclinitDone <- FALSE
RTSLayerCompositePaintable.jclinit <- function() {
    if (!RTSLayerCompositePaintable.jclinitDone) {
        RTSLayerCompositePaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSLayerCompositePaintable.jfields <- function(this) {
    this$upgradeCost <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$downGradeCost <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$UPGRADE <- "Up: $"
    this$DOWNGRADE <- "Down: $-"
    invisible(NULL)
    invisible(NULL)
}

RTSLayerCompositePaintable.jinit_1 <- function(this, upgradableRTSLayerHudPaintable) {
    Paintable.jinit_0(this)
    RTSLayerCompositePaintable.jfields(this)
        this$upgradableRTSLayerHudPaintable <- upgradableRTSLayerHudPaintable
    invisible(this)
}
RTSLayerCompositePaintable.jnew_1 <- function(jp1) { this <- JR.newObject(RTSLayerCompositePaintable.jclass); RTSLayerCompositePaintable.jinit_1(this, jp1); this }

RTSLayerCompositePaintable.jvm_update_1 <- function(this, rtsLayer) {
        if (JR.send(rtsLayer, "jm_isUpgradeable_0")) {
            JR.send(this, "jm_setUpgradeCost_1", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$UPGRADE), "jm_appendint_1", JR.send(rtsLayer, "jm_getUpgradeCost_0"))))
        } else {
            JR.send(this, "jm_setUpgradeCost_1", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
        if (JR.send(rtsLayer, "jm_isDowngradeable_0")) {
            JR.send(this, "jm_setDownGradeCost_1", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$DOWNGRADE), "jm_appendint_1", JR.send(rtsLayer, "jm_getDowngradeCost_0"))))
        } else {
            JR.send(this, "jm_setDownGradeCost_1", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
}
JR.defineMethod(RTSLayerCompositePaintable.jclass, "jm_update_1", RTSLayerCompositePaintable.jvm_update_1)

RTSLayerCompositePaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(graphics, "jm_drawString_4", JR.send(this, "jm_getDownGradeCost_0"), JR.get(this$upgradableRTSLayerHudPaintable, "textX"), JR.get(this$upgradableRTSLayerHudPaintable, "costY1"), 0)
        JR.send(graphics, "jm_drawString_4", JR.send(this, "jm_getUpgradeCost_0"), JR.get(this$upgradableRTSLayerHudPaintable, "textX"), JR.get(this$upgradableRTSLayerHudPaintable, "costY"), 0)
}
JR.defineMethod(RTSLayerCompositePaintable.jclass, "jm_paint_1", RTSLayerCompositePaintable.jvm_paint_1)

RTSLayerCompositePaintable.jvm_setUpgradeCost_1 <- function(this, upgradeCost) {
        this$upgradeCost <- upgradeCost
}
JR.defineMethod(RTSLayerCompositePaintable.jclass, "jm_setUpgradeCost_1", RTSLayerCompositePaintable.jvm_setUpgradeCost_1)

RTSLayerCompositePaintable.jvm_getUpgradeCost_0 <- function(this) {
        return(this$upgradeCost)
}
JR.defineMethod(RTSLayerCompositePaintable.jclass, "jm_getUpgradeCost_0", RTSLayerCompositePaintable.jvm_getUpgradeCost_0)

RTSLayerCompositePaintable.jvm_setDownGradeCost_1 <- function(this, downGradeCost) {
        this$downGradeCost <- downGradeCost
}
JR.defineMethod(RTSLayerCompositePaintable.jclass, "jm_setDownGradeCost_1", RTSLayerCompositePaintable.jvm_setDownGradeCost_1)

RTSLayerCompositePaintable.jvm_getDownGradeCost_0 <- function(this) {
        return(this$downGradeCost)
}
JR.defineMethod(RTSLayerCompositePaintable.jclass, "jm_getDownGradeCost_0", RTSLayerCompositePaintable.jvm_getDownGradeCost_0)



