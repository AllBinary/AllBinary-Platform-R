# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

NullRTSLayer.jclass <- JR.newClass("NullRTSLayer", function() NullPathFindingLayer.jclass, function() list(RTSPlayerLayerInterface.jclass),
    list(), FALSE)
NullRTSLayer.jcell_NULL_RTS_LAYER <- NULL
NullRTSLayer.jclinitDone <- FALSE
NullRTSLayer.jclinit <- function() {
    if (!NullRTSLayer.jclinitDone) {
        NullRTSLayer.jclinitDone <<- TRUE
        NullRTSLayer.jcell_NULL_RTS_LAYER <<- NullRTSLayer.jnew_0()
    }
    invisible(NULL)
}
NullRTSLayer.jstatic_NULL_RTS_LAYER <- function() { NullRTSLayer.jclinit(); NullRTSLayer.jcell_NULL_RTS_LAYER }
NullRTSLayer.jsetstatic_NULL_RTS_LAYER <- function(jvalue) { NullRTSLayer.jclinit(); NullRTSLayer.jcell_NULL_RTS_LAYER <<- jvalue; invisible(jvalue) }

NullRTSLayer.jfields <- function(this) {
    invisible(NULL)
}
NullRTSLayer.jinit_0 <- function(this) {
    NullPathFindingLayer.jinit_0(this)
    NullRTSLayer.jfields(this)
    invisible(this)
}
NullRTSLayer.jnew_0 <- function() { this <- JR.newObject(NullRTSLayer.jclass); NullRTSLayer.jinit_0(this); this }

NullRTSLayer.jvm_getName_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_getName_0", NullRTSLayer.jvm_getName_0)

NullRTSLayer.jvm_processInput_1 <- function(this, layerManager) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_processInput_1", NullRTSLayer.jvm_processInput_1)

NullRTSLayer.jvm_initInputProcessors_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_initInputProcessors_0", NullRTSLayer.jvm_initInputProcessors_0)

NullRTSLayer.jvm_getGameNotificationHud_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_getGameNotificationHud_0", NullRTSLayer.jvm_getGameNotificationHud_0)

NullRTSLayer.jvm_getCurrentScrollSelectionForm_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_getCurrentScrollSelectionForm_0", NullRTSLayer.jvm_getCurrentScrollSelectionForm_0)

NullRTSLayer.jvm_setCurrentScrollSelectionForm_1 <- function(this, currentScrollSelectionForm) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_setCurrentScrollSelectionForm_1", NullRTSLayer.jvm_setCurrentScrollSelectionForm_1)

NullRTSLayer.jvm_getBuildingScrollSelectionForm_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_getBuildingScrollSelectionForm_0", NullRTSLayer.jvm_getBuildingScrollSelectionForm_0)

NullRTSLayer.jvm_getPlayerGameInput_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_getPlayerGameInput_0", NullRTSLayer.jvm_getPlayerGameInput_0)

NullRTSLayer.jvm_onEvent_1 <- function(this, eventObject) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_onEvent_1", NullRTSLayer.jvm_onEvent_1)

NullRTSLayer.jvm_onDestroyed_1 <- function(this, destroyedEvent) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_onDestroyed_1", NullRTSLayer.jvm_onDestroyed_1)

NullRTSLayer.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_processTick_1", NullRTSLayer.jvm_processTick_1)

NullRTSLayer.jvm_getCapital_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_getCapital_0", NullRTSLayer.jvm_getCapital_0)

NullRTSLayer.jvm_getRTSFormInput_0 <- function(this) {
        return(NullRTSFormInputFactory.jm_getInstance_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_getRTSFormInput_0", NullRTSLayer.jvm_getRTSFormInput_0)

NullRTSLayer.jvm_add_1 <- function(this, sound) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_add_1", NullRTSLayer.jvm_add_1)

NullRTSLayer.jvm_getPlayerOwnedRTSLayers_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_getPlayerOwnedRTSLayers_0", NullRTSLayer.jvm_getPlayerOwnedRTSLayers_0)

NullRTSLayer.jvm_implmentsArtificialIntelligenceCompositeInterface_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullRTSLayer.jclass, "jm_implmentsArtificialIntelligenceCompositeInterface_0", NullRTSLayer.jvm_implmentsArtificialIntelligenceCompositeInterface_0)



