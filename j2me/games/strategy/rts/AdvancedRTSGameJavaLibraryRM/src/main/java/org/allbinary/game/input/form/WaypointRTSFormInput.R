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
# package org.allbinary.game.input.form

WaypointRTSFormInput.jclass <- JR.newClass("WaypointRTSFormInput", function() RTSFormInput.jclass, function() list(),
    list(WAYPOINT_EVENT = NULL, dragToSpotGameNotificationEvent = NULL, spotTakenGameNotificationEvent = NULL, buildingCollisionGameNotificationEvent = NULL, roadCollisionGameNotificationEvent = NULL, newWaypointGameNotificationEvent = NULL, noMoneyGameNotificationEvent = NULL, isPrimaryWaypointCreator = FALSE, stickyAssociatedRtsLayer = NULL), FALSE)
WaypointRTSFormInput.jclinitDone <- FALSE
WaypointRTSFormInput.jclinit <- function() {
    if (!WaypointRTSFormInput.jclinitDone) {
        WaypointRTSFormInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WaypointRTSFormInput.jfields <- function(this) {
    this$WAYPOINT_EVENT <- RTSLayerEvent.jnew_1(NullRTSLayer.jstatic_NULL_RTS_LAYER())
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$stickyAssociatedRtsLayer <- NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()
    invisible(NULL)
}

WaypointRTSFormInput.jinit_2 <- function(this, groupInterface, isPrimaryWaypointCreator) {
        RTSFormInput.jinit_1(this, groupInterface)
        WaypointRTSFormInput.jfields(this)
        this$isPrimaryWaypointCreator <- isPrimaryWaypointCreator
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        basicColorFactory <- BasicColorFactory.jm_getInstance_0()
        this$dragToSpotGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "DRAG_TO_SPOT"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "WHITE"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$spotTakenGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "SPOT_TAKEN"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "WHITE"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$buildingCollisionGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "BUILDING_COLLISION"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "WHITE"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$roadCollisionGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "ROAD_COLLISION"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "WHITE"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$newWaypointGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "NEW_WAYPOINT"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "WHITE"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$noMoneyGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "NO_MONEY"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "WHITE"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
    invisible(this)
}
WaypointRTSFormInput.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(WaypointRTSFormInput.jclass); WaypointRTSFormInput.jinit_2(this, jp1, jp2); this }

WaypointRTSFormInput.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.sendSuper(WaypointRTSFormInput.jclass, this, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
        geographicMapCompositeInterface <- allBinaryGameLayerManager
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        JR.send(this$dragToSpotGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$spotTakenGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$buildingCollisionGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$roadCollisionGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$newWaypointGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$noMoneyGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
}
JR.defineMethod(WaypointRTSFormInput.jclass, "jm_setAllBinaryGameLayerManager_1", WaypointRTSFormInput.jvm_setAllBinaryGameLayerManager_1)

WaypointRTSFormInput.jvm_processAtPoint_4 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        JR.sendSuper(WaypointRTSFormInput.jclass, this, "jm_process_1", layerManager)
        if (JR.send(this, "jm_isStickyItemSelected_0") || JR.same(associatedRtsLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            if (JR.send(this, "jm_isStickyItemSelected_0") && JR.same(associatedRtsLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
                geographicMapCompositeInterface <- layerManager
                geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
                allBinaryTiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
                x <- JR.i32(JR.send(point, "jm_getX_0") + JR.send(allBinaryTiledLayer, "jm_getXP_0"))
                y <- JR.i32(JR.send(point, "jm_getY_0") + JR.send(allBinaryTiledLayer, "jm_getYP_0"))
                geographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXY_2", x, y)
                JR.send(this, "jm_processCellPosition_3", rtsPlayerLayerInterface, layerManager, geographicMapCellPosition)
            } else {
                if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                    JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$dragToSpotGameNotificationEvent)
                }
            }
        } else {
            if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$spotTakenGameNotificationEvent)
            }
        }
}
JR.defineMethod(WaypointRTSFormInput.jclass, "jm_processAtPoint_4", WaypointRTSFormInput.jvm_processAtPoint_4)

WaypointRTSFormInput.jvm_processCellPosition_3 <- function(this, rtsPlayerLayerInterface, layerManager, geographicMapCellPosition) {
        itemIndex <- JR.send(this, "jm_getSelectedStickyItemIndex_0")
        if (JR.same(JR.aget(this$newUnconstructedRTSLayerInterfaceArray, itemIndex), CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            JR.aset(this$newUnconstructedRTSLayerInterfaceArray, itemIndex, JR.send(this, "jm_getInstance_3", layerManager, JR.send(this, "jm_getSelectedStickyItem_0"), geographicMapCellPosition))
        } else {
            cellPoint <- JR.send(geographicMapCellPosition, "jm_getPoint_0")
            rtsLayer <- JR.aget(this$newUnconstructedRTSLayerInterfaceArray, itemIndex)
            JR.send(rtsLayer, "jm_setPosition_3", JR.send(cellPoint, "jm_getX_0"), JR.send(cellPoint, "jm_getY_0"), JR.send(rtsLayer, "jm_getZP_0"))
            geographicMapCompositeInterface <- JR.get(rtsLayer, "allBinaryGameLayerManagerP")
            geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
            JR.send(JR.get(rtsLayer, "geographicMapCellPositionAreaBase"), "jm_update_1", geographicMapInterface)
        }
        JR.send(this, "jm_attemptBuild_4", rtsPlayerLayerInterface, layerManager, JR.aget(this$newUnconstructedRTSLayerInterfaceArray, itemIndex), itemIndex)
}
JR.defineMethod(WaypointRTSFormInput.jclass, "jm_processCellPosition_3", WaypointRTSFormInput.jvm_processCellPosition_3)

WaypointRTSFormInput.jvm_processStickyGameSpecific_5 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Set Sticking Item: ", JR.str(item)), this, "processSticky")
        JR.send(this, "jm_setSelectedStickyItem_1", item)
        JR.send(this, "jm_setSelectedStickyItemIndex_1", index)
        JR.send(this, "jm_setStickyItemSelected_1", TRUE)
        this$stickyAssociatedRtsLayer <- associatedRtsLayer
        JR.send(JR.send(this, "jm_getHashtable_0"), "jm_put_2", Layer.jstatic_ID(), associatedRtsLayer)
}
JR.defineMethod(WaypointRTSFormInput.jclass, "jm_processStickyGameSpecific_5", WaypointRTSFormInput.jvm_processStickyGameSpecific_5)

WaypointRTSFormInput.jvm_attemptBuild_4 <- function(this, rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Layer: ", JR.str(layerInterface)), this, "attemptBuild")
        if (is.null(layerInterface)) {
            JR.send(this$logUtil, "jm_put_4", "Layer was null", this, "attemptBuild", Exception.jnew_0())
            return(FALSE)
        }
        geographicMapCellPositionArea <- JR.get(layerInterface, "geographicMapCellPositionAreaBase")
        list <- JR.send(geographicMapCellPositionArea, "jm_getOccupyingGeographicMapCellPositionList_0")
        if (JR.send(DropCellPositionHistory.jm_getInstance_0(), "jm_anyCellPositionWithDrop_1", list) || JR.send(WaypointCellPositionHistory.jm_getInstance_0(), "jm_anyCellPositionWithDrop_1", list)) {
            JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
            if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$buildingCollisionGameNotificationEvent)
            }
            return(FALSE)
        }
        geographicMapCompositeInterface <- layerManager
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        raceTrackGeographicMapCellTypeFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellTypeFactory_0")
        geographicMapCellType <- NULL
        {
            index <- JR.send(list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            geographicMapCellType <- JR.send(geographicMapInterface, "jm_getCellTypeAt_1", JR.send(list, "jm_get_1", index))
            if (JR.send(raceTrackGeographicMapCellTypeFactory, "jm_isPath_1", geographicMapCellType)) {
                JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
                if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                    JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$roadCollisionGameNotificationEvent)
                }
                return(FALSE)
            }
            }
        }
        cost <- JR.send(layerInterface, "jm_getCost_0")
        capital <- JR.send(rtsPlayerLayerInterface, "jm_getCapital_0")
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Trying to Build: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(layerInterface, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " for: $")
        JR.send(stringBuffer, "jm_appendint_1", cost)
        JR.send(stringBuffer, "jm_append_1", " with ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(capital, "jm_getTotalMoney_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "attemptBuild")
        if (cost <= JR.send(capital, "jm_getTotalMoney_0")) {
            JR.send(layerInterface, "jm_construct_1", rtsPlayerLayerInterface)
            JR.aset(this$newUnconstructedRTSLayerInterfaceArray, itemIndex, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())
            JR.send(capital, "jm_removeMoney_1", cost)
            JR.send(WaypointCellPositionHistory.jm_getInstance_0(), "jm_addList_2", list, layerInterface)
            geographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXY_2", JR.send(layerInterface, "jm_getXP_0"), JR.send(layerInterface, "jm_getYP_0"))
            waypointLayer <- layerInterface
            JR.send(this, "jm_addWayPoint_1", waypointLayer)
            rtsPlayerGameInput <- JR.send(rtsPlayerLayerInterface, "jm_getPlayerGameInput_0")
            JR.send(rtsPlayerGameInput, "jm_setSelectedRTSLayer_2", layerInterface, geographicMapCellPosition)
            advancedRTSPlayerLayerInterface <- rtsPlayerLayerInterface
            JR.send(JR.send(advancedRTSPlayerLayerInterface, "jm_getAdvancedPlayerOwnedRTSLayers_0"), "jm_addWaypoint_1", layerInterface)
            JR.send(layerManager, "jm_append_1", layerInterface)
            waypointAvancedRTSGameLayer <- waypointLayer
            JR.send(rtsPlayerLayerInterface, "jm_add_1", JR.send(JR.send(JR.send(waypointAvancedRTSGameLayer, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0"), "jm_getSound_0"))
            if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$newWaypointGameNotificationEvent)
            }
            return(TRUE)
        } else {
            JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
            if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$noMoneyGameNotificationEvent)
            }
            return(FALSE)
        }
}
JR.defineMethod(WaypointRTSFormInput.jclass, "jm_attemptBuild_4", WaypointRTSFormInput.jvm_attemptBuild_4)

WaypointRTSFormInput.jvm_addWayPoint_1 <- function(this, layerInterface) {
        stickyAssociatedAdvandedRtsLayer <- this$stickyAssociatedRtsLayer
        list <- JR.send(JR.send(stickyAssociatedAdvandedRtsLayer, "jm_getWaypointBehavior_0"), "jm_getOwnedWaypointList_0")
        JR.send(RTSLayerUtil.jm_getInstance_0(), "jm_destroyAndClear_1", list)
        JR.send(list, "jm_add_1", layerInterface)
        if (this$isPrimaryWaypointCreator) {
            JR.send(PrimaryWaypointHelper.jm_getInstance_0(), "jm_setWaypointLayer_1", layerInterface)
        }
        JR.send(this$WAYPOINT_EVENT, "jm_setRtsLayer_1", layerInterface)
        JR.send(WaypointEventHandlerFactory.jm_getInstance_1(JR.aget(JR.send(layerInterface, "jm_getGroupInterface_0"), 0)), "jm_fireEvent_1", this$WAYPOINT_EVENT)
}
JR.defineMethod(WaypointRTSFormInput.jclass, "jm_addWayPoint_1", WaypointRTSFormInput.jvm_addWayPoint_1)



