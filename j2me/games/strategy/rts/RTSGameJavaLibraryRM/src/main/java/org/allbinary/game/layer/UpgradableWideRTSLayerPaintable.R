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

UpgradableWideRTSLayerPaintable.jclass <- JR.newClass("UpgradableWideRTSLayerPaintable", function() RTSLayerCompositePaintable.jclass, function() list(),
    list(cost = NULL), FALSE)
UpgradableWideRTSLayerPaintable.jclinitDone <- FALSE
UpgradableWideRTSLayerPaintable.jclinit <- function() {
    if (!UpgradableWideRTSLayerPaintable.jclinitDone) {
        UpgradableWideRTSLayerPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpgradableWideRTSLayerPaintable.jfields <- function(this) {
    this$cost <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

UpgradableWideRTSLayerPaintable.jinit_1 <- function(this, upgradableRTSLayerHudPaintable) {
        RTSLayerCompositePaintable.jinit_1(this, upgradableRTSLayerHudPaintable)
        UpgradableWideRTSLayerPaintable.jfields(this)
    invisible(this)
}
UpgradableWideRTSLayerPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(UpgradableWideRTSLayerPaintable.jclass); UpgradableWideRTSLayerPaintable.jinit_1(this, jp1); this }

UpgradableWideRTSLayerPaintable.jvm_update_1 <- function(this, rtsLayer) {
        JR.sendSuper(UpgradableWideRTSLayerPaintable.jclass, this, "jm_update_1", rtsLayer)
        JR.send(this, "jm_setCost_1", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(this, "jm_getUpgradeCost_0")), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", JR.send(this, "jm_getDownGradeCost_0"))))
}
JR.defineMethod(UpgradableWideRTSLayerPaintable.jclass, "jm_update_1", UpgradableWideRTSLayerPaintable.jvm_update_1)

UpgradableWideRTSLayerPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(graphics, "jm_drawString_4", JR.send(this, "jm_getCost_0"), JR.get(this$upgradableRTSLayerHudPaintable, "textX"), JR.get(this$upgradableRTSLayerHudPaintable, "costY"), 0)
}
JR.defineMethod(UpgradableWideRTSLayerPaintable.jclass, "jm_paint_1", UpgradableWideRTSLayerPaintable.jvm_paint_1)

UpgradableWideRTSLayerPaintable.jvm_setCost_1 <- function(this, cost) {
        this$cost <- cost
}
JR.defineMethod(UpgradableWideRTSLayerPaintable.jclass, "jm_setCost_1", UpgradableWideRTSLayerPaintable.jvm_setCost_1)

UpgradableWideRTSLayerPaintable.jvm_getCost_0 <- function(this) {
        return(this$cost)
}
JR.defineMethod(UpgradableWideRTSLayerPaintable.jclass, "jm_getCost_0", UpgradableWideRTSLayerPaintable.jvm_getCost_0)



