# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

RTSLayerEvent.jclass <- JR.newClass("RTSLayerEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(rtsLayer = NULL), FALSE)
RTSLayerEvent.jclinitDone <- FALSE
RTSLayerEvent.jclinit <- function() {
    if (!RTSLayerEvent.jclinitDone) {
        RTSLayerEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSLayerEvent.jfields <- function(this) {
    this$rtsLayer <- NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()
    invisible(NULL)
}

RTSLayerEvent.jinit_1 <- function(this, rtsLayer) {
        AllBinaryEventObject.jinit_1(this, rtsLayer)
        RTSLayerEvent.jfields(this)
    invisible(this)
}
RTSLayerEvent.jnew_1 <- function(jp1) { this <- JR.newObject(RTSLayerEvent.jclass); RTSLayerEvent.jinit_1(this, jp1); this }

RTSLayerEvent.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "RTSLayerEvent: \n")
        JR.send(stringBuffer, "jm_append_1", "RTSLayer: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getRtsLayer_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(RTSLayerEvent.jclass, "jm_toString_0", RTSLayerEvent.jvm_toString_0)

RTSLayerEvent.jvm_getRtsLayer_0 <- function(this) {
        return(this$rtsLayer)
}
JR.defineMethod(RTSLayerEvent.jclass, "jm_getRtsLayer_0", RTSLayerEvent.jvm_getRtsLayer_0)

RTSLayerEvent.jvm_setRtsLayer_1 <- function(this, rtsLayer) {
        this$rtsLayer <- rtsLayer
}
JR.defineMethod(RTSLayerEvent.jclass, "jm_setRtsLayer_1", RTSLayerEvent.jvm_setRtsLayer_1)



