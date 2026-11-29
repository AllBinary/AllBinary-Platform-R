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
# package org.allbinary.game.layer.building

BuildingLayer.jclass <- JR.newClass("BuildingLayer", function() AdvancedRTSGameLayer.jclass, function() list(RotationAnimationInterfaceCompositeInterface.jclass, TrackingEventListenerInterface.jclass),
    list(buildingLevelCost = 0, productivity = 0, efficiency = 0, efficiencyPerLevel = 0, trackingEvent = NULL, damageFloaters = NULL, damageFloatersPaintableInterface = NULL, healthBar = NULL, pathsHashtable = NULL, local = FALSE, timeDelayHelper = NULL), FALSE)
BuildingLayer.jclinitDone <- FALSE
BuildingLayer.jclinit <- function() {
    if (!BuildingLayer.jclinitDone) {
        BuildingLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BuildingLayer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(3000)
    invisible(NULL)
}

BuildingLayer.jinit_17 <- function(this, remoteInfo, buildingPropertiesFactory, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) {
        AdvancedRTSGameLayer.jinit_18(this, remoteInfo, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER(), advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, TileLayerPositionIntoViewPosition.jnew_0())
        BuildingLayer.jfields(this)
        JR.send(this, "jm_setCollidableInferface_1", CollidableRTSBehavior.jnew_1(TRUE))
        JR.send(JR.send(this, "jm_getWaypointBehavior_0"), "jm_setWaypoint_1", Waypoint.jnew_2(this, SelectSound.jm_getInstance_0()))
        this$damageFloaters <- JR.send(buildingPropertiesFactory, "jm_getDamageFloaters_1", this)
        this$damageFloatersPaintableInterface <- JR.get(buildingPropertiesFactory, "damageFloatersPaintableInterface")
        this$healthBar <- JR.send(buildingPropertiesFactory, "jm_getHealthBar_1", this)
        this$pathsHashtable <- JR.send(buildingPropertiesFactory, "jm_getHashtable_0")
        JR.send(this, "jm_setMaxLevel_1", 30)
        JR.send(this, "jm_setProductivity_1", 1)
        JR.send(this, "jm_setEfficiency_1", JR.send(this, "jm_calculateEfficiency_0"))
        this$efficiencyPerLevel <- JR.send(buildingPropertiesFactory, "jm_getEfficiencyPerLevel_1", this)
        this$efficiency <- this$efficiencyPerLevel
        JR.send(this, "jm_generateMoveOutOfBuildAreaPaths_0")
        this$trackingEvent <- JR.send(buildingPropertiesFactory, "jm_getTrackingEvent_1", this)
    invisible(this)
}
BuildingLayer.jnew_17 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11, jp12, jp13, jp14, jp15, jp16, jp17) { this <- JR.newObject(BuildingLayer.jclass); BuildingLayer.jinit_17(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11, jp12, jp13, jp14, jp15, jp16, jp17); this }

BuildingLayer.jm_createSimulated_0 <- function() {
        nullAnimationInterfaceFactoryInterface <- NullAnimationFactory.jm_getFactoryInstance_0()
        nullIndexedAnimationInterfaceFactoryInterface <- NullIndexedAnimationFactory.jm_getFactoryInstance_0()
        return(BuildingLayer.jnew_17(RemoteInfo.jstatic_REMOTE_INFO(), SimulatedBuildingPropertiesFactory.jm_getInstance_0(), AdvancedRTSProperties.jm_createPropertiesSimulated_0(), JR.get(GroupFactory.jm_getInstance_0(), "NULL_GROUP_ARRAY"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Health.jstatic_NULL_HEALTH(), NullRTSFormInputFactory.jm_getInstance_0(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.jm_getFactoryInstance_0(), RectangleFactory.jstatic_SINGLETON(), 0, 0))
}

BuildingLayer.jvm_initVisibility_1 <- function(this, rtsPlayerLayerInterface) {
        advancedRTSPlayerLayerInterface <- rtsPlayerLayerInterface
        if (JR.send(advancedRTSPlayerLayerInterface, "jm_isLocalPlayer_0")) {
            this$local <- TRUE
            JR.send(this, "jm_addVisibility_0")
        } else {
            this$local <- FALSE
        }
        JR.sendSuper(BuildingLayer.jclass, this, "jm_initVisibility_1", rtsPlayerLayerInterface)
}
JR.defineMethod(BuildingLayer.jclass, "jm_initVisibility_1", BuildingLayer.jvm_initVisibility_1)

BuildingLayer.jvm_construct_1 <- function(this, rtsPlayerLayerInterface) {
        JR.sendSuper(BuildingLayer.jclass, this, "jm_construct_1", rtsPlayerLayerInterface)
        JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
}
JR.defineMethod(BuildingLayer.jclass, "jm_construct_1", BuildingLayer.jvm_construct_1)

BuildingLayer.jvm_onMovement_1 <- function(this, trackingEvent) {
        jcaught1 <- tryCatch({
            layerInterface <- JR.send(trackingEvent, "jm_getLayerInterface_0")
            if (!JR.same(JR.aget(JR.send(layerInterface, "jm_getGroupInterface_0"), 0), JR.aget(JR.send(this, "jm_getGroupInterface_0"), 0))) {
                JR.send(layerInterface, "jm_onMovementFound_1", this$trackingEvent)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "onMovement", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BuildingLayer.jclass, "jm_onMovement_1", BuildingLayer.jvm_onMovement_1)

BuildingLayer.jvm_processBuiltTick_1 <- function(this, allBinaryLayerManager) {
        if (JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_isDamaged_0")) {
            JR.send(this, "jm_setAnimationInterface_1", this$destroyAnimationInterface)
        }
        if (!JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_isAlive_0")) {
            if (JR.send(this, "jm_isReadyForExplosion_0")) {
                currentFrame <- JR.send(this$destroyAnimationInterface, "jm_getFrame_0")
                size <- JR.i32(JR.send(this$destroyAnimationInterface, "jm_getSize_0") - 1)
                if (currentFrame == size && !JR.send(this$timeDelayHelper, "jm_isTimeTNT_0")) {
                    if (!JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_isAlive_0")) {
                        JR.send(this, "jm_setDestroyed_1", TRUE)
                    }
                } else {
                    JR.send(this$destroyAnimationInterface, "jm_nextFrame_0")
                }
            } else {
                JR.send(this, "jm_setAnimationInterface_1", this$destroyAnimationInterface)
                JR.send(SecondaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", ExplosionBasicSound.jm_getInstance_0())
                JR.send(this$shakeListener, "jm_onSmallShakeEvent_0")
                JR.send(this$vibration, "jm_vibrate_3", this$duration, 0, 0)
                JR.send(this$timeDelayHelper, "jm_setStartTimeTNT_0")
                JR.send(this, "jm_setReadyForExplosion_1", TRUE)
            }
        } else {
            JR.sendSuper(BuildingLayer.jclass, this, "jm_processBuiltTick_1", allBinaryLayerManager)
        }
        JR.send(this$indexedButShouldBeRotationAnimationInterface, "jm_nextFrame_0")
}
JR.defineMethod(BuildingLayer.jclass, "jm_processBuiltTick_1", BuildingLayer.jvm_processBuiltTick_1)

BuildingLayer.jvm_calculateEfficiency_0 <- function(this) {
        return(this$efficiencyPerLevel)
}
JR.defineMethod(BuildingLayer.jclass, "jm_calculateEfficiency_0", BuildingLayer.jvm_calculateEfficiency_0)

BuildingLayer.jvm_getCost_0 <- function(this) {
        total <- JR.send(RTSLayerUtil.jm_getInstance_0(), "jm_getCostExponential_1", (JR.imul(JR.send(this, "jm_getLevel_0"), JR.send(this, "jm_getBuildingLevelCost_0"))))
        return(JR.i32(total))
}
JR.defineMethod(BuildingLayer.jclass, "jm_getCost_0", BuildingLayer.jvm_getCost_0)

BuildingLayer.jvm_getDowngradeCost_0 <- function(this) {
        downgradeCost <- JR.send(RTSLayerUtil.jm_getInstance_0(), "jm_getCostExponential_1", (JR.imul((JR.i32(JR.send(this, "jm_getLevel_0") - 1)), JR.send(this, "jm_getBuildingLevelCost_0"))))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Cost: ", JR.str(downgradeCost)), this, "getDowngradeCost")
        return(JR.idiv(JR.imul(JR.i32(downgradeCost), 9), 10))
}
JR.defineMethod(BuildingLayer.jclass, "jm_getDowngradeCost_0", BuildingLayer.jvm_getDowngradeCost_0)

BuildingLayer.jvm_getUpgradeCost_0 <- function(this) {
        upgradeCost <- JR.send(RTSLayerUtil.jm_getInstance_0(), "jm_getCostExponential_1", (JR.imul((JR.i32(JR.send(this, "jm_getLevel_0") + 1)), JR.send(this, "jm_getBuildingLevelCost_0"))))
        return(JR.i32(upgradeCost))
}
JR.defineMethod(BuildingLayer.jclass, "jm_getUpgradeCost_0", BuildingLayer.jvm_getUpgradeCost_0)

BuildingLayer.jvm_downgrade_0 <- function(this) {
        JR.sendSuper(BuildingLayer.jclass, this, "jm_downgrade_0")
        JR.send(this, "jm_setProductivity_1", JR.i32(JR.send(this, "jm_getProductivity_0") - 1))
        JR.send(this, "jm_setEfficiency_1", JR.i32(JR.send(this, "jm_getEfficiency_0") - JR.send(this, "jm_calculateEfficiency_0")))
        JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_setMaxHealth_1", JR.i32(JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_getMaxHealth_0") - (JR.imul((JR.i32(JR.send(this, "jm_getLevel_0") + 1)), 100))))
}
JR.defineMethod(BuildingLayer.jclass, "jm_downgrade_0", BuildingLayer.jvm_downgrade_0)

BuildingLayer.jvm_upgrade_0 <- function(this) {
        JR.sendSuper(BuildingLayer.jclass, this, "jm_upgrade_0")
        JR.send(this, "jm_setProductivity_1", JR.i32(JR.send(this, "jm_getProductivity_0") + 1))
        JR.send(this, "jm_setEfficiency_1", JR.i32(JR.send(this, "jm_getEfficiency_0") + JR.send(this, "jm_calculateEfficiency_0")))
        JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_setMaxHealth_1", JR.i32(JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_getMaxHealth_0") + (JR.imul(JR.send(this, "jm_getLevel_0"), 100))))
}
JR.defineMethod(BuildingLayer.jclass, "jm_upgrade_0", BuildingLayer.jvm_upgrade_0)

BuildingLayer.jvm_getBuildingLevelCost_0 <- function(this) {
        return(this$buildingLevelCost)
}
JR.defineMethod(BuildingLayer.jclass, "jm_getBuildingLevelCost_0", BuildingLayer.jvm_getBuildingLevelCost_0)

BuildingLayer.jvm_setBuildingLevelCost_1 <- function(this, buildingLevelCost) {
        this$buildingLevelCost <- buildingLevelCost
}
JR.defineMethod(BuildingLayer.jclass, "jm_setBuildingLevelCost_1", BuildingLayer.jvm_setBuildingLevelCost_1)

BuildingLayer.jvm_getProductivity_0 <- function(this) {
        return(this$productivity)
}
JR.defineMethod(BuildingLayer.jclass, "jm_getProductivity_0", BuildingLayer.jvm_getProductivity_0)

BuildingLayer.jvm_setProductivity_1 <- function(this, productivity) {
        this$productivity <- productivity
}
JR.defineMethod(BuildingLayer.jclass, "jm_setProductivity_1", BuildingLayer.jvm_setProductivity_1)

BuildingLayer.jvm_getEfficiency_0 <- function(this) {
        return(this$efficiency)
}
JR.defineMethod(BuildingLayer.jclass, "jm_getEfficiency_0", BuildingLayer.jvm_getEfficiency_0)

BuildingLayer.jvm_setEfficiency_1 <- function(this, efficiency) {
        this$efficiency <- efficiency
}
JR.defineMethod(BuildingLayer.jclass, "jm_setEfficiency_1", BuildingLayer.jvm_setEfficiency_1)

BuildingLayer.jvm_generateMoveOutOfBuildAreaPaths_0 <- function(this) {
        occupyList <- JR.send(this$geographicMapCellPositionAreaBase, "jm_getOccupyingGeographicMapCellPositionList_0")
        surroundList <- JR.send(this$geographicMapCellPositionAreaBase, "jm_getSurroundingGeographicMapCellPositionList_0")
        NO_DIRECTION <- JR.get(DirectionFactory.jm_getInstance_0(), "NO_DIRECTION")
        geographicMapDirectionUtil <- GeographicMapDirectionUtil.jm_getInstance_0()
        pathsList <- NULL
        occupyGeographicMapCellPosition <- NULL
        surroundGeographicMapCellPosition <- NULL
        list <- NULL
        {
            index2 <- JR.i32(JR.send(occupyList, "jm_size_0") - 1)
            while (index2 >= 0) {
            pathsList <- BasicArrayListD.jnew_0()
            occupyGeographicMapCellPosition <- JR.send(occupyList, "jm_get_1", index2)
            {
                index <- JR.i32(JR.send(surroundList, "jm_size_0") - 1)
                while (index >= 0) {
                surroundGeographicMapCellPosition <- JR.send(surroundList, "jm_get_1", index)
                if (!JR.same(JR.send(geographicMapDirectionUtil, "jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2", surroundGeographicMapCellPosition, occupyGeographicMapCellPosition), NO_DIRECTION)) {
                    list <- BasicArrayListS.jnew_1(1)
                    JR.send(list, "jm_add_1", surroundGeographicMapCellPosition)
                    JR.send(pathsList, "jm_add_1", list)
                }
                    index <- JR.i32(index - 1)
                }
            }
            JR.send(this$pathsHashtable, "jm_put_2", occupyGeographicMapCellPosition, pathsList)
                index2 <- JR.i32(index2 - 1)
            }
        }
}
JR.defineMethod(BuildingLayer.jclass, "jm_generateMoveOutOfBuildAreaPaths_0", BuildingLayer.jvm_generateMoveOutOfBuildAreaPaths_0)

BuildingLayer.jvm_getMoveOutOfBuildAreaPath_1 <- function(this, geographicMapCellPosition) {
        pathsList <- JR.send(this$pathsHashtable, "jm_get_1", geographicMapCellPosition)
        return(pathsList)
}
JR.defineMethod(BuildingLayer.jclass, "jm_getMoveOutOfBuildAreaPath_1", BuildingLayer.jvm_getMoveOutOfBuildAreaPath_1)

BuildingLayer.jvm_getEndGeographicMapCellPositionList_0 <- function(this) {
        return(JR.send(this$geographicMapCellPositionAreaBase, "jm_getSurroundingGeographicMapCellPositionList_0"))
}
JR.defineMethod(BuildingLayer.jclass, "jm_getEndGeographicMapCellPositionList_0", BuildingLayer.jvm_getEndGeographicMapCellPositionList_0)

BuildingLayer.jvm_shouldHandleStartSameAsEnd_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(BuildingLayer.jclass, "jm_shouldHandleStartSameAsEnd_0", BuildingLayer.jvm_shouldHandleStartSameAsEnd_0)

BuildingLayer.jvm_paint_1 <- function(this, graphics) {
        if (JR.send(this, "jm_isVisible_0")) {
            JR.sendSuper(BuildingLayer.jclass, this, "jm_paint_1", graphics)
            JR.send(this$damageFloatersPaintableInterface, "jm_paint_1", graphics)
            JR.send(this$healthBar, "jm_paint_1", graphics)
        }
}
JR.defineMethod(BuildingLayer.jclass, "jm_paint_1", BuildingLayer.jvm_paint_1)

BuildingLayer.jvm_damage_2 <- function(this, damage, damageType) {
        JR.sendSuper(BuildingLayer.jclass, this, "jm_damage_2", damage, damageType)
        JR.send(this$damageFloaters, "jm_add_1", damage)
        if (damage > 0) {
            JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_damage_1", damage)
        }
}
JR.defineMethod(BuildingLayer.jclass, "jm_damage_2", BuildingLayer.jvm_damage_2)

BuildingLayer.jvm_getDamage_1 <- function(this, damageType) {
        return(0)
}
JR.defineMethod(BuildingLayer.jclass, "jm_getDamage_1", BuildingLayer.jvm_getDamage_1)

BuildingLayer.jvm_addVisibility_0 <- function(this) {
        geographicMapCellPositionArea <- this$geographicMapCellPositionAreaBase
        occupyList <- JR.send(geographicMapCellPositionArea, "jm_getOccupyingGeographicMapCellPositionList_0")
        JR.send(VisibleCellPositionsSingleton.jm_getInstance_0(), "jm_addStationaryCellPositions_1", occupyList)
        surroundList <- JR.send(geographicMapCellPositionArea, "jm_getSurroundingGeographicMapCellPositionList_0")
        JR.send(VisibleCellPositionsSingleton.jm_getInstance_0(), "jm_addStationaryCellPositions_1", surroundList)
}
JR.defineMethod(BuildingLayer.jclass, "jm_addVisibility_0", BuildingLayer.jvm_addVisibility_0)

BuildingLayer.jvm_removeVisibility_0 <- function(this) {
        occupyList <- JR.send(this$geographicMapCellPositionAreaBase, "jm_getOccupyingGeographicMapCellPositionList_0")
        JR.send(VisibleCellPositionsSingleton.jm_getInstance_0(), "jm_removeStationaryCellPositions_1", occupyList)
        surroundList <- JR.send(this$geographicMapCellPositionAreaBase, "jm_getSurroundingGeographicMapCellPositionList_0")
        JR.send(VisibleCellPositionsSingleton.jm_getInstance_0(), "jm_removeStationaryCellPositions_1", surroundList)
}
JR.defineMethod(BuildingLayer.jclass, "jm_removeVisibility_0", BuildingLayer.jvm_removeVisibility_0)

BuildingLayer.jvm_setDestroyed_1 <- function(this, destroyed) {
        JR.sendSuper(BuildingLayer.jclass, this, "jm_setDestroyed_1", destroyed)
        if (JR.send(this, "jm_isDestroyed_0")) {
            JR.send(DropCellPositionHistory.jm_getInstance_0(), "jm_removeAll_1", this)
            JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
            if (this$local) {
                JR.send(this, "jm_removeVisibility_0")
            }
            if (!JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_isAlive_0")) {
                damage <- JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_getMaxHealth_0")
                if (damage > 10) {
                    JR.send(SecondaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", ExplosionBasicSound.jm_getInstance_0())
                    if (damage < 100) {
                        JR.send(this$shakeListener, "jm_onSmallShakeEvent_0")
                        JR.send(this$vibration, "jm_vibrate_3", this$duration, 0, 0)
                    } else if (damage < 1000) {
                        JR.send(this$shakeListener, "jm_onMediumShakeEvent_0")
                        JR.send(this$vibration, "jm_vibrate_3", JR.imul(this$duration, 2), 0, 0)
                    } else if (damage < 3000) {
                        JR.send(this$shakeListener, "jm_onLargeShakeEvent_0")
                        JR.send(this$vibration, "jm_vibrate_3", JR.imul(this$duration, 4), 0, 0)
                    }
                }
            }
        }
}
JR.defineMethod(BuildingLayer.jclass, "jm_setDestroyed_1", BuildingLayer.jvm_setDestroyed_1)

BuildingLayer.jvm_createHudPaintable_0 <- function(this) {
        buildingInfoHudPaintable <- BuildingInfoHudPaintable.jm_getInstance_0()
        JR.send(buildingInfoHudPaintable, "jm_setBasicColorP_1", JR.send(this$allBinaryGameLayerManagerP, "jm_getForegroundBasicColor_0"))
        JR.send(buildingInfoHudPaintable, "jm_setRtsLayer_1", this)
        return(buildingInfoHudPaintable)
}
JR.defineMethod(BuildingLayer.jclass, "jm_createHudPaintable_0", BuildingLayer.jvm_createHudPaintable_0)

BuildingLayer.jvm_getHudPaintable_0 <- function(this) {
        buildingInfoHudPaintable <- BuildingInfoHudPaintable.jm_getInstance_0()
        return(buildingInfoHudPaintable)
}
JR.defineMethod(BuildingLayer.jclass, "jm_getHudPaintable_0", BuildingLayer.jvm_getHudPaintable_0)

BuildingLayer.jvm_getType_0 <- function(this) {
        return(BuildingLayer.jm_getStaticType_0())
}
JR.defineMethod(BuildingLayer.jclass, "jm_getType_0", BuildingLayer.jvm_getType_0)

BuildingLayer.jm_getStaticType_0 <- function() {
        return(2)
}

BuildingLayer.jvm_getRotationAnimationInterface_0 <- function(this) {
        return(JR.sendSuper(BuildingLayer.jclass, this, "jm_getRotationAnimationInterface_0"))
}
JR.defineMethod(BuildingLayer.jclass, "jm_getRotationAnimationInterface_0", BuildingLayer.jvm_getRotationAnimationInterface_0)

BuildingLayer.jvm_setFrame_1 <- function(this, index) {
        JR.sendSuper(BuildingLayer.jclass, this, "jm_setFrame_1", index)
}
JR.defineMethod(BuildingLayer.jclass, "jm_setFrame_1", BuildingLayer.jvm_setFrame_1)



