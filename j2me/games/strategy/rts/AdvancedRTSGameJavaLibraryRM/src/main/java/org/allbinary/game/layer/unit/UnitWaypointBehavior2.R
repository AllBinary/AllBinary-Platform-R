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

UnitWaypointBehavior2.jclass <- JR.newClass("UnitWaypointBehavior2", function() UnitWaypointBehavior.jclass, function() list(),
    list(logUtil = NULL, unitWaypointStrings = NULL, basicColorFactory = NULL, layerDistanceUtil = NULL, pathFindingThreadPool = NULL, progressTimeDelayHelper = NULL, wanderPathsList = NULL, waypointPathRunnable = NULL, sensorRange = 0, closeRange = 0, nextUnvisitedPathGeographicMapCellPosition = NULL, afterNextUnvisitedPathGeographicMapCellPosition = NULL, waitingOnTargetPath = FALSE, waitingOnWaypointPath = FALSE, targetWithoutCachedPathLayerInterface = NULL, buildingSteeringVisitor = NULL), FALSE)
UnitWaypointBehavior2.jcell_runningWaypointPathList <- NULL
UnitWaypointBehavior2.jcell_TARGET_DISTANCE <- NULL
UnitWaypointBehavior2.jcell_TARGET_LAYER <- NULL
UnitWaypointBehavior2.jclinitDone <- FALSE
UnitWaypointBehavior2.jclinit <- function() {
    if (!UnitWaypointBehavior2.jclinitDone) {
        UnitWaypointBehavior2.jclinitDone <<- TRUE
        UnitWaypointBehavior2.jcell_runningWaypointPathList <<- BasicArrayListD.jnew_0()
        UnitWaypointBehavior2.jcell_TARGET_DISTANCE <<- "Target Distance"
        UnitWaypointBehavior2.jcell_TARGET_LAYER <<- "Target Layer"
    }
    invisible(NULL)
}
UnitWaypointBehavior2.jstatic_runningWaypointPathList <- function() { UnitWaypointBehavior2.jclinit(); UnitWaypointBehavior2.jcell_runningWaypointPathList }
UnitWaypointBehavior2.jsetstatic_runningWaypointPathList <- function(jvalue) { UnitWaypointBehavior2.jclinit(); UnitWaypointBehavior2.jcell_runningWaypointPathList <<- jvalue; invisible(jvalue) }
UnitWaypointBehavior2.jstatic_TARGET_DISTANCE <- function() { UnitWaypointBehavior2.jclinit(); UnitWaypointBehavior2.jcell_TARGET_DISTANCE }
UnitWaypointBehavior2.jsetstatic_TARGET_DISTANCE <- function(jvalue) { UnitWaypointBehavior2.jclinit(); UnitWaypointBehavior2.jcell_TARGET_DISTANCE <<- jvalue; invisible(jvalue) }
UnitWaypointBehavior2.jstatic_TARGET_LAYER <- function() { UnitWaypointBehavior2.jclinit(); UnitWaypointBehavior2.jcell_TARGET_LAYER }
UnitWaypointBehavior2.jsetstatic_TARGET_LAYER <- function(jvalue) { UnitWaypointBehavior2.jclinit(); UnitWaypointBehavior2.jcell_TARGET_LAYER <<- jvalue; invisible(jvalue) }

UnitWaypointBehavior2.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$unitWaypointStrings <- UnitWaypointStrings.jm_getInstance_0()
    this$basicColorFactory <- BasicColorFactory.jm_getInstance_0()
    this$layerDistanceUtil <- LayerDistanceUtil.jm_getInstance_0()
    this$pathFindingThreadPool <- PathFindingThreadPool.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$sensorRange <- 0
    this$closeRange <- 0
    this$nextUnvisitedPathGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    this$afterNextUnvisitedPathGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    invisible(NULL)
    invisible(NULL)
    this$targetWithoutCachedPathLayerInterface <- CollidableDestroyableDamageableLayer.jm_getNullInstance_0()
    this$buildingSteeringVisitor <- UnitWaypointBehavior2_BuildingSteeringVisitor.jnew_0()
    invisible(NULL)
}

UnitWaypointBehavior2.jinit_2 <- function(this, ownerAdvancedRTSGameLayer, fakeWaypoint) {
        UnitWaypointBehavior.jinit_2(this, ownerAdvancedRTSGameLayer, fakeWaypoint)
        UnitWaypointBehavior2.jfields(this)
        this$progressTimeDelayHelper <- TimeDelayHelper.jnew_1(5000)
        this$wanderPathsList <- BasicArrayListD.jnew_0()
        features <- Features.jm_getInstance_0()
        this$waypointPathRunnable <- (if (J2MEUtil.jm_isHTML_0()) MultipassWaypointPathRunnable.jnew_0() else WaypointPathRunnable.jnew_0())
    invisible(this)
}
UnitWaypointBehavior2.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(UnitWaypointBehavior2.jclass); UnitWaypointBehavior2.jinit_2(this, jp1, jp2); this }

UnitWaypointBehavior2.jvm_initRange_1 <- function(this, weaponRange) {
        JR.sendSuper(UnitWaypointBehavior2.jclass, this, "jm_initRange_1", weaponRange)
        this$closeRange <- weaponRange
        this$sensorRange <- JR.imul(weaponRange, 4)
        JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_initRange_3", this$associatedAdvancedRTSGameLayer, this$closeRange, this$sensorRange)
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_initRange_1", UnitWaypointBehavior2.jvm_initRange_1)

UnitWaypointBehavior2.jvm_getNextUnvisitedPathGeographicMapCellPosition_0 <- function(this) {
        return(this$nextUnvisitedPathGeographicMapCellPosition)
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_getNextUnvisitedPathGeographicMapCellPosition_0", UnitWaypointBehavior2.jvm_getNextUnvisitedPathGeographicMapCellPosition_0)

UnitWaypointBehavior2.jvm_isRunning_0 <- function(this) {
        if (JR.send(this$waypointPathRunnable, "jm_isRunning_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_isRunning_0", UnitWaypointBehavior2.jvm_isRunning_0)

UnitWaypointBehavior2.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
        if (JR.send(this$waypointPathRunnable, "jm_isRunning_0")) {
            if (!JR.same(this$waypointPathsListP, UnitWaypointBehavior2.jstatic_runningWaypointPathList())) {
                JR.send(this$waypointPathRunnable, "jm_setRunning_1", FALSE)
                if (this$waitingOnTargetPath) {
                    JR.send(this, "jm_setTargetPath_0")
                } else if (this$waitingOnWaypointPath) {
                    JR.send(this, "jm_setWaypointPath_1", JR.send(this$waypointPathRunnable, "jm_getTargetLayer_0"))
                } else {
                    JR.throw(Exception.jnew_1("Should not happen"))
                }
            } else {
                return(invisible(NULL))
            }
        }
        JR.send(this, "jm_processTargetList_0")
        if (!JR.send(this$waypointPathRunnable, "jm_isRunning_0")) {
            JR.send(this, "jm_processWaypoint_0")
        } else {
            return(invisible(NULL))
        }
        if (!JR.send(this$waypointPathRunnable, "jm_isRunning_0")) {
            JR.send(this, "jm_processTargeting_0")
        } else {
            return(invisible(NULL))
        }
        if (!JR.send(this$waypointPathRunnable, "jm_isRunning_0")) {
            JR.send(this, "jm_teleportIfNoProgress_0")
        } else {
            return(invisible(NULL))
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_processTick_1", UnitWaypointBehavior2.jvm_processTick_1)

UnitWaypointBehavior2.jvm_onEnemyMovement_1 <- function(this, layerInterface) {
        anotherTargetDistance <- JR.send(this$layerDistanceUtil, "jm_getDistance_2", this$associatedAdvancedRTSGameLayer, layerInterface)
        if (JR.same(layerInterface, this$currentTargetLayerInterfaceP)) {
            JR.send(this, "jm_setCurrentTargetDistance_1", anotherTargetDistance)
        } else {
            JR.send(this, "jm_processPossibleTarget_2", layerInterface, anotherTargetDistance)
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_onEnemyMovement_1", UnitWaypointBehavior2.jvm_onEnemyMovement_1)

UnitWaypointBehavior2.jvm_processPossibleTarget_2 <- function(this, layerInterface, anotherTargetDistance) {
        isShorterThanCurrentTargetDistance <- JR.send(this, "jm_getCurrentTargetDistance_0") > anotherTargetDistance
        isCurrentTargetDestroyed <- !JR.same(this$currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.jm_getNullInstance_0()) && JR.send(this$currentTargetLayerInterfaceP, "jm_isDestroyed_0")
        JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_processPossibleTarget_6", this$associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if (JR.send(this, "jm_isWaypointListEmptyOrOnlyTargets_0") && JR.send(this, "jm_isInSensorRange_2", layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_processSetTarget_4", this$associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            JR.send(this, "jm_setTarget_2", layerInterface, anotherTargetDistance)
        } else if (JR.send(this, "jm_isCloseRange_2", layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)) {
            JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_processPossibleTargetCloser_4", this$associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            JR.send(this, "jm_setTarget_2", layerInterface, anotherTargetDistance)
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_processPossibleTarget_2", UnitWaypointBehavior2.jvm_processPossibleTarget_2)

UnitWaypointBehavior2.jvm_teleportIfNoProgress_0 <- function(this) {
        if (JR.send(this, "jm_isTrackingWaypoint_0") || JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getParentLayer_0"), "jm_isDestroyed_0")) {
            if (JR.send(this$progressTimeDelayHelper, "jm_isTimeTNT_0") && !JR.same(this$nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
                JR.send(this$associatedAdvancedRTSGameLayer, "jm_teleportTo_1", this$nextUnvisitedPathGeographicMapCellPosition)
            }
            if (JR.send(JR.send(this, "jm_getCompleteTimeDelayHelper_0"), "jm_isTimeTNT_0")) {
                geographicMapCellPosition <- JR.send(JR.send(this$currentGeographicMapCellHistoryP, "jm_getTracked_0"), "jm_get_1", JR.i32(JR.send(this$currentGeographicMapCellHistoryP, "jm_getSize_0") - 1))
                JR.send(this$associatedAdvancedRTSGameLayer, "jm_teleportTo_1", geographicMapCellPosition)
            }
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_teleportIfNoProgress_0", UnitWaypointBehavior2.jvm_teleportIfNoProgress_0)

UnitWaypointBehavior2.jvm_setTarget_2 <- function(this, layerInterface, anotherTargetDistance) {
        JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_setTarget_4", this$associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
        JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCaptionAnimationHelper_0"), "jm_update_2", JR.get(this$unitWaypointStrings, "TARGET"), JR.get(BasicColorFactory.jm_getInstance_0(), "GREEN"))
        JR.send(this$associatedAdvancedRTSGameLayer, "jm_setLoad_1", 0)
        JR.send(this, "jm_setCurrentTargetDistance_1", anotherTargetDistance)
        JR.send(this, "jm_setCurrentTargetLayerInterface_1", layerInterface)
        JR.send(this, "jm_setTrackingWaypoint_1", FALSE)
        JR.send(this$targetList, "jm_clear_0")
        if (!JR.send(this, "jm_isCloseRange_2", layerInterface, anotherTargetDistance) && JR.send(this, "jm_canInsertWaypoint_2", 0, this$currentTargetLayerInterfaceP)) {
            geographicMapCellPosition <- JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCurrentGeographicMapCellPosition_0")
            pathFindingLayerInterface <- (this$currentTargetLayerInterfaceP)
            waypoint <- JR.send(JR.send(pathFindingLayerInterface, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0")
            list <- JR.send(waypoint, "jm_getPathsListFromCacheOnly_1", geographicMapCellPosition)
            JR.send(this, "jm_setWaypointPathsList_1", list)
            if (is.null(this$waypointPathsListP)) {
                this$targetWithoutCachedPathLayerInterface <- this$currentTargetLayerInterfaceP
            } else if (JR.send(this$waypointPathsListP, "jm_size_0") != 0) {
                JR.send(this, "jm_setTargetPath_0")
            }
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_setTarget_2", UnitWaypointBehavior2.jvm_setTarget_2)

UnitWaypointBehavior2.jvm_setTargetPath_0 <- function(this) {
        if (!JR.same(this$currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            if (JR.send(this$currentTargetLayerInterfaceP, "jm_isDestroyed_0")) {
                JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_setTargetPath_1", this$associatedAdvancedRTSGameLayer)
                JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCaptionAnimationHelper_0"), "jm_update_2", JR.get(this$unitWaypointStrings, "KILL"), JR.get(this$basicColorFactory, "ORANGE"))
                JR.send(this, "jm_clearTarget_0")
                return(invisible(NULL))
            }
            if (JR.same(this$currentTargetLayerInterfaceP, JR.send(this$waypointPathRunnable, "jm_getTargetLayer_0"))) {
                JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_setTargetPathIgnoreNewPath_2", this$associatedAdvancedRTSGameLayer, this)
                JR.send(this, "jm_insertWaypoint_2", 0, this$currentTargetLayerInterfaceP)
                JR.send(this, "jm_setRandomGeographicMapCellHistory_1", this$waypointPathsListP)
            }
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_setTargetPath_0", UnitWaypointBehavior2.jvm_setTargetPath_0)

UnitWaypointBehavior2.jvm_setGeographicMapCellHistoryPath_1 <- function(this, geographicMapCellPositionBasicArrayList) {
        JR.send(this, "jm_setCurrentPathGeographicMapCellPosition_1", SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        this$nextUnvisitedPathGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
        JR.sendSuper(UnitWaypointBehavior2.jclass, this, "jm_setGeographicMapCellHistoryPath_1", geographicMapCellPositionBasicArrayList)
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_setGeographicMapCellHistoryPath_1", UnitWaypointBehavior2.jvm_setGeographicMapCellHistoryPath_1)

UnitWaypointBehavior2.jvm_processWaypoint_0 <- function(this) {
        size <- JR.send(this$targetList, "jm_size_0")
        if (size > 0) {
            targetLayer <- JR.send(this$targetList, "jm_get_1", 0)
            JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_processWaypoint_4", this$associatedAdvancedRTSGameLayer, this, targetLayer, size)
            if (JR.send(targetLayer, "jm_isDestroyed_0")) {
                JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCaptionAnimationHelper_0"), "jm_update_2", JR.get(this$unitWaypointStrings, "WAYPOINT_DESTROYED_SHORT"), JR.get(this$basicColorFactory, "YELLOW"))
                JR.send(this, "jm_removeWaypoint_2", targetLayer, JR.get(this$unitWaypointStrings, "WAYPOINT_DESTROYED"))
            } else {
                geographicMapCellPosition <- JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCurrentGeographicMapCellPosition_0")
                if (JR.send(this, "jm_isTrackingWaypoint_0")) {
                    JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_processWaypointTracked_2", this$associatedAdvancedRTSGameLayer, this)
                    if (JR.send(this, "jm_visitIfAtMidPoint_1", geographicMapCellPosition)) {
                        JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_processWaypointTrackedVisit_2", this$associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    }
                    if (JR.send(this$currentGeographicMapCellHistoryP, "jm_isAllVisited2_0") && !JR.same(this$currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
                        oldWaypointLayer <- this$currentTargetLayerInterfaceP
                        JR.send(JR.send(JR.send(oldWaypointLayer, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0"), "jm_visit_1", this$associatedAdvancedRTSGameLayer)
                        JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCaptionAnimationHelper_0"), "jm_update_2", JR.get(this$unitWaypointStrings, "ALL_VISITED_SHORT"), JR.get(this$basicColorFactory, "GREEN"))
                        JR.send(this, "jm_removeWaypoint_2", this$currentTargetLayerInterfaceP, JR.get(this$unitWaypointStrings, "ALL_VISITED"))
                    }
                } else if (is.null(this$currentTargetLayerInterfaceP) || this$waypointOverridesAttacking) {
                    list <- JR.send(JR.send(JR.send(targetLayer, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0"), "jm_getPathsListFromCacheOnly_1", geographicMapCellPosition)
                    JR.send(this, "jm_setWaypointPathsList_1", list)
                    if (is.null(this$waypointPathsListP)) {
                        this$waitingOnWaypointPath <- TRUE
                        JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCaptionAnimationHelper_0"), "jm_update_2", JR.get(this$unitWaypointStrings, "THINKING"), JR.get(this$basicColorFactory, "GREEN"))
                        JR.send(this, "jm_runWaypointPathTask_1", targetLayer)
                        return(invisible(NULL))
                    }
                    JR.send(this, "jm_setWaypointPath_1", targetLayer)
                }
            }
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_processWaypoint_0", UnitWaypointBehavior2.jvm_processWaypoint_0)

UnitWaypointBehavior2.jvm_wander_0 <- function(this) {
        if (JR.send(this$currentGeographicMapCellHistoryP, "jm_isAllVisited2_0")) {
            JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_wander_1", this$associatedAdvancedRTSGameLayer)
            JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCaptionAnimationHelper_0"), "jm_update_2", JR.get(this$unitWaypointStrings, "WANDERING"), JR.get(this$basicColorFactory, "RED"))
            JR.send(this$wanderPathsList, "jm_clear_0")
            JR.send(this$wanderPathsList, "jm_add_1", JR.send(this$associatedAdvancedRTSGameLayer, "jm_getSurroundingGeographicMapCellPositionList_0"))
            JR.send(this, "jm_setRandomGeographicMapCellHistory_1", this$wanderPathsList)
        }
        JR.send(this, "jm_visitIfAtMidPoint_1", JR.send(this, "jm_getCurrentPathGeographicMapCellPosition_0"))
        JR.send(this, "jm_updateCurrentPathGeographicMapCellPosition_0")
        JR.send(this$associatedAdvancedRTSGameLayer, "jm_trackTo_1", JR.get(this$unitWaypointStrings, "NEXT_PATH_NODE"))
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_wander_0", UnitWaypointBehavior2.jvm_wander_0)

UnitWaypointBehavior2.jvm_visitIfAtMidPoint_1 <- function(this, geographicMapCellPosition) {
        unitLayer <- this$associatedAdvancedRTSGameLayer
        if (!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && JR.same(this$nextUnvisitedPathGeographicMapCellPosition, geographicMapCellPosition)) {
            point <- JR.send(geographicMapCellPosition, "jm_getMidPoint_0")
            afterNextPoint <- JR.send(this$afterNextUnvisitedPathGeographicMapCellPosition, "jm_getMidPoint_0")
            beyondMidPoint <- TRUE
            if (JR.send(geographicMapCellPosition, "jm_getColumn_0") == JR.send(this$afterNextUnvisitedPathGeographicMapCellPosition, "jm_getColumn_0")) {
                invisible(NULL)
            } else if (JR.send(point, "jm_getX_0") < JR.send(afterNextPoint, "jm_getX_0")) {
                if (JR.i32(JR.send(unitLayer, "jm_getXP_0") + JR.send(unitLayer, "jm_getHalfWidth_0")) < JR.send(point, "jm_getX_0")) {
                    beyondMidPoint <- FALSE
                }
            } else {
                if (JR.i32(JR.send(unitLayer, "jm_getXP_0") + JR.send(unitLayer, "jm_getHalfWidth_0")) > JR.send(point, "jm_getX_0")) {
                    beyondMidPoint <- FALSE
                }
            }
            if (JR.send(geographicMapCellPosition, "jm_getRow_0") == JR.send(this$afterNextUnvisitedPathGeographicMapCellPosition, "jm_getRow_0")) {
                invisible(NULL)
            } else if (JR.send(point, "jm_getY_0") < JR.send(afterNextPoint, "jm_getY_0")) {
                if (JR.i32(JR.send(unitLayer, "jm_getYP_0") + JR.send(unitLayer, "jm_getHalfHeight_0")) < JR.send(point, "jm_getY_0")) {
                    beyondMidPoint <- FALSE
                }
            } else {
                if (JR.i32(JR.send(unitLayer, "jm_getYP_0") + JR.send(unitLayer, "jm_getHalfHeight_0")) > JR.send(point, "jm_getY_0")) {
                    beyondMidPoint <- FALSE
                }
            }
            if (beyondMidPoint) {
                return(JR.send(this$currentGeographicMapCellHistoryP, "jm_visit_1", geographicMapCellPosition))
            }
        }
        return(FALSE)
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_visitIfAtMidPoint_1", UnitWaypointBehavior2.jvm_visitIfAtMidPoint_1)

UnitWaypointBehavior2.jvm_processTargetList_0 <- function(this) {
        this$targetWithoutCachedPathLayerInterface <- CollidableDestroyableDamageableLayer.jm_getNullInstance_0()
        {
            index <- JR.i32(JR.send(JR.send(this, "jm_getPossibleTargetList_0"), "jm_size_0") - 1)
            while (index >= 0) {
            layerInterface <- JR.send(JR.send(this, "jm_getPossibleTargetList_0"), "jm_get_1", index)
            if (JR.send(layerInterface, "jm_isDestroyed_0")) {
                JR.send(JR.send(this, "jm_getPossibleTargetList_0"), "jm_remove_1", layerInterface)
            } else {
                JR.send(this, "jm_onEnemyMovement_1", layerInterface)
            }
                index <- JR.i32(index - 1)
            }
        }
        if (!JR.same(this$targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            this$waitingOnTargetPath <- TRUE
            JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCaptionAnimationHelper_0"), "jm_update_2", JR.get(this$unitWaypointStrings, "THINKING_ABOUT_TARGET"), JR.get(this$basicColorFactory, "GREEN"))
            JR.send(this, "jm_runWaypointPathTask_1", this$currentTargetLayerInterfaceP)
        }
        JR.send(JR.send(this, "jm_getPossibleTargetList_0"), "jm_clear_0")
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_processTargetList_0", UnitWaypointBehavior2.jvm_processTargetList_0)

UnitWaypointBehavior2.jvm_processTargeting_0 <- function(this) {
        if (!JR.same(this$currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.jm_getNullInstance_0()) && (JR.send(this, "jm_isInSensorRange_2", this$currentTargetLayerInterfaceP, JR.send(this, "jm_getCurrentTargetDistance_0")) || JR.send(this, "jm_isTrackingWaypoint_0"))) {
            if (JR.send(this$currentTargetLayerInterfaceP, "jm_isDestroyed_0")) {
                JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_targetDestroyed_1", this$associatedAdvancedRTSGameLayer)
                JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCaptionAnimationHelper_0"), "jm_update_2", JR.get(this$unitWaypointStrings, "KILL"), JR.get(this$basicColorFactory, "ORANGE"))
                JR.send(this, "jm_clearTarget_0")
                return(invisible(NULL))
            }
            dx <- 0
            dy <- 0
            if (JR.send(this, "jm_isTrackingWaypoint_0")) {
                JR.send(this, "jm_updateCurrentPathGeographicMapCellPosition_0")
                point <- JR.send(this$nextUnvisitedPathGeographicMapCellPosition, "jm_getMidPoint_0")
                dx <- JR.i32(JR.i32(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getXP_0") + JR.send(this$associatedAdvancedRTSGameLayer, "jm_getHalfWidth_0")) - JR.send(point, "jm_getX_0"))
                dy <- JR.i32(JR.i32(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getYP_0") + JR.send(this$associatedAdvancedRTSGameLayer, "jm_getHalfHeight_0")) - JR.send(point, "jm_getY_0"))
                JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_processTargeting_3", this$associatedAdvancedRTSGameLayer, dx, dy)
            } else {
                JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_processTargetingNonWayPoint_3", this$associatedAdvancedRTSGameLayer, dx, dy)
                dx <- JR.i32((JR.i32(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getXP_0") + JR.send(this$associatedAdvancedRTSGameLayer, "jm_getHalfWidth_0"))) - (JR.i32(JR.send(this$currentTargetLayerInterfaceP, "jm_getXP_0") + JR.send(this$currentTargetLayerInterfaceP, "jm_getHalfWidth_0"))))
                dy <- JR.i32((JR.i32(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getYP_0") + JR.send(this$associatedAdvancedRTSGameLayer, "jm_getHalfHeight_0"))) - (JR.i32(JR.send(this$currentTargetLayerInterfaceP, "jm_getYP_0") + JR.send(this$currentTargetLayerInterfaceP, "jm_getHalfHeight_0"))))
            }
            JR.send(this$associatedAdvancedRTSGameLayer, "jm_trackToDXY_2", dx, dy)
        } else {
            if (JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getParentLayer_0"), "jm_isDestroyed_0")) {
                JR.send(this, "jm_wander_0")
            } else {
                if (JR.get(this$associatedAdvancedRTSGameLayer, "showMoreCaptionStates")) {
                    JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCaptionAnimationHelper_0"), "jm_update_2", JR.get(this$unitWaypointStrings, "STOP"), JR.get(this$basicColorFactory, "YELLOW"))
                }
                JR.send(this$associatedAdvancedRTSGameLayer, "jm_allStop_0")
            }
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_processTargeting_0", UnitWaypointBehavior2.jvm_processTargeting_0)

UnitWaypointBehavior2.jvm_updateCurrentPathGeographicMapCellPosition_0 <- function(this) {
        JR.send(this, "jm_setLastPathGeographicMapCellPosition_1", JR.send(this, "jm_getCurrentPathGeographicMapCellPosition_0"))
        JR.send(this, "jm_setCurrentPathGeographicMapCellPosition_1", this$nextUnvisitedPathGeographicMapCellPosition)
        this$nextUnvisitedPathGeographicMapCellPosition <- JR.send(this$currentGeographicMapCellHistoryP, "jm_getFirstUnvisited_0")
        this$afterNextUnvisitedPathGeographicMapCellPosition <- JR.send(this$currentGeographicMapCellHistoryP, "jm_getAfterIfNotLast_1", this$nextUnvisitedPathGeographicMapCellPosition)
        if (!JR.same(JR.send(this, "jm_getCurrentPathGeographicMapCellPosition_0"), this$nextUnvisitedPathGeographicMapCellPosition)) {
            JR.send(this$progressTimeDelayHelper, "jm_setStartTimeTNT_0")
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_updateCurrentPathGeographicMapCellPosition_0", UnitWaypointBehavior2.jvm_updateCurrentPathGeographicMapCellPosition_0)

UnitWaypointBehavior2.jvm_setWaypointPath_1 <- function(this, waypointLayer) {
        if (JR.send(this$waypointPathsListP, "jm_size_0") != 0) {
            JR.send(this, "jm_setCurrentTargetLayerInterface_1", waypointLayer)
            MAX <- Integer.jstatic_MAX_VALUE()
            JR.send(this, "jm_setCurrentTargetDistance_1", MAX)
            JR.send(this, "jm_setRandomGeographicMapCellHistory_1", this$waypointPathsListP)
        } else {
            JR.send(JR.send(JR.send(waypointLayer, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0"), "jm_visit_1", this$associatedAdvancedRTSGameLayer)
            JR.send(JR.send(this$associatedAdvancedRTSGameLayer, "jm_getCaptionAnimationHelper_0"), "jm_update_2", JR.get(this$unitWaypointStrings, "ALREADY_THERE_SHORT"), JR.get(this$basicColorFactory, "YELLOW"))
            JR.send(this, "jm_removeWaypoint_2", waypointLayer, JR.get(this$unitWaypointStrings, "ALREADY_THERE"))
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_setWaypointPath_1", UnitWaypointBehavior2.jvm_setWaypointPath_1)

UnitWaypointBehavior2.jvm_runWaypointPathTask_1 <- function(this, waypointLayer) {
        JR.send(this, "jm_setWaypointPathsList_1", UnitWaypointBehavior2.jstatic_runningWaypointPathList())
        if (JR.send(this$waypointPathRunnable, "jm_isRunning_0")) {
            JR.throw(Exception.jnew_1("Should never be running here"))
        }
        JR.send(this$waypointPathRunnable, "jm_setRunning_1", TRUE)
        JR.send(this$waypointPathRunnable, "jm_setUnitLayer_1", this$associatedAdvancedRTSGameLayer)
        JR.send(this$waypointPathRunnable, "jm_setTargetLayer_1", waypointLayer)
        JR.send(this$pathFindingThreadPool, "jm_runTask_1", this$waypointPathRunnable)
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_runWaypointPathTask_1", UnitWaypointBehavior2.jvm_runWaypointPathTask_1)

UnitWaypointBehavior2.jvm_removeWaypoint_2 <- function(this, waypointLayer, reason) {
        JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_removeWaypoint_4", this$associatedAdvancedRTSGameLayer, this, waypointLayer, reason)
        JR.send(this$targetList, "jm_remove_1", waypointLayer)
        JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_removeWaypointList_3", this$associatedAdvancedRTSGameLayer, this, this$targetList)
        if (JR.same(this$currentTargetLayerInterfaceP, waypointLayer)) {
            JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_removeWaypointClear_1", this$associatedAdvancedRTSGameLayer)
            JR.send(this, "jm_clearTarget_0")
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_removeWaypoint_2", UnitWaypointBehavior2.jvm_removeWaypoint_2)

UnitWaypointBehavior2.jvm_clearTarget_0 <- function(this) {
        JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_clearTarget_1", this$associatedAdvancedRTSGameLayer)
        JR.send(this, "jm_setCurrentTargetLayerInterface_1", CollidableDestroyableDamageableLayer.jm_getNullInstance_0())
        JR.send(this, "jm_setTrackingWaypoint_1", FALSE)
        MAX <- Integer.jstatic_MAX_VALUE()
        JR.send(this, "jm_setCurrentTargetDistance_1", MAX)
        JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_fireEvent_1", JR.send(this$associatedAdvancedRTSGameLayer, "jm_getTrackingEvent_0"))
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_clearTarget_0", UnitWaypointBehavior2.jvm_clearTarget_0)

UnitWaypointBehavior2.jvm_isWaypointListEmptyOrOnlyTargets_0 <- function(this) {
        list <- this$targetList
        if (JR.send(list, "jm_size_0") == 0) {
            return(TRUE)
        }
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            layerInterface <- JR.send(list, "jm_get_1", index)
            if (JR.send(layerInterface, "jm_isWaypointListEmptyOrOnlyTargets_0")) {
                return(FALSE)
            }
                index <- JR.i32(index - 1)
            }
        }
        return(TRUE)
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_isWaypointListEmptyOrOnlyTargets_0", UnitWaypointBehavior2.jvm_isWaypointListEmptyOrOnlyTargets_0)

UnitWaypointBehavior2.jvm_isCloseRange_2 <- function(this, layerInterface, targetDistance) {
        return(targetDistance < JR.i32(this$closeRange + JR.send(layerInterface, "jm_getHalfHeight_0")))
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_isCloseRange_2", UnitWaypointBehavior2.jvm_isCloseRange_2)

UnitWaypointBehavior2.jvm_isInSensorRange_2 <- function(this, layerInterface, targetDistance) {
        return(targetDistance < JR.i32(this$sensorRange + JR.send(layerInterface, "jm_getHalfHeight_0")))
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_isInSensorRange_2", UnitWaypointBehavior2.jvm_isInSensorRange_2)

UnitWaypointBehavior2.jvm_getCurrentTargetingStateString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        if (!JR.same(this$currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            JR.send(stringBuffer, "jm_append_1", UnitWaypointBehavior2.jstatic_TARGET_LAYER())
            JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
            JR.send(stringBuffer, "jm_append_1", JR.send(this$currentTargetLayerInterfaceP, "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", " with ")
            JR.send(stringBuffer, "jm_append_1", UnitWaypointBehavior2.jstatic_TARGET_DISTANCE())
            JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
            JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getCurrentTargetDistance_0"))
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_getCurrentTargetingStateString_0", UnitWaypointBehavior2.jvm_getCurrentTargetingStateString_0)

UnitWaypointBehavior2.jvm_addWaypointFromUser_1 <- function(this, advancedRTSGameLayer) {
        if (JR.send(advancedRTSGameLayer, "jm_isDestroyed_0")) {
            JR.throw(Exception.jnew_1(JR.concat("Trying to add a dead: ", JR.str(advancedRTSGameLayer))))
        }
        JR.send(JR.get(this$associatedAdvancedRTSGameLayer, "waypoint2LogHelperP"), "jm_addWaypointFromUser_2", this$associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        JR.send(this$targetList, "jm_clear_0")
        JR.send(this$targetList, "jm_add_1", advancedRTSGameLayer)
        JR.send(this, "jm_clearTarget_0")
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_addWaypointFromUser_1", UnitWaypointBehavior2.jvm_addWaypointFromUser_1)

UnitWaypointBehavior2.jvm_addBuildingChase_2 <- function(this, allbinaryLayer, cellPosition) {
        if (!JR.send(JR.send(this$buildingSteeringVisitor, "jm_getList_0"), "jm_contains_1", allbinaryLayer)) {
            JR.send(JR.send(this$buildingSteeringVisitor, "jm_getList_0"), "jm_add_1", allbinaryLayer)
            JR.send(JR.send(this$buildingSteeringVisitor, "jm_getPositionList_0"), "jm_add_1", cellPosition)
        }
        if (!JR.send(JR.send(this, "jm_getSteeringVisitorList_0"), "jm_contains_1", this$buildingSteeringVisitor)) {
            JR.send(JR.send(this, "jm_getSteeringVisitorList_0"), "jm_add_1", this$buildingSteeringVisitor)
        }
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_addBuildingChase_2", UnitWaypointBehavior2.jvm_addBuildingChase_2)

UnitWaypointBehavior2.jvm_buildingChase_2 <- function(this, allbinaryLayer, cellPosition) {
        return(JR.send(this$associatedAdvancedRTSGameLayer, "jm_buildingChase_2", allbinaryLayer, cellPosition))
}
JR.defineMethod(UnitWaypointBehavior2.jclass, "jm_buildingChase_2", UnitWaypointBehavior2.jvm_buildingChase_2)

UnitWaypointBehavior2_BuildingSteeringVisitor.jclass <- JR.newClass("UnitWaypointBehavior2_BuildingSteeringVisitor", function() SteeringVisitor.jclass, function() list(),
    list(positionList = NULL), FALSE)
UnitWaypointBehavior2_BuildingSteeringVisitor.jclinitDone <- FALSE
UnitWaypointBehavior2_BuildingSteeringVisitor.jclinit <- function() {
    if (!UnitWaypointBehavior2_BuildingSteeringVisitor.jclinitDone) {
        UnitWaypointBehavior2_BuildingSteeringVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UnitWaypointBehavior2_BuildingSteeringVisitor.jfields <- function(this) {
    this$positionList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
UnitWaypointBehavior2_BuildingSteeringVisitor.jinit_0 <- function(this) {
    SteeringVisitor.jinit_0(this)
    UnitWaypointBehavior2_BuildingSteeringVisitor.jfields(this)
    invisible(this)
}
UnitWaypointBehavior2_BuildingSteeringVisitor.jnew_0 <- function() { this <- JR.newObject(UnitWaypointBehavior2_BuildingSteeringVisitor.jclass); UnitWaypointBehavior2_BuildingSteeringVisitor.jinit_0(this); this }

UnitWaypointBehavior2_BuildingSteeringVisitor.jvm_visit_1 <- function(this, anyType) {
            logUtil <- LogUtil.jm_getInstance_0()
            jcaught1 <- tryCatch({
                if (JR.send(JR.send(this, "jm_getList_0"), "jm_size_0") > 0) {
                    allbinaryLayer <- JR.send(JR.send(this, "jm_getList_0"), "jm_get_1", 0)
                    cellPosition <- JR.send(JR.send(this, "jm_getPositionList_0"), "jm_get_1", 0)
                    clear <- JR.send(this, "jm_buildingChase_2", allbinaryLayer, cellPosition)
                    if (clear) {
                        JR.send(JR.send(this, "jm_getList_0"), "jm_clear_0")
                        JR.send(this$positionList, "jm_clear_0")
                        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
                    }
                    return(JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
                }
                return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "visit", e)
                return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
                } else JR.throw(jcaught1)
            }
}
JR.defineMethod(UnitWaypointBehavior2_BuildingSteeringVisitor.jclass, "jm_visit_1", UnitWaypointBehavior2_BuildingSteeringVisitor.jvm_visit_1)

UnitWaypointBehavior2_BuildingSteeringVisitor.jvm_getPositionList_0 <- function(this) {
            return(this$positionList)
}
JR.defineMethod(UnitWaypointBehavior2_BuildingSteeringVisitor.jclass, "jm_getPositionList_0", UnitWaypointBehavior2_BuildingSteeringVisitor.jvm_getPositionList_0)




