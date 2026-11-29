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
# package org.allbinary.game.layer.unit

UnitWaypointBehavior.jclass <- JR.newClass("UnitWaypointBehavior", function() WaypointBehaviorBase.jclass, function() list(WaypointEventListenerInterface.jclass),
    list(commonSeps = NULL, unitWaypointStrings = NULL, longWeaponRange = 0, sensorAction = NULL, completeTimeDelayHelper = NULL, currentGeographicMapCellHistoryP = NULL, lastPathGeographicMapCellPosition = NULL, currentPathGeographicMapCellPosition = NULL, FAKE_WAYPOINT_LAYER = NULL, targetList = NULL, possibleTargetList = NULL, associatedAdvancedRTSGameLayer = NULL, moving = FALSE, movingFromStopped = FALSE, waypointPathsListP = NULL, currentTargetDistance = 0, currentTargetLayerInterfaceP = NULL, trackingWaypoint = FALSE, repeatedToLong = NULL), FALSE)
UnitWaypointBehavior.jclinitDone <- FALSE
UnitWaypointBehavior.jclinit <- function() {
    if (!UnitWaypointBehavior.jclinitDone) {
        UnitWaypointBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UnitWaypointBehavior.jfields <- function(this) {
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$unitWaypointStrings <- UnitWaypointStrings.jm_getInstance_0()
    this$longWeaponRange <- 0
    this$sensorAction <- JR.get(SensorActionFactory.jm_getInstance_0(), "ATTACK")
    invisible(NULL)
    invisible(NULL)
    this$lastPathGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    this$currentPathGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$moving <- FALSE
    this$movingFromStopped <- FALSE
    this$waypointPathsListP <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
    this$currentTargetDistance <- Integer.jstatic_MAX_VALUE()
    this$currentTargetLayerInterfaceP <- CollidableDestroyableDamageableLayer.jm_getNullInstance_0()
    invisible(NULL)
    this$repeatedToLong <- TimeDelayHelper.jnew_1(22000)
    invisible(NULL)
}

UnitWaypointBehavior.jinit_2 <- function(this, associatedAdvancedRTSGameLayer, fakeWaypoint) {
    WaypointBehaviorBase.jinit_0(this)
    UnitWaypointBehavior.jfields(this)
        this$associatedAdvancedRTSGameLayer <- associatedAdvancedRTSGameLayer
        this$completeTimeDelayHelper <- TimeDelayHelper.jnew_1(30000)
        this$targetList <- BasicArrayListD.jnew_0()
        this$possibleTargetList <- BasicArrayListD.jnew_0()
        JR.send(this, "jm_setWaypointPathsList_1", JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
        this$currentGeographicMapCellHistoryP <- GeographicMapCellHistory.jnew_0()
        this$FAKE_WAYPOINT_LAYER <- fakeWaypoint
    invisible(this)
}
UnitWaypointBehavior.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(UnitWaypointBehavior.jclass); UnitWaypointBehavior.jinit_2(this, jp1, jp2); this }

UnitWaypointBehavior.jvm_initRange_1 <- function(this, weaponRange) {
        this$longWeaponRange <- JR.idiv(weaponRange, 2)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_initRange_1", UnitWaypointBehavior.jvm_initRange_1)

UnitWaypointBehavior.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_onEvent_1", UnitWaypointBehavior.jvm_onEvent_1)

UnitWaypointBehavior.jvm_onWaypointEvent_1 <- function(this, event) {
        advancedRTSGameLayer <- JR.send(event, "jm_getRtsLayer_0")
        JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypointLogHelperP"), "jm_onWaypointEvent_2", this$associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        if (JR.send(this$associatedAdvancedRTSGameLayer, "jm_isSelected_0")) {
            JR.send(this, "jm_addWaypointFromUser_1", advancedRTSGameLayer)
        } else if (JR.send(advancedRTSGameLayer, "jm_shouldAddWaypointFromBuilding_0")) {
            JR.send(this, "jm_addWaypointFromBuilding_1", advancedRTSGameLayer)
        }
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_onWaypointEvent_1", UnitWaypointBehavior.jvm_onWaypointEvent_1)

UnitWaypointBehavior.jvm_addWaypointFromUser_1 <- function(this, advancedRTSGameLayer) {
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_addWaypointFromUser_1", UnitWaypointBehavior.jvm_addWaypointFromUser_1)

UnitWaypointBehavior.jvm_addWaypointFromBuilding_1 <- function(this, advancedRTSGameLayer) {
        if (JR.same(advancedRTSGameLayer, JR.send(PrimaryWaypointHelper.jm_getInstance_0(), "jm_getWaypointLayer_0")) || JR.same(JR.send(advancedRTSGameLayer, "jm_getParentLayer_0"), JR.send(this$associatedAdvancedRTSGameLayer, "jm_getParentLayer_0"))) {
            if (!JR.send(this$targetList, "jm_contains_1", advancedRTSGameLayer)) {
                JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypointLogHelperP"), "jm_addWaypointFromBuilding_2", this$associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
                if (JR.send(advancedRTSGameLayer, "jm_isDestroyed_0")) {
                    JR.throw(Exception.jnew_1(JR.concat("Trying to add a dead: ", JR.str(advancedRTSGameLayer))))
                }
                JR.send(this$targetList, "jm_add_1", advancedRTSGameLayer)
                JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypointLogHelperP"), "jm_addWaypointFromBuildingList_3", this$associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this$targetList)
            }
        }
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_addWaypointFromBuilding_1", UnitWaypointBehavior.jvm_addWaypointFromBuilding_1)

UnitWaypointBehavior.jvm_isWaypointListEmptyOrOnlyTargets_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_isWaypointListEmptyOrOnlyTargets_0", UnitWaypointBehavior.jvm_isWaypointListEmptyOrOnlyTargets_0)

UnitWaypointBehavior.jvm_insertWaypoint_2 <- function(this, index, rtsLayer) {
        if (JR.send(this, "jm_canInsertWaypoint_2", index, rtsLayer)) {
            JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypointLogHelperP"), "jm_insertWaypoint_4", this$associatedAdvancedRTSGameLayer, index, rtsLayer, JR.send(this, "jm_getName_0"))
            if (JR.send(rtsLayer, "jm_isDestroyed_0")) {
                JR.throw(Exception.jnew_1(JR.concat("Trying to add a dead: ", JR.str(rtsLayer))))
            }
            JR.send(this$targetList, "jm_addAt_2", index, rtsLayer)
            JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypointLogHelperP"), "jm_insertWaypointList_5", this$associatedAdvancedRTSGameLayer, index, rtsLayer, JR.send(this, "jm_getName_0"), this$targetList)
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_insertWaypoint_2", UnitWaypointBehavior.jvm_insertWaypoint_2)

UnitWaypointBehavior.jvm_move_0 <- function(this) {
        if (JR.send(this, "jm_isMoving_0")) {
            JR.send(this, "jm_setMovingFromStopped_1", FALSE)
        } else {
            JR.send(this, "jm_setMovingFromStopped_1", TRUE)
        }
        JR.send(this, "jm_setMoving_1", FALSE)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_move_0", UnitWaypointBehavior.jvm_move_0)

UnitWaypointBehavior.jvm_setRandomGeographicMapCellHistory_1 <- function(this, pathsList) {
        size <- JR.send(pathsList, "jm_size_0")
        JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypointLogHelperP"), "jm_setRandomGeographicMapCellHistoryList_2", this$associatedAdvancedRTSGameLayer, pathsList)
        if (size > 0) {
            geographicMapCellPositionBasicArrayList <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getRandom_1", pathsList)
            JR.send(this, "jm_setGeographicMapCellHistoryPath_1", geographicMapCellPositionBasicArrayList)
        }
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_setRandomGeographicMapCellHistory_1", UnitWaypointBehavior.jvm_setRandomGeographicMapCellHistory_1)

UnitWaypointBehavior.jvm_setGeographicMapCellHistoryPath_1 <- function(this, geographicMapCellPositionBasicArrayList) {
        this$lastPathGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
        if (JR.get(this$associatedAdvancedRTSGameLayer, "showMoreCaptionStates")) {
            JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCaptionAnimationHelper_0"), "jm_update_2", JR.get(this$unitWaypointStrings, "PATHING"), JR.get(BasicColorFactory.jm_getInstance_0(), "GREEN"))
        }
        JR.send(this$currentGeographicMapCellHistoryP, "jm_init_0")
        JR.send(this$associatedAdvancedRTSGameLayer, "jm_init_2", this$currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        JR.send(this, "jm_setTrackingWaypoint_1", TRUE)
        JR.send(JR.send(this, "jm_getCompleteTimeDelayHelper_0"), "jm_setStartTimeTNT_0")
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_setGeographicMapCellHistoryPath_1", UnitWaypointBehavior.jvm_setGeographicMapCellHistoryPath_1)

UnitWaypointBehavior.jvm_canInsertWaypoint_2 <- function(this, index, rtsLayer) {
        if (JR.send(this$targetList, "jm_size_0") > 4) {
            invisible(NULL)
        } else if (JR.send(this$targetList, "jm_contains_1", rtsLayer)) {
            invisible(NULL)
        } else {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_canInsertWaypoint_2", UnitWaypointBehavior.jvm_canInsertWaypoint_2)

UnitWaypointBehavior.jvm_addBuildingChase_2 <- function(this, allbinaryLayer, cellPosition) {
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_addBuildingChase_2", UnitWaypointBehavior.jvm_addBuildingChase_2)

UnitWaypointBehavior.jvm_moveAwayFromBuilding_1 <- function(this, buildingLayer) {
        geographicMapCellPosition <- JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCurrentGeographicMapCellPosition_0")
        list <- JR.send(JR.get(buildingLayer, "geographicMapCellPositionAreaBase"), "jm_getOccupyingGeographicMapCellPositionList_0")
        if (JR.send(list, "jm_contains_1", geographicMapCellPosition)) {
            if (JR.send(this, "jm_insertWaypoint_2", 0, this$FAKE_WAYPOINT_LAYER)) {
                JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypointLogHelperP"), "jm_moveAwayFromBuilding_1", this$associatedAdvancedRTSGameLayer)
                JR.send(this, "jm_setCurrentTargetLayerInterface_1", this$FAKE_WAYPOINT_LAYER)
                pathsList <- JR.send(buildingLayer, "jm_getMoveOutOfBuildAreaPath_1", geographicMapCellPosition)
                JR.send(this$associatedAdvancedRTSGameLayer, "jm_setClosestGeographicMapCellHistory_1", pathsList)
            }
        }
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_moveAwayFromBuilding_1", UnitWaypointBehavior.jvm_moveAwayFromBuilding_1)

UnitWaypointBehavior.jvm_needToMove_0 <- function(this) {
        JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypointLogHelperP"), "jm_needToMove_2", this$associatedAdvancedRTSGameLayer, this)
        if (JR.send(this, "jm_isTrackingWaypoint_0") || JR.same(this$sensorAction, JR.get(SensorActionFactory.jm_getInstance_0(), "EVADE")) || (!JR.same(this$currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.jm_getNullInstance_0()) && JR.send(this, "jm_getCurrentTargetDistance_0") >= JR.i32(this$longWeaponRange + JR.send(this$currentTargetLayerInterfaceP, "jm_getHalfHeight_0")))) {
            JR.send(this$repeatedToLong, "jm_setStartTimeTNT_0")
            return(TRUE)
        }
        if (JR.send(this$repeatedToLong, "jm_isTimeTNT_0")) {
            message <- JR.concat("Repeating too long: ", JR.str(JR.send(this, "jm_getMovementLogicAsString_0")))
            ForcedLogUtil.jm_log_2(message, this$associatedAdvancedRTSGameLayer)
        }
        return(FALSE)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_needToMove_0", UnitWaypointBehavior.jvm_needToMove_0)

UnitWaypointBehavior.jvm_getMovementLogicAsString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "isTrackingWaypoint: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isTrackingWaypoint_0"))
        JR.send(stringBuffer, "jm_append_1", " sensorAction: ")
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sensorAction, "name"))
        JR.send(stringBuffer, "jm_append_1", " getCurrentTargetLayerInterface: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", this$currentTargetLayerInterfaceP))
        if (!JR.same(this$currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            JR.send(stringBuffer, "jm_append_1", " Target Range: ")
            JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getCurrentTargetDistance_0"))
            JR.send(stringBuffer, "jm_append_1", " >= ")
            JR.send(stringBuffer, "jm_appendint_1", JR.i32(this$longWeaponRange + JR.send(this$currentTargetLayerInterfaceP, "jm_getHalfHeight_0")))
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_getMovementLogicAsString_0", UnitWaypointBehavior.jvm_getMovementLogicAsString_0)

UnitWaypointBehavior.jvm_isMovingFromStopped_0 <- function(this) {
        return(this$movingFromStopped)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_isMovingFromStopped_0", UnitWaypointBehavior.jvm_isMovingFromStopped_0)

UnitWaypointBehavior.jvm_setMovingFromStopped_1 <- function(this, movingFromStopped) {
        this$movingFromStopped <- movingFromStopped
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_setMovingFromStopped_1", UnitWaypointBehavior.jvm_setMovingFromStopped_1)

UnitWaypointBehavior.jvm_setWaypointPathsList_1 <- function(this, waypointPathsList) {
        this$waypointPathsListP <- waypointPathsList
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_setWaypointPathsList_1", UnitWaypointBehavior.jvm_setWaypointPathsList_1)

UnitWaypointBehavior.jvm_getWaypointPathsList_0 <- function(this) {
        return(this$waypointPathsListP)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_getWaypointPathsList_0", UnitWaypointBehavior.jvm_getWaypointPathsList_0)

UnitWaypointBehavior.jvm_isMoving_0 <- function(this) {
        return(this$moving)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_isMoving_0", UnitWaypointBehavior.jvm_isMoving_0)

UnitWaypointBehavior.jvm_setMoving_1 <- function(this, moving) {
        this$moving <- moving
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_setMoving_1", UnitWaypointBehavior.jvm_setMoving_1)

UnitWaypointBehavior.jvm_isTrackingWaypoint_0 <- function(this) {
        return(this$trackingWaypoint)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_isTrackingWaypoint_0", UnitWaypointBehavior.jvm_isTrackingWaypoint_0)

UnitWaypointBehavior.jvm_getPossibleTargetList_0 <- function(this) {
        return(this$possibleTargetList)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_getPossibleTargetList_0", UnitWaypointBehavior.jvm_getPossibleTargetList_0)

UnitWaypointBehavior.jvm_setLastPathGeographicMapCellPosition_1 <- function(this, lastPathGeographicMapCellPosition) {
        this$lastPathGeographicMapCellPosition <- lastPathGeographicMapCellPosition
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_setLastPathGeographicMapCellPosition_1", UnitWaypointBehavior.jvm_setLastPathGeographicMapCellPosition_1)

UnitWaypointBehavior.jvm_getLastPathGeographicMapCellPosition_0 <- function(this) {
        return(this$lastPathGeographicMapCellPosition)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_getLastPathGeographicMapCellPosition_0", UnitWaypointBehavior.jvm_getLastPathGeographicMapCellPosition_0)

UnitWaypointBehavior.jvm_setCurrentPathGeographicMapCellPosition_1 <- function(this, currentPathGeographicMapCellPosition) {
        this$currentPathGeographicMapCellPosition <- currentPathGeographicMapCellPosition
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_setCurrentPathGeographicMapCellPosition_1", UnitWaypointBehavior.jvm_setCurrentPathGeographicMapCellPosition_1)

UnitWaypointBehavior.jvm_getCurrentPathGeographicMapCellPosition_0 <- function(this) {
        return(this$currentPathGeographicMapCellPosition)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_getCurrentPathGeographicMapCellPosition_0", UnitWaypointBehavior.jvm_getCurrentPathGeographicMapCellPosition_0)

UnitWaypointBehavior.jvm_setSensorAction_1 <- function(this, sensorAction) {
        this$sensorAction <- sensorAction
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_setSensorAction_1", UnitWaypointBehavior.jvm_setSensorAction_1)

UnitWaypointBehavior.jvm_getSensorAction_0 <- function(this) {
        return(this$sensorAction)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_getSensorAction_0", UnitWaypointBehavior.jvm_getSensorAction_0)

UnitWaypointBehavior.jvm_setCurrentTargetLayerInterface_1 <- function(this, currentTargetLayerInterface) {
        this$currentTargetLayerInterfaceP <- currentTargetLayerInterface
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_setCurrentTargetLayerInterface_1", UnitWaypointBehavior.jvm_setCurrentTargetLayerInterface_1)

UnitWaypointBehavior.jvm_getCurrentTargetLayerInterface_0 <- function(this) {
        return(this$currentTargetLayerInterfaceP)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_getCurrentTargetLayerInterface_0", UnitWaypointBehavior.jvm_getCurrentTargetLayerInterface_0)

UnitWaypointBehavior.jvm_setCurrentTargetDistance_1 <- function(this, currentTargetDistance) {
        this$currentTargetDistance <- currentTargetDistance
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_setCurrentTargetDistance_1", UnitWaypointBehavior.jvm_setCurrentTargetDistance_1)

UnitWaypointBehavior.jvm_getCurrentTargetDistance_0 <- function(this) {
        return(this$currentTargetDistance)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_getCurrentTargetDistance_0", UnitWaypointBehavior.jvm_getCurrentTargetDistance_0)

UnitWaypointBehavior.jvm_getCompleteTimeDelayHelper_0 <- function(this) {
        return(this$completeTimeDelayHelper)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_getCompleteTimeDelayHelper_0", UnitWaypointBehavior.jvm_getCompleteTimeDelayHelper_0)

UnitWaypointBehavior.jvm_getCurrentGeographicMapCellHistory_0 <- function(this) {
        return(this$currentGeographicMapCellHistoryP)
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_getCurrentGeographicMapCellHistory_0", UnitWaypointBehavior.jvm_getCurrentGeographicMapCellHistory_0)

UnitWaypointBehavior.jvm_setTrackingWaypoint_1 <- function(this, trackingWaypoint) {
        this$trackingWaypoint <- trackingWaypoint
}
JR.defineMethod(UnitWaypointBehavior.jclass, "jm_setTrackingWaypoint_1", UnitWaypointBehavior.jvm_setTrackingWaypoint_1)



