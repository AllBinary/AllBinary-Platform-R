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
# package org.allbinary.game.tracking

TrackingEvent.jclass <- JR.newClass("TrackingEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(layerInterface = NULL), FALSE)
TrackingEvent.jclinitDone <- FALSE
TrackingEvent.jclinit <- function() {
    if (!TrackingEvent.jclinitDone) {
        TrackingEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TrackingEvent.jfields <- function(this) {
    this$layerInterface <- AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()
    invisible(NULL)
}

TrackingEvent.jinit_1 <- function(this, allBinaryLayerInterface) {
        AllBinaryEventObject.jinit_1(this, allBinaryLayerInterface)
        TrackingEvent.jfields(this)
        if (!JR.same(allBinaryLayerInterface, TrackingEventHandler.jm_getInstance_0())) {
            JR.send(this, "jm_setLayerInterface_1", allBinaryLayerInterface)
        }
    invisible(this)
}
TrackingEvent.jnew_1 <- function(jp1) { this <- JR.newObject(TrackingEvent.jclass); TrackingEvent.jinit_1(this, jp1); this }

TrackingEvent.jvm_init_1 <- function(this, anyType) {
        JR.send(this, "jm_setSource_1", anyType)
}
JR.defineMethod(TrackingEvent.jclass, "jm_init_1", TrackingEvent.jvm_init_1)

TrackingEvent.jvm_getLayerInterface_0 <- function(this) {
        return(this$layerInterface)
}
JR.defineMethod(TrackingEvent.jclass, "jm_getLayerInterface_0", TrackingEvent.jvm_getLayerInterface_0)

TrackingEvent.jvm_setLayerInterface_1 <- function(this, layerInterface) {
        this$layerInterface <- layerInterface
}
JR.defineMethod(TrackingEvent.jclass, "jm_setLayerInterface_1", TrackingEvent.jvm_setLayerInterface_1)

TrackingEvent.jvm_setLayerInterfaceForCircularStaticPool_1 <- function(this, layerInterface) {
        this$layerInterface <- layerInterface
}
JR.defineMethod(TrackingEvent.jclass, "jm_setLayerInterfaceForCircularStaticPool_1", TrackingEvent.jvm_setLayerInterfaceForCircularStaticPool_1)

TrackingEvent.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "TrackingEvent: \n")
        JR.send(stringBuffer, "jm_append_1", "LayerInterface: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$layerInterface))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TrackingEvent.jclass, "jm_toString_0", TrackingEvent.jvm_toString_0)



