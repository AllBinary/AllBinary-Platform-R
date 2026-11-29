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
# package org.allbinary.game.input.form

BuildingAdvancedRTSFormInput.jclass <- JR.newClass("BuildingAdvancedRTSFormInput", function() BuildingRTSFormInput.jclass, function() list(),
    list(atLeastOneHouseGameNotificationEvent = NULL, BUILD_BUILDING_RTS_LAYER_EVENT = NULL), FALSE)
BuildingAdvancedRTSFormInput.jclinitDone <- FALSE
BuildingAdvancedRTSFormInput.jclinit <- function() {
    if (!BuildingAdvancedRTSFormInput.jclinitDone) {
        BuildingAdvancedRTSFormInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BuildingAdvancedRTSFormInput.jfields <- function(this) {
    invisible(NULL)
    this$BUILD_BUILDING_RTS_LAYER_EVENT <- RTSLayerEvent.jnew_1(NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
    invisible(NULL)
}

BuildingAdvancedRTSFormInput.jinit_2 <- function(this, groupInterface, isUnitProducer) {
        BuildingRTSFormInput.jinit_2(this, groupInterface, isUnitProducer)
        BuildingAdvancedRTSFormInput.jfields(this)
        basicColorFactory <- BasicColorFactory.jm_getInstance_0()
        this$atLeastOneHouseGameNotificationEvent <- GameNotificationEvent.jnew_5(this, "Build At Least One House First", JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 2), JR.get(basicColorFactory, "WHITE"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
    invisible(this)
}
BuildingAdvancedRTSFormInput.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BuildingAdvancedRTSFormInput.jclass); BuildingAdvancedRTSFormInput.jinit_2(this, jp1, jp2); this }

BuildingAdvancedRTSFormInput.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.sendSuper(BuildingAdvancedRTSFormInput.jclass, this, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
        geographicMapCompositeInterface <- allBinaryGameLayerManager
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        JR.send(this$atLeastOneHouseGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
}
JR.defineMethod(BuildingAdvancedRTSFormInput.jclass, "jm_setAllBinaryGameLayerManager_1", BuildingAdvancedRTSFormInput.jvm_setAllBinaryGameLayerManager_1)

BuildingAdvancedRTSFormInput.jvm_isPositionBlocked_0 <- function(this) {
        if (JR.send(DropCellPositionHistory.jm_getInstance_0(), "jm_isCellPositionWithDrop_1", JR.send(this, "jm_getSelectedGeographicCellPosition_0")) || JR.send(WaypointCellPositionHistory.jm_getInstance_0(), "jm_isCellPositionWithDrop_1", JR.send(this, "jm_getSelectedGeographicCellPosition_0"))) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(BuildingAdvancedRTSFormInput.jclass, "jm_isPositionBlocked_0", BuildingAdvancedRTSFormInput.jvm_isPositionBlocked_0)

BuildingAdvancedRTSFormInput.jvm_isBuildAttemptValid_2 <- function(this, rtsPlayerLayerInterface, layerInterface) {
        advancedRTSPlayerLayerInterface <- rtsPlayerLayerInterface
        advancedPlayerOwnedRTSLayers <- JR.send(advancedRTSPlayerLayerInterface, "jm_getAdvancedPlayerOwnedRTSLayers_0")
        totalHouses <- JR.send(JR.send(advancedPlayerOwnedRTSLayers, "jm_getHouseList_0"), "jm_size_0")
        if (totalHouses < 1 && JR.send(JR.send(layerInterface, "jm_getName_0"), "jm_indexOf_1", " House") < 0) {
            JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
            if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$atLeastOneHouseGameNotificationEvent)
            }
            return(FALSE)
        }
        return(JR.sendSuper(BuildingAdvancedRTSFormInput.jclass, this, "jm_isBuildAttemptValid_2", rtsPlayerLayerInterface, layerInterface))
}
JR.defineMethod(BuildingAdvancedRTSFormInput.jclass, "jm_isBuildAttemptValid_2", BuildingAdvancedRTSFormInput.jvm_isBuildAttemptValid_2)

BuildingAdvancedRTSFormInput.jvm_add_3 <- function(this, rtsPlayerLayerInterface, layerManager, layerInterface) {
        JR.send(this$BUILD_BUILDING_RTS_LAYER_EVENT, "jm_setRtsLayer_1", layerInterface)
        JR.send(BuildingEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$BUILD_BUILDING_RTS_LAYER_EVENT)
        if (JR.send((rtsPlayerLayerInterface), "jm_isLocalPlayer_0")) {
            JR.send(LocalPlayerBuildingEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$BUILD_BUILDING_RTS_LAYER_EVENT)
        }
        JR.sendSuper(BuildingAdvancedRTSFormInput.jclass, this, "jm_add_3", rtsPlayerLayerInterface, layerManager, layerInterface)
}
JR.defineMethod(BuildingAdvancedRTSFormInput.jclass, "jm_add_3", BuildingAdvancedRTSFormInput.jvm_add_3)



