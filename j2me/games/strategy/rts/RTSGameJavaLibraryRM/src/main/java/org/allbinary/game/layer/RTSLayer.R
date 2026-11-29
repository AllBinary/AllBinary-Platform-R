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

RTSLayer.jclass <- JR.newClass("RTSLayer", function() MultiPlayerGameLayer.jclass, function() list(TickableInterface.jclass, GameInputInterface.jclass, GameKeyEventSourceInterface.jclass, RTSInterface.jclass, PathFindingLayerInterface.jclass),
    list(debug = FALSE, showMoreCaptionStates = FALSE, inputProcessorArray = NULL, rtsLayer2LogHelper = NULL, waypointLogHelperP = NULL, waypoint2LogHelperP = NULL, waypointRunnableLogHelperP = NULL, rtsFormInput = NULL, verticleBuildAnimationInterface = NULL, rangeAnimation = NULL, initRangeAnimation = NULL, sensorRangeAnimation = NULL, initSensorRangeAnimation = NULL, baseAnimationInterface = NULL, buildFrameTimeHelper = NULL, buildAnimationInterface = NULL, animationInterface = NULL, initAnimationInterface = NULL, indexedButShouldBeRotationAnimationInterface = NULL, emptyAnimationInterface = NULL, destroyAnimationInterface = NULL, fireTimeHelper = NULL, rootName = NULL, hashtable = NULL, BUILD_VALUE = 0, geographicMapCellPositionAreaBase = NULL, healthInterface = NULL, level = 0, maxLevel = 0, hackVerticleBuild = 0, slightAngle = 0, percentCompleteP = 0, destroyed = FALSE, selected = FALSE, rtsLayerUtil = NULL, layerDistanceUtil = NULL), FALSE)
RTSLayer.jcell_id <- 0
RTSLayer.jcell_MAIN_INDEX <- 0
RTSLayer.jcell_SECONDARY_INDEX <- 0
RTSLayer.jclinitDone <- FALSE
RTSLayer.jclinit <- function() {
    if (!RTSLayer.jclinitDone) {
        RTSLayer.jclinitDone <<- TRUE
        RTSLayer.jcell_id <<- 0
        RTSLayer.jcell_MAIN_INDEX <<- 0
        RTSLayer.jcell_SECONDARY_INDEX <<- 1
    }
    invisible(NULL)
}
RTSLayer.jstatic_id <- function() { RTSLayer.jclinit(); RTSLayer.jcell_id }
RTSLayer.jsetstatic_id <- function(jvalue) { RTSLayer.jclinit(); RTSLayer.jcell_id <<- jvalue; invisible(jvalue) }
RTSLayer.jstatic_MAIN_INDEX <- function() { RTSLayer.jclinit(); RTSLayer.jcell_MAIN_INDEX }
RTSLayer.jsetstatic_MAIN_INDEX <- function(jvalue) { RTSLayer.jclinit(); RTSLayer.jcell_MAIN_INDEX <<- jvalue; invisible(jvalue) }
RTSLayer.jstatic_SECONDARY_INDEX <- function() { RTSLayer.jclinit(); RTSLayer.jcell_SECONDARY_INDEX }
RTSLayer.jsetstatic_SECONDARY_INDEX <- function(jvalue) { RTSLayer.jclinit(); RTSLayer.jcell_SECONDARY_INDEX <<- jvalue; invisible(jvalue) }

RTSLayer.jfields <- function(this) {
    this$debug <- TRUE
    this$showMoreCaptionStates <- this$debug
    this$inputProcessorArray <- JR.newArray(NULL, JR.get(InputFactory.jm_getInstance_0(), "MAX"))
    this$rtsLayer2LogHelper <- RTSLayer2LogHelper.jm_getInstance_0()
    this$waypointLogHelperP <- WaypointLogHelper.jm_getInstance_0()
    this$waypoint2LogHelperP <- Waypoint2LogHelper.jm_getInstance_0()
    this$waypointRunnableLogHelperP <- WaypointRunnableLogHelper.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$buildFrameTimeHelper <- TimeDelayHelper.jnew_1(50)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$fireTimeHelper <- TimeDelayHelper.jnew_1(700)
    invisible(NULL)
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    this$BUILD_VALUE <- 63
    invisible(NULL)
    this$healthInterface <- Health.jstatic_NULL_HEALTH()
    this$level <- 1
    this$maxLevel <- 1
    this$hackVerticleBuild <- this$BUILD_VALUE
    this$slightAngle <- 0
    invisible(NULL)
    this$destroyed <- FALSE
    this$selected <- FALSE
    this$rtsLayerUtil <- RTSLayerUtil.jm_getInstance_0()
    this$layerDistanceUtil <- LayerDistanceUtil.jm_getInstance_0()
    invisible(NULL)
}

RTSLayer.jinit_16 <- function(this, remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition) {
        MultiPlayerGameLayer.jinit_5(this, remoteInfo, groupInterface, name, rectangle, viewPosition)
        RTSLayer.jfields(this)
        JR.send(this, "jm_initInputProcessors_0")
        this$rootName <- rootName
        this$healthInterface <- healthInterface
        this$rtsFormInput <- rtsFormInput
        JR.send(this, "jm_setPosition_3", x, y, this$z)
        this$verticleBuildAnimationInterface <- JR.send(verticleBuildAnimationInterfaceFactoryInterface, "jm_getInstance_1", 0)
        this$buildAnimationInterface <- JR.send(buildAnimationInterfaceFactoryInterface, "jm_getInstance_1", 0)
        this$baseAnimationInterface <- JR.send(baseAnimationInterfaceFactoryInterface, "jm_getInstance_1", 0)
        this$emptyAnimationInterface <- JR.send(emptyAnimationInterfaceFactoryInterface, "jm_getInstance_1", 0)
        this$indexedButShouldBeRotationAnimationInterface <- JR.send(animationInterfaceFactoryInterface, "jm_getInstance_1", 0)
        this$initAnimationInterface <- this$indexedButShouldBeRotationAnimationInterface
        this$destroyAnimationInterface <- JR.send(proceduralAnimationInterfaceFactoryInterface, "jm_getInstanceAnimation_1", this$indexedButShouldBeRotationAnimationInterface)
        animation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
        this$rangeAnimation <- animation
        this$initRangeAnimation <- animation
        this$sensorRangeAnimation <- animation
        this$initSensorRangeAnimation <- animation
        this$animationInterface <- this$initAnimationInterface
        this$geographicMapCellPositionAreaBase <- GeographicMapCellPositionArea.jnew_1(this)
    invisible(this)
}
RTSLayer.jnew_16 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11, jp12, jp13, jp14, jp15, jp16) { this <- JR.newObject(RTSLayer.jclass); RTSLayer.jinit_16(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11, jp12, jp13, jp14, jp15, jp16); this }

RTSLayer.jm_createSimulatedInstance_1 <- function(remoteInfo) {
        nullAnimationInterfaceFactoryInterface <- NullAnimationFactory.jm_getFactoryInstance_0()
        nullIndexedAnimationInterfaceFactoryInterface <- NullIndexedAnimationFactory.jm_getFactoryInstance_0()
        return(RTSLayer.jnew_16(RemoteInfo.jstatic_REMOTE_INFO(), JR.get(GroupFactory.jm_getInstance_0(), "NULL_GROUP_ARRAY"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Health.jstatic_NULL_HEALTH(), NullRTSFormInputFactory.jm_getInstance_0(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.jm_getFactoryInstance_0(), RectangleFactory.jstatic_SINGLETON(), 0, 0, TileLayerPositionIntoViewPosition.jnew_0()))
}

RTSLayer.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.sendSuper(RTSLayer.jclass, this, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
        geographicMapCompositeInterface <- this$allBinaryGameLayerManagerP
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        tiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        viewPosition2 <- JR.send(this, "jm_getViewPosition_0")
        JR.send(viewPosition2, "jm_setTiledLayer_1", tiledLayer)
        JR.send(this, "jm_updateWaypointBehavior_1", geographicMapInterface)
}
JR.defineMethod(RTSLayer.jclass, "jm_setAllBinaryGameLayerManager_1", RTSLayer.jvm_setAllBinaryGameLayerManager_1)

RTSLayer.jvm_updateWaypointBehavior_1 <- function(this, geographicMapInterface) {
        JR.send(this$geographicMapCellPositionAreaBase, "jm_update_1", geographicMapInterface)
}
JR.defineMethod(RTSLayer.jclass, "jm_updateWaypointBehavior_1", RTSLayer.jvm_updateWaypointBehavior_1)

RTSLayer.jvm_construct_1 <- function(this, rtsPlayerLayerInterface) {
        JR.send(ViewPositionEventHandler.jm_getInstance_0(), "jm_addListener_1", this)
        this$animationInterface <- this$buildAnimationInterface
        this$hackVerticleBuild <- 0
}
JR.defineMethod(RTSLayer.jclass, "jm_construct_1", RTSLayer.jvm_construct_1)

RTSLayer.jvm_select_0 <- function(this) {
        this$rangeAnimation <- this$initRangeAnimation
        this$sensorRangeAnimation <- this$initSensorRangeAnimation
        JR.send(this, "jm_setSelected_1", TRUE)
}
JR.defineMethod(RTSLayer.jclass, "jm_select_0", RTSLayer.jvm_select_0)

RTSLayer.jvm_deselect_0 <- function(this) {
        animation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
        this$rangeAnimation <- animation
        this$sensorRangeAnimation <- animation
        JR.send(this, "jm_setSelected_1", FALSE)
}
JR.defineMethod(RTSLayer.jclass, "jm_deselect_0", RTSLayer.jvm_deselect_0)

RTSLayer.jvm_setSelected_1 <- function(this, selected) {
        this$selected <- selected
}
JR.defineMethod(RTSLayer.jclass, "jm_setSelected_1", RTSLayer.jvm_setSelected_1)

RTSLayer.jvm_isSelected_0 <- function(this) {
        return(this$selected)
}
JR.defineMethod(RTSLayer.jclass, "jm_isSelected_0", RTSLayer.jvm_isSelected_0)

RTSLayer.jvm_getPercentComplete_0 <- function(this) {
        return(this$percentCompleteP)
}
JR.defineMethod(RTSLayer.jclass, "jm_getPercentComplete_0", RTSLayer.jvm_getPercentComplete_0)

RTSLayer.jvm_getScrollSelectionForm_0 <- function(this) {
        return(ScrollSelectionForm.jm_getNullScrollSelectionForm_0())
}
JR.defineMethod(RTSLayer.jclass, "jm_getScrollSelectionForm_0", RTSLayer.jvm_getScrollSelectionForm_0)

RTSLayer.jvm_initInputProcessors_0 <- function(this) {
        GameInputProcessorUtil.jm_init_1(this$inputProcessorArray)
}
JR.defineMethod(RTSLayer.jclass, "jm_initInputProcessors_0", RTSLayer.jvm_initInputProcessors_0)

RTSLayer.jvm_processBuiltTick_1 <- function(this, allBinaryLayerManager) {
        this$animationInterface <- this$indexedButShouldBeRotationAnimationInterface
}
JR.defineMethod(RTSLayer.jclass, "jm_processBuiltTick_1", RTSLayer.jvm_processBuiltTick_1)

RTSLayer.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_isCompleted_0")) {
                JR.send(this, "jm_processBuiltTick_1", allBinaryLayerManager)
            } else {
                JR.send(this, "jm_build_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "processTick", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RTSLayer.jclass, "jm_processTick_1", RTSLayer.jvm_processTick_1)

RTSLayer.jvm_processInput_1 <- function(this, layerManager) {
}
JR.defineMethod(RTSLayer.jclass, "jm_processInput_1", RTSLayer.jvm_processInput_1)

RTSLayer.jvm_reload_0 <- function(this) {
}
JR.defineMethod(RTSLayer.jclass, "jm_reload_0", RTSLayer.jvm_reload_0)

RTSLayer.jvm_onMovement_1 <- function(this, trackingEvent) {
}
JR.defineMethod(RTSLayer.jclass, "jm_onMovement_1", RTSLayer.jvm_onMovement_1)

RTSLayer.jvm_onMovementFound_1 <- function(this, trackingEvent) {
}
JR.defineMethod(RTSLayer.jclass, "jm_onMovementFound_1", RTSLayer.jvm_onMovementFound_1)

RTSLayer.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(RTSLayer.jclass, this, "jm_paintFirst_1", graphics)
        viewPosition <- JR.send(this, "jm_getViewPosition_0")
        viewX <- JR.send(viewPosition, "jm_getX_0")
        viewY <- JR.send(viewPosition, "jm_getY_0")
        JR.send(JR.send(this, "jm_getAnimationInterface_0"), "jm_paintXY_3", graphics, viewX, viewY)
}
JR.defineMethod(RTSLayer.jclass, "jm_paint_1", RTSLayer.jvm_paint_1)

RTSLayer.jvm_damage_2 <- function(this, damage, damageType) {
}
JR.defineMethod(RTSLayer.jclass, "jm_damage_2", RTSLayer.jvm_damage_2)

RTSLayer.jvm_getSourceId_0 <- function(this) {
        return(RTSLayer.jstatic_id())
}
JR.defineMethod(RTSLayer.jclass, "jm_getSourceId_0", RTSLayer.jvm_getSourceId_0)

RTSLayer.jvm_downgrade_0 <- function(this) {
        JR.send(this$rtsLayerUtil, "jm_downgrade_1", this)
}
JR.defineMethod(RTSLayer.jclass, "jm_downgrade_0", RTSLayer.jvm_downgrade_0)

RTSLayer.jvm_upgrade_0 <- function(this) {
        JR.send(this$rtsLayerUtil, "jm_upgrade_1", this)
}
JR.defineMethod(RTSLayer.jclass, "jm_upgrade_0", RTSLayer.jvm_upgrade_0)

RTSLayer.jvm_isCompleted_0 <- function(this) {
        if (this$hackVerticleBuild < this$BUILD_VALUE) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(RTSLayer.jclass, "jm_isCompleted_0", RTSLayer.jvm_isCompleted_0)

RTSLayer.jvm_build_0 <- function(this) {
        if (JR.send(this$buildFrameTimeHelper, "jm_isTimeTNT_0")) {
            this$animationInterface <- this$buildAnimationInterface
            JR.send(this$verticleBuildAnimationInterface, "jm_nextFrame_0")
            this$hackVerticleBuild <- JR.i32(this$hackVerticleBuild + 1)
        }
        this$percentCompleteP <- JR.idiv(JR.imul(100, this$hackVerticleBuild), this$BUILD_VALUE)
        JR.send(JR.send(this, "jm_getHudPaintable_0"), "jm_updateInfo_0")
}
JR.defineMethod(RTSLayer.jclass, "jm_build_0", RTSLayer.jvm_build_0)

RTSLayer.jvm_isSelfUpgradeable_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(RTSLayer.jclass, "jm_isSelfUpgradeable_0", RTSLayer.jvm_isSelfUpgradeable_0)

RTSLayer.jvm_getCost_0 <- function(this) {
        return(JR.send(this$rtsLayerUtil, "jm_getCost_1", this))
}
JR.defineMethod(RTSLayer.jclass, "jm_getCost_0", RTSLayer.jvm_getCost_0)

RTSLayer.jvm_getDowngradeCost_0 <- function(this) {
        return(JR.send(this$rtsLayerUtil, "jm_getDowngradeCost_1", this))
}
JR.defineMethod(RTSLayer.jclass, "jm_getDowngradeCost_0", RTSLayer.jvm_getDowngradeCost_0)

RTSLayer.jvm_getUpgradeCost_0 <- function(this) {
        return(JR.send(this$rtsLayerUtil, "jm_getUpgradeCost_1", this))
}
JR.defineMethod(RTSLayer.jclass, "jm_getUpgradeCost_0", RTSLayer.jvm_getUpgradeCost_0)

RTSLayer.jvm_isUpgradeable_0 <- function(this) {
        if (JR.send(this, "jm_getLevel_0") < JR.send(this, "jm_getMaxLevel_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(RTSLayer.jclass, "jm_isUpgradeable_0", RTSLayer.jvm_isUpgradeable_0)

RTSLayer.jvm_isDowngradeable_0 <- function(this) {
        if (JR.send(this, "jm_getLevel_0") > 1) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(RTSLayer.jclass, "jm_isDowngradeable_0", RTSLayer.jvm_isDowngradeable_0)

RTSLayer.jvm_getLevel_0 <- function(this) {
        return(this$level)
}
JR.defineMethod(RTSLayer.jclass, "jm_getLevel_0", RTSLayer.jvm_getLevel_0)

RTSLayer.jvm_setLevel_1 <- function(this, level) {
        this$level <- level
}
JR.defineMethod(RTSLayer.jclass, "jm_setLevel_1", RTSLayer.jvm_setLevel_1)

RTSLayer.jvm_getVerticleBuildAnimationInterface_0 <- function(this) {
        return(this$verticleBuildAnimationInterface)
}
JR.defineMethod(RTSLayer.jclass, "jm_getVerticleBuildAnimationInterface_0", RTSLayer.jvm_getVerticleBuildAnimationInterface_0)

RTSLayer.jvm_getAnimationInterface_0 <- function(this) {
        return(this$animationInterface)
}
JR.defineMethod(RTSLayer.jclass, "jm_getAnimationInterface_0", RTSLayer.jvm_getAnimationInterface_0)

RTSLayer.jvm_setAnimationInterface_1 <- function(this, animationInterface) {
        this$animationInterface <- animationInterface
}
JR.defineMethod(RTSLayer.jclass, "jm_setAnimationInterface_1", RTSLayer.jvm_setAnimationInterface_1)

RTSLayer.jvm_setTarget_1 <- function(this, targetGameLayer) {
        anotherTargetDistance <- JR.send(this$layerDistanceUtil, "jm_getDistance_2", this, targetGameLayer)
        waypointBehaviorBase <- JR.send(this, "jm_getWaypointBehavior_0")
        JR.send(waypointBehaviorBase, "jm_setTargetWithDistance_2", targetGameLayer, anotherTargetDistance)
}
JR.defineMethod(RTSLayer.jclass, "jm_setTarget_1", RTSLayer.jvm_setTarget_1)

RTSLayer.jvm_createHudPaintable_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(RTSLayer.jclass, "jm_createHudPaintable_0", RTSLayer.jvm_createHudPaintable_0)

RTSLayer.jvm_getHudPaintable_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(RTSLayer.jclass, "jm_getHudPaintable_0", RTSLayer.jvm_getHudPaintable_0)

RTSLayer.jvm_getMaxLevel_0 <- function(this) {
        return(this$maxLevel)
}
JR.defineMethod(RTSLayer.jclass, "jm_getMaxLevel_0", RTSLayer.jvm_getMaxLevel_0)

RTSLayer.jvm_setMaxLevel_1 <- function(this, maxLevel) {
        this$maxLevel <- maxLevel
}
JR.defineMethod(RTSLayer.jclass, "jm_setMaxLevel_1", RTSLayer.jvm_setMaxLevel_1)

RTSLayer.jvm_getHealthInterface_0 <- function(this) {
        return(this$healthInterface)
}
JR.defineMethod(RTSLayer.jclass, "jm_getHealthInterface_0", RTSLayer.jvm_getHealthInterface_0)

RTSLayer.jvm_setHealthInterface_1 <- function(this, healthInterface) {
        this$healthInterface <- healthInterface
}
JR.defineMethod(RTSLayer.jclass, "jm_setHealthInterface_1", RTSLayer.jvm_setHealthInterface_1)

RTSLayer.jvm_getRTSFormInput_0 <- function(this) {
        return(this$rtsFormInput)
}
JR.defineMethod(RTSLayer.jclass, "jm_getRTSFormInput_0", RTSLayer.jvm_getRTSFormInput_0)

RTSLayer.jvm_isDestroyed_0 <- function(this) {
        return(this$destroyed)
}
JR.defineMethod(RTSLayer.jclass, "jm_isDestroyed_0", RTSLayer.jvm_isDestroyed_0)

RTSLayer.jvm_setDestroyed_1 <- function(this, destroyed) {
        this$destroyed <- destroyed
        if (JR.send(this, "jm_isDestroyed_0")) {
            JR.send(DestroyedLayerProcessor.jm_getInstance_0(), "jm_add_1", this)
            JR.send(ViewPositionEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
        }
}
JR.defineMethod(RTSLayer.jclass, "jm_setDestroyed_1", RTSLayer.jvm_setDestroyed_1)

RTSLayer.jvm_getEndGeographicMapCellPositionList_0 <- function(this) {
        return(JR.send(this$geographicMapCellPositionAreaBase, "jm_getOccupyingGeographicMapCellPositionList_0"))
}
JR.defineMethod(RTSLayer.jclass, "jm_getEndGeographicMapCellPositionList_0", RTSLayer.jvm_getEndGeographicMapCellPositionList_0)

RTSLayer.jvm_getGeographicMapCellPositionArea_0 <- function(this) {
        return(this$geographicMapCellPositionAreaBase)
}
JR.defineMethod(RTSLayer.jclass, "jm_getGeographicMapCellPositionArea_0", RTSLayer.jvm_getGeographicMapCellPositionArea_0)

RTSLayer.jvm_shouldHandleStartSameAsEnd_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(RTSLayer.jclass, "jm_shouldHandleStartSameAsEnd_0", RTSLayer.jvm_shouldHandleStartSameAsEnd_0)

RTSLayer.jvm_handleCost_1 <- function(this, ownerLayer) {
}
JR.defineMethod(RTSLayer.jclass, "jm_handleCost_1", RTSLayer.jvm_handleCost_1)

RTSLayer.jvm_getWaypointBehavior_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(RTSLayer.jclass, "jm_getWaypointBehavior_0", RTSLayer.jvm_getWaypointBehavior_0)

RTSLayer.jvm_getParentLayer_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(RTSLayer.jclass, "jm_getParentLayer_0", RTSLayer.jvm_getParentLayer_0)

RTSLayer.jvm_getRTSLayer2LogHelper_0 <- function(this) {
        return(this$rtsLayer2LogHelper)
}
JR.defineMethod(RTSLayer.jclass, "jm_getRTSLayer2LogHelper_0", RTSLayer.jvm_getRTSLayer2LogHelper_0)

RTSLayer.jvm_getWaypointLogHelper_0 <- function(this) {
        return(this$waypointLogHelperP)
}
JR.defineMethod(RTSLayer.jclass, "jm_getWaypointLogHelper_0", RTSLayer.jvm_getWaypointLogHelper_0)

RTSLayer.jvm_getWaypoint2LogHelper_0 <- function(this) {
        return(this$waypoint2LogHelperP)
}
JR.defineMethod(RTSLayer.jclass, "jm_getWaypoint2LogHelper_0", RTSLayer.jvm_getWaypoint2LogHelper_0)

RTSLayer.jvm_getWaypointRunnableLogHelper_0 <- function(this) {
        return(this$waypointRunnableLogHelperP)
}
JR.defineMethod(RTSLayer.jclass, "jm_getWaypointRunnableLogHelper_0", RTSLayer.jvm_getWaypointRunnableLogHelper_0)

RTSLayer.jvm_shouldAddWaypointFromBuilding_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(RTSLayer.jclass, "jm_shouldAddWaypointFromBuilding_0", RTSLayer.jvm_shouldAddWaypointFromBuilding_0)

RTSLayer.jvm_getCaptionAnimationHelper_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(RTSLayer.jclass, "jm_getCaptionAnimationHelper_0", RTSLayer.jvm_getCaptionAnimationHelper_0)

RTSLayer.jvm_isShowMoreCaptionStates_0 <- function(this) {
        return(this$showMoreCaptionStates)
}
JR.defineMethod(RTSLayer.jclass, "jm_isShowMoreCaptionStates_0", RTSLayer.jvm_isShowMoreCaptionStates_0)

RTSLayer.jvm_init_2 <- function(this, geographicMapCellHistory, geographicMapCellPositionBasicArrayList) {
}
JR.defineMethod(RTSLayer.jclass, "jm_init_2", RTSLayer.jvm_init_2)

RTSLayer.jvm_getCurrentGeographicMapCellPosition_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(RTSLayer.jclass, "jm_getCurrentGeographicMapCellPosition_0", RTSLayer.jvm_getCurrentGeographicMapCellPosition_0)

RTSLayer.jvm_getTopLeftGeographicMapCellPosition_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(RTSLayer.jclass, "jm_getTopLeftGeographicMapCellPosition_0", RTSLayer.jvm_getTopLeftGeographicMapCellPosition_0)

RTSLayer.jvm_getMoveOutOfBuildAreaPath_1 <- function(this, geographicMapCellPosition) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(RTSLayer.jclass, "jm_getMoveOutOfBuildAreaPath_1", RTSLayer.jvm_getMoveOutOfBuildAreaPath_1)

RTSLayer.jvm_setClosestGeographicMapCellHistory_1 <- function(this, pathsList) {
}
JR.defineMethod(RTSLayer.jclass, "jm_setClosestGeographicMapCellHistory_1", RTSLayer.jvm_setClosestGeographicMapCellHistory_1)

RTSLayer.jvm_teleportTo_1 <- function(this, geographicMapCellPosition) {
}
JR.defineMethod(RTSLayer.jclass, "jm_teleportTo_1", RTSLayer.jvm_teleportTo_1)

RTSLayer.jvm_setLoad_1 <- function(this, resource) {
}
JR.defineMethod(RTSLayer.jclass, "jm_setLoad_1", RTSLayer.jvm_setLoad_1)

RTSLayer.jvm_getSurroundingGeographicMapCellPositionList_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(RTSLayer.jclass, "jm_getSurroundingGeographicMapCellPositionList_0", RTSLayer.jvm_getSurroundingGeographicMapCellPositionList_0)

RTSLayer.jvm_trackTo_1 <- function(this, reason) {
}
JR.defineMethod(RTSLayer.jclass, "jm_trackTo_1", RTSLayer.jvm_trackTo_1)

RTSLayer.jvm_trackToDXY_2 <- function(this, dx, dy) {
}
JR.defineMethod(RTSLayer.jclass, "jm_trackToDXY_2", RTSLayer.jvm_trackToDXY_2)

RTSLayer.jvm_isWaypointListEmptyOrOnlyTargets_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(RTSLayer.jclass, "jm_isWaypointListEmptyOrOnlyTargets_0", RTSLayer.jvm_isWaypointListEmptyOrOnlyTargets_0)

RTSLayer.jvm_getTrackingEvent_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(RTSLayer.jclass, "jm_getTrackingEvent_0", RTSLayer.jvm_getTrackingEvent_0)

RTSLayer.jvm_buildingChase_2 <- function(this, allbinaryLayer, cellPosition) {
        return(FALSE)
}
JR.defineMethod(RTSLayer.jclass, "jm_buildingChase_2", RTSLayer.jvm_buildingChase_2)

RTSLayer.jvm_allStop_0 <- function(this) {
}
JR.defineMethod(RTSLayer.jclass, "jm_allStop_0", RTSLayer.jvm_allStop_0)

RTSLayer.jm_getMinStaticType_0 <- function() {
        return(1)
}

RTSLayer.jm_getMaxStaticType_0 <- function() {
        return(4)
}

RTSLayer.jm_isRTSLayer_1 <- function(layerInterface) {
        if (JR.send(layerInterface, "jm_getType_0") >= RTSLayer.jm_getMinStaticType_0() && JR.send(layerInterface, "jm_getType_0") <= RTSLayer.jm_getMaxStaticType_0()) {
            return(TRUE)
        }
        return(FALSE)
}

RTSLayer.jvm_implmentsTickableInterface_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(RTSLayer.jclass, "jm_implmentsTickableInterface_0", RTSLayer.jvm_implmentsTickableInterface_0)

RTSLayer.jvm_implmentsGameInputInterface_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(RTSLayer.jclass, "jm_implmentsGameInputInterface_0", RTSLayer.jvm_implmentsGameInputInterface_0)

RTSLayer.jvm_getRootName_0 <- function(this) {
        return(this$rootName)
}
JR.defineMethod(RTSLayer.jclass, "jm_getRootName_0", RTSLayer.jvm_getRootName_0)

RTSLayer.jvm_getRotationAnimationInterface_0 <- function(this) {
        return(this$indexedButShouldBeRotationAnimationInterface)
}
JR.defineMethod(RTSLayer.jclass, "jm_getRotationAnimationInterface_0", RTSLayer.jvm_getRotationAnimationInterface_0)

RTSLayer.jvm_setFrame_1 <- function(this, index) {
        JR.send(JR.send(this, "jm_getRotationAnimationInterface_0"), "jm_setFrame_1", index)
}
JR.defineMethod(RTSLayer.jclass, "jm_setFrame_1", RTSLayer.jvm_setFrame_1)

RTSLayer.jvm_setRotationAnimationInterface_1 <- function(this, rotationAnimationInterface) {
        this$indexedButShouldBeRotationAnimationInterface <- rotationAnimationInterface
}
JR.defineMethod(RTSLayer.jclass, "jm_setRotationAnimationInterface_1", RTSLayer.jvm_setRotationAnimationInterface_1)



