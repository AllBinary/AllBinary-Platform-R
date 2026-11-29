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

RTSLayerInfoPaintable.jclass <- JR.newClass("RTSLayerInfoPaintable", function() InitUpdatePaintable.jclass, function() list(),
    list(initUpdatePaintable = NULL), FALSE)
RTSLayerInfoPaintable.jclinitDone <- FALSE
RTSLayerInfoPaintable.jclinit <- function() {
    if (!RTSLayerInfoPaintable.jclinitDone) {
        RTSLayerInfoPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSLayerInfoPaintable.jfields <- function(this) {
    this$initUpdatePaintable <- NullInitUpdatePaintable.jm_getInstance_0()
    invisible(NULL)
}

RTSLayerInfoPaintable.jinit_0 <- function(this) {
    InitUpdatePaintable.jinit_0(this)
    RTSLayerInfoPaintable.jfields(this)
    invisible(this)
}
RTSLayerInfoPaintable.jnew_0 <- function() { this <- JR.newObject(RTSLayerInfoPaintable.jclass); RTSLayerInfoPaintable.jinit_0(this); this }

RTSLayerInfoPaintable.jvm_update_0 <- function(this) {
        JR.send(this$initUpdatePaintable, "jm_update_0")
}
JR.defineMethod(RTSLayerInfoPaintable.jclass, "jm_update_0", RTSLayerInfoPaintable.jvm_update_0)

RTSLayerInfoPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$initUpdatePaintable, "jm_paint_1", graphics)
}
JR.defineMethod(RTSLayerInfoPaintable.jclass, "jm_paint_1", RTSLayerInfoPaintable.jvm_paint_1)

RTSLayerInfoPaintable.jvm_updateRTSLayerInfoInit_1 <- function(this, hudPaintable) {
        this$initUpdatePaintable <- hudPaintable
}
JR.defineMethod(RTSLayerInfoPaintable.jclass, "jm_updateRTSLayerInfoInit_1", RTSLayerInfoPaintable.jvm_updateRTSLayerInfoInit_1)

RTSLayerInfoPaintable.jvm_updateRTSLayerInfoSelection_1 <- function(this, hudPaintable) {
        JR.send(hudPaintable, "jm_updateSelectionInfo_0")
        this$initUpdatePaintable <- hudPaintable
}
JR.defineMethod(RTSLayerInfoPaintable.jclass, "jm_updateRTSLayerInfoSelection_1", RTSLayerInfoPaintable.jvm_updateRTSLayerInfoSelection_1)



