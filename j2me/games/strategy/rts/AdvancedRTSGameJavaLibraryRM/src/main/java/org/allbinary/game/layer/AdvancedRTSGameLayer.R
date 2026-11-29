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
# package org.allbinary.game.layer

AdvancedRTSGameLayer.jclass <- JR.newClass("AdvancedRTSGameLayer", function() RTSLayer.jclass, function() list(DestroyedEventListenerInterface.jclass),
    list(shakeListener = NULL, vibration = NULL, duration = 0, parentLayer = NULL, waypointBehaviorBase = NULL), FALSE)
AdvancedRTSGameLayer.jclinitDone <- FALSE
AdvancedRTSGameLayer.jclinit <- function() {
    if (!AdvancedRTSGameLayer.jclinitDone) {
        AdvancedRTSGameLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvancedRTSGameLayer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$parentLayer <- NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()
    this$waypointBehaviorBase <- NullTickable.jm_getInstance_0()
    invisible(NULL)
}

AdvancedRTSGameLayer.jinit_18 <- function(this, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition) {
        RTSLayer.jinit_16(this, remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
        AdvancedRTSGameLayer.jfields(this)
        JR.send(this, "jm_setVisible_1", FALSE)
        JR.send(this, "jm_setWaypointBehavior_1", WaypointBehaviorBase.jnew_0())
        this$shakeListener <- JR.get(advancedRTSProperties, "shakeListener")
        this$vibration <- JR.get(advancedRTSProperties, "vibration")
        this$duration <- JR.get(advancedRTSProperties, "duration")
        JR.send(this, "jm_setParentLayer_1", parentLayer)
    invisible(this)
}
AdvancedRTSGameLayer.jnew_18 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11, jp12, jp13, jp14, jp15, jp16, jp17, jp18) { this <- JR.newObject(AdvancedRTSGameLayer.jclass); AdvancedRTSGameLayer.jinit_18(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11, jp12, jp13, jp14, jp15, jp16, jp17, jp18); this }

AdvancedRTSGameLayer.jm_createSimulated_0 <- function() {
        nullAnimationInterfaceFactoryInterface <- NullAnimationFactory.jm_getFactoryInstance_0()
        nullIndexedAnimationInterfaceFactoryInterface <- NullIndexedAnimationFactory.jm_getFactoryInstance_0()
        return(AdvancedRTSGameLayer.jnew_18(RemoteInfo.jstatic_REMOTE_INFO(), NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER(), AdvancedRTSProperties.jm_createPropertiesSimulated_0(), JR.get(GroupFactory.jm_getInstance_0(), "NULL_GROUP_ARRAY"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Health.jstatic_NULL_HEALTH(), NullRTSFormInputFactory.jm_getInstance_0(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.jm_getFactoryInstance_0(), RectangleFactory.jstatic_SINGLETON(), 0, 0, TileLayerPositionIntoViewPosition.jnew_0()))
}

AdvancedRTSGameLayer.jvm_updateWaypointBehavior_1 <- function(this, geographicMapInterface) {
        JR.sendSuper(AdvancedRTSGameLayer.jclass, this, "jm_updateWaypointBehavior_1", geographicMapInterface)
        JR.send(JR.send(JR.send(this, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0"), "jm_setAllBinaryGameLayerManager_1", this$allBinaryGameLayerManagerP)
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_updateWaypointBehavior_1", AdvancedRTSGameLayer.jvm_updateWaypointBehavior_1)

AdvancedRTSGameLayer.jvm_initVisibility_1 <- function(this, rtsPlayerLayerInterface) {
        advancedRTSPlayerLayerInterface <- rtsPlayerLayerInterface
        if (JR.send(advancedRTSPlayerLayerInterface, "jm_isLocalPlayer_0") || JR.same(JR.send(advancedRTSPlayerLayerInterface, "jm_getGameType_0"), JR.get(GameTypeFactory.jm_getInstance_0(), "BOT"))) {
            JR.send(this, "jm_setVisible_1", TRUE)
        } else {
            JR.send(this, "jm_setVisible_1", FALSE)
        }
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_initVisibility_1", AdvancedRTSGameLayer.jvm_initVisibility_1)

AdvancedRTSGameLayer.jvm_construct_1 <- function(this, rtsPlayerLayerInterface) {
        JR.sendSuper(AdvancedRTSGameLayer.jclass, this, "jm_construct_1", rtsPlayerLayerInterface)
        JR.send(this, "jm_initVisibility_1", rtsPlayerLayerInterface)
        JR.send(BuildingEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", JR.send(JR.send(this, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0"))
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_construct_1", AdvancedRTSGameLayer.jvm_construct_1)

AdvancedRTSGameLayer.jvm_setDestroyed_1 <- function(this, destroyed) {
        JR.sendSuper(AdvancedRTSGameLayer.jclass, this, "jm_setDestroyed_1", destroyed)
        if (JR.send(this, "jm_isDestroyed_0")) {
            JR.send(BuildingEventHandler.jm_getInstance_0(), "jm_removeListener_1", JR.send(JR.send(this, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0"))
            JR.send(BuildingEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
            JR.send(DestroyedEventHandler.jm_getInstance_0(), "jm_addListener_1", this)
            JR.send(RTSLayerUtil.jm_getInstance_0(), "jm_destroyAndClear_1", JR.send(JR.send(this, "jm_getWaypointBehavior_0"), "jm_getOwnedWaypointList_0"))
        }
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_setDestroyed_1", AdvancedRTSGameLayer.jvm_setDestroyed_1)

AdvancedRTSGameLayer.jvm_getParentLayer_0 <- function(this) {
        return(this$parentLayer)
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_getParentLayer_0", AdvancedRTSGameLayer.jvm_getParentLayer_0)

AdvancedRTSGameLayer.jvm_setParentLayer_1 <- function(this, parentLayer) {
        this$parentLayer <- parentLayer
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_setParentLayer_1", AdvancedRTSGameLayer.jvm_setParentLayer_1)

AdvancedRTSGameLayer.jvm_getWaypointBehavior_0 <- function(this) {
        return(this$waypointBehaviorBase)
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_getWaypointBehavior_0", AdvancedRTSGameLayer.jvm_getWaypointBehavior_0)

AdvancedRTSGameLayer.jvm_setWaypointBehavior_1 <- function(this, unitWaypointHelper) {
        this$waypointBehaviorBase <- unitWaypointHelper
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_setWaypointBehavior_1", AdvancedRTSGameLayer.jvm_setWaypointBehavior_1)

AdvancedRTSGameLayer.jvm_getWaypointLogHelper_0 <- function(this) {
        return(this$waypointLogHelperP)
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_getWaypointLogHelper_0", AdvancedRTSGameLayer.jvm_getWaypointLogHelper_0)

AdvancedRTSGameLayer.jvm_getWaypoint2LogHelper_0 <- function(this) {
        return(this$waypoint2LogHelperP)
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_getWaypoint2LogHelper_0", AdvancedRTSGameLayer.jvm_getWaypoint2LogHelper_0)

AdvancedRTSGameLayer.jvm_getWaypointRunnableLogHelper_0 <- function(this) {
        return(this$waypointRunnableLogHelperP)
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_getWaypointRunnableLogHelper_0", AdvancedRTSGameLayer.jvm_getWaypointRunnableLogHelper_0)

AdvancedRTSGameLayer.jvm_shouldAddWaypointFromBuilding_0 <- function(this) {
        if (!JR.same(this$parentLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())) {
            parentAdvancedRTSGameLayer <- this$parentLayer
            if (!JR.same(JR.send(parentAdvancedRTSGameLayer, "jm_getType_0"), 1)) {
                return(TRUE)
            }
        }
        return(FALSE)
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_shouldAddWaypointFromBuilding_0", AdvancedRTSGameLayer.jvm_shouldAddWaypointFromBuilding_0)

AdvancedRTSGameLayer.jvm_isWaypointListEmptyOrOnlyTargets_0 <- function(this) {
        if (JR.send(this, "jm_getType_0") != 1) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_isWaypointListEmptyOrOnlyTargets_0", AdvancedRTSGameLayer.jvm_isWaypointListEmptyOrOnlyTargets_0)

AdvancedRTSGameLayer.jvm_buildingChase_2 <- function(this, allbinaryLayer, cellPosition) {
        geographicMapCellPosition <- JR.send(this, "jm_getCurrentGeographicMapCellPosition_0")
        buildingDirection <- JR.send(GeographicMapDirectionUtil.jm_getInstance_0(), "jm_getDirectionFromCellPositionToAdjacentCellPosition_2", geographicMapCellPosition, cellPosition)
        angleInfo <- JR.send(JR.send(this, "jm_getRotationAnimationInterface_0"), "jm_getAngleInfoP_0")
        angle <- JR.send(FrameUtil.jm_getInstance_0(), "jm_adjustAngleToFrameAngle_1", JR.i32(JR.send(angleInfo, "jm_getAngle_0") + 90))
        gameKeyEventFactory <- GameKeyEventFactory.jm_getInstance_0()
        if (JR.same(buildingDirection, JR.get(DirectionFactory.jm_getInstance_0(), "UP"))) {
            JR.send(this$rtsLayer2LogHelper, "jm_buildingAbove_1", this)
            if (angle > 180 && angle < 360) {
                JR.send(this$rtsLayer2LogHelper, "jm_buildingChaseLeft_2", this, angle)
                JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_LEFT()))
                if (angle <= 190) {
                    return(TRUE)
                }
            } else {
                JR.send(this$rtsLayer2LogHelper, "jm_buildingChaseRight_2", this, angle)
                JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_RIGHT()))
                if (angle >= 170) {
                    return(TRUE)
                }
            }
        } else if (JR.same(buildingDirection, JR.get(DirectionFactory.jm_getInstance_0(), "DOWN"))) {
            JR.send(this$rtsLayer2LogHelper, "jm_buildingDown_1", this)
            if (angle > 180 && angle < 360) {
                JR.send(this$rtsLayer2LogHelper, "jm_buildingChaseLeft_2", this, angle)
                JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_RIGHT()))
                if (angle > 315) {
                    return(TRUE)
                }
            } else {
                JR.send(this$rtsLayer2LogHelper, "jm_buildingChaseRight_2", this, angle)
                JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_LEFT()))
                if (angle < 45) {
                    return(TRUE)
                }
            }
        } else if (JR.same(buildingDirection, JR.get(DirectionFactory.jm_getInstance_0(), "LEFT"))) {
            JR.send(this$rtsLayer2LogHelper, "jm_buildingLeft_0")
            if (angle > 90 && angle < 270) {
                JR.send(this$rtsLayer2LogHelper, "jm_buildingChaseDown_2", this, angle)
                JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_LEFT()))
                if (angle < 135) {
                    return(TRUE)
                }
            } else {
                JR.send(this$rtsLayer2LogHelper, "jm_buildingChaseUp_2", this, angle)
                JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_RIGHT()))
                if (angle > 45) {
                    return(TRUE)
                }
            }
        } else if (JR.same(buildingDirection, JR.get(DirectionFactory.jm_getInstance_0(), "RIGHT"))) {
            JR.send(this$rtsLayer2LogHelper, "jm_buildingRight_0")
            if (angle > 90 && angle < 270) {
                JR.send(this$rtsLayer2LogHelper, "jm_buildingChaseDown_2", this, angle)
                JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_RIGHT()))
                if (angle > 225) {
                    return(TRUE)
                }
            } else {
                JR.send(this$rtsLayer2LogHelper, "jm_buildingChaseUp_2", this, angle)
                JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_LEFT()))
                if (angle < 315 && angle > 180) {
                    return(TRUE)
                }
            }
        } else {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_buildingChase_2", AdvancedRTSGameLayer.jvm_buildingChase_2)

AdvancedRTSGameLayer.jvm_getSurroundingGeographicMapCellPositionList_0 <- function(this) {
        geographicMapCompositeInterface <- this$allBinaryGameLayerManagerP
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        JR.send(this$geographicMapCellPositionAreaBase, "jm_update_1", geographicMapInterface)
        return(JR.send(this$geographicMapCellPositionAreaBase, "jm_getSurroundingGeographicMapCellPositionList_0"))
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_getSurroundingGeographicMapCellPositionList_0", AdvancedRTSGameLayer.jvm_getSurroundingGeographicMapCellPositionList_0)

AdvancedRTSGameLayer.jvm_setSelected_1 <- function(this, selected) {
        JR.sendSuper(AdvancedRTSGameLayer.jclass, this, "jm_setSelected_1", selected)
        if (this$debug) {
            if (selected) {
                this$waypointLogHelperP <- WaypointSelectedLogHelper.jm_getInstance_0()
                this$waypoint2LogHelperP <- Waypoint2SelectedLogHelper.jm_getInstance_0()
                this$waypointRunnableLogHelperP <- WaypointRunnableSelectedLogHelper.jm_getInstance_0()
            } else {
                this$waypointLogHelperP <- WaypointLogHelper.jm_getInstance_0()
                this$waypoint2LogHelperP <- Waypoint2LogHelper.jm_getInstance_0()
                this$waypointRunnableLogHelperP <- WaypointRunnableLogHelper.jm_getInstance_0()
            }
        }
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_setSelected_1", AdvancedRTSGameLayer.jvm_setSelected_1)

AdvancedRTSGameLayer.jvm_onDestroyed_1 <- function(this, destroyedEvent) {
        jcaught1 <- tryCatch({
            layerInterface <- JR.send(destroyedEvent, "jm_getLayerInterface_0")
            if (JR.same(layerInterface, this)) {
                JR.send(DestroyedEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
                waypoint <- JR.send(JR.send(this, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0")
                JR.send(waypoint, "jm_reset_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "onDestroyed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AdvancedRTSGameLayer.jclass, "jm_onDestroyed_1", AdvancedRTSGameLayer.jvm_onDestroyed_1)



