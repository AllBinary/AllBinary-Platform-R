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

UnitLayer.jclass <- JR.newClass("UnitLayer", function() AdvancedRTSGameLayer.jclass, function() list(BuildingEventListenerInterface.jclass, TrackingEventListenerInterface.jclass),
    list(basicColorFactory = NULL, groupCommonFactory = NULL, layerPartialCellPositionsUtil = NULL, layerDistanceUtil = NULL, angleFactory = NULL, cellPositionFactory = NULL, maxResourceLoad = 0, vehicleProperties = NULL, accelerationBasicDecimal = NULL, decelerationBasicDecimal = NULL, trackingEvent = NULL, damageFloaters = NULL, damageFloatersPaintableInterface = NULL, healthBar = NULL, moveSoundInterface = NULL, initResourceAnimation = NULL, resourceAnimation = NULL, initPathAnimation = NULL, pathAnimation = NULL, captionAnimationHelper = NULL, decalAnimation = NULL, waypointLayerInterfaceFactoryInterface = NULL, resourceLoad = 0, weaponRange = 0, rtsLogHelper = NULL, rotationAnimationInterfaceP = NULL, movementAngle = NULL, steeringInsideGeographicMapCellPosition = NULL, sensorGeographicMapCellPositionList = NULL, CAPITAL_EVENT = NULL), FALSE)
UnitLayer.jcell_partialPositionList <- NULL
UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER <- 0
UnitLayer.jcell_MOVE <- NULL
UnitLayer.jclinitDone <- FALSE
UnitLayer.jclinit <- function() {
    if (!UnitLayer.jclinitDone) {
        UnitLayer.jclinitDone <<- TRUE
        UnitLayer.jcell_partialPositionList <<- BasicArrayListS.jnew_1(4)
        UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER <<- 6
        UnitLayer.jcell_MOVE <<- "Moving"
    }
    invisible(NULL)
}
UnitLayer.jstatic_partialPositionList <- function() { UnitLayer.jclinit(); UnitLayer.jcell_partialPositionList }
UnitLayer.jsetstatic_partialPositionList <- function(jvalue) { UnitLayer.jclinit(); UnitLayer.jcell_partialPositionList <<- jvalue; invisible(jvalue) }
UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER <- function() { UnitLayer.jclinit(); UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER }
UnitLayer.jsetstatic_SENSOR_RANGE_MULTIPLIER <- function(jvalue) { UnitLayer.jclinit(); UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER <<- jvalue; invisible(jvalue) }
UnitLayer.jstatic_MOVE <- function() { UnitLayer.jclinit(); UnitLayer.jcell_MOVE }
UnitLayer.jsetstatic_MOVE <- function(jvalue) { UnitLayer.jclinit(); UnitLayer.jcell_MOVE <<- jvalue; invisible(jvalue) }

UnitLayer.jfields <- function(this) {
    this$basicColorFactory <- BasicColorFactory.jm_getInstance_0()
    this$groupCommonFactory <- GroupCommonFactory.jm_getInstance_0()
    this$layerPartialCellPositionsUtil <- LayerPartialCellPositionsUtil.jm_getInstance_0()
    this$layerDistanceUtil <- LayerDistanceUtil.jm_getInstance_0()
    this$angleFactory <- AngleFactory.jm_getInstance_0()
    this$cellPositionFactory <- CellPositionFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$accelerationBasicDecimal <- BasicDecimal.jnew_1(1600)
    this$decelerationBasicDecimal <- BasicDecimal.jnew_1(JR.i32(-1000))
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$resourceAnimation <- JR.send(NullIndexedAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
    invisible(NULL)
    this$pathAnimation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
    this$captionAnimationHelper <- CaptionAnimationHelper.jnew_5(JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(LayerCaptionResources.jm_getInstance_0(), "RESOURCE")), "jm_getInstance_1", 0), JR.i32(-23), JR.i32(-25), 6, 0)
    invisible(NULL)
    invisible(NULL)
    this$resourceLoad <- 0
    invisible(NULL)
    this$rtsLogHelper <- RTSLayerLogHelper.jm_getInstance_0()
    invisible(NULL)
    this$movementAngle <- JR.get(this$angleFactory, "NOT_ANGLE")
    this$steeringInsideGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    this$sensorGeographicMapCellPositionList <- BasicArrayListD.jnew_0()
    this$CAPITAL_EVENT <- CapitalEvent.jnew_1(this)
    invisible(NULL)
}

UnitLayer.jinit_25 <- function(this, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, vehicleProperties, healthInterface, maxResourceLoad, moveSoundInterface, waypointLayerInterfaceFactoryInterface, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, direction, x, y, z, viewPosition) {
        AdvancedRTSGameLayer.jinit_18(this, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, WaypointRTSFormInput.jnew_2(groupInterface, TRUE), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
        UnitLayer.jfields(this)
        JR.send(this, "jm_setCollidableInferface_1", CollidableUnitBehavior.jnew_1(TRUE))
        this$waypointLayerInterfaceFactoryInterface <- waypointLayerInterfaceFactoryInterface
        this$maxResourceLoad <- JR.send(maxResourceLoad, "jm_shortValue_0")
        this$moveSoundInterface <- moveSoundInterface
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(GameFeatureFactory.jm_getInstance_0(), "DAMAGE_FLOATERS"))) {
            this$damageFloaters <- PtsDamageFloaters.jnew_1(this)
            this$damageFloatersPaintableInterface <- this$damageFloaters
        } else {
            this$damageFloatersPaintableInterface <- NullPaintable.jm_getInstance_0()
            this$damageFloaters <- DamageFloaters.jnew_0()
        }
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(GameFeatureFactory.jm_getInstance_0(), "HEALTH_BARS"))) {
            this$healthBar <- HealthBar.jnew_4(this, JR.send(this, "jm_getHealthInterface_0"), HealthBarTwodAnimation.jnew_2(this, JR.get(BasicHudFactory.jm_getInstance_0(), "BOTTOMLEFT")), JR.i32(-1))
        } else {
            this$healthBar <- NullPaintable.jm_getInstance_0()
        }
        this$decalAnimation <- JR.send(decalAnimationInterfaceFactoryInterface, "jm_getInstance_1", 0)
        this$initResourceAnimation <- JR.send(resourceAnimationInterfaceFactoryInterface, "jm_getInstance_1", 0)
        JR.send(this$initResourceAnimation, "jm_setFrameByDirection_1", direction)
        JR.send(this$decalAnimation, "jm_setFrameByDirection_1", direction)
        this$rotationAnimationInterfaceP <- this$indexedButShouldBeRotationAnimationInterface
        JR.send(this$rotationAnimationInterfaceP, "jm_setFrameByDirection_1", direction)
        JR.send(this, "jm_setMaxLevel_1", 12)
        this$vehicleProperties <- vehicleProperties
        this$trackingEvent <- TrackingEvent.jnew_1(this)
        this$initPathAnimation <- PathAnimation.jnew_2(this, LinePathRelativeAnimation.jm_getInstance_0())
    invisible(this)
}
UnitLayer.jnew_25 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11, jp12, jp13, jp14, jp15, jp16, jp17, jp18, jp19, jp20, jp21, jp22, jp23, jp24, jp25) { this <- JR.newObject(UnitLayer.jclass); UnitLayer.jinit_25(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11, jp12, jp13, jp14, jp15, jp16, jp17, jp18, jp19, jp20, jp21, jp22, jp23, jp24, jp25); this }

UnitLayer.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.sendSuper(UnitLayer.jclass, this, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
        JR.send(this$initPathAnimation, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
}
JR.defineMethod(UnitLayer.jclass, "jm_setAllBinaryGameLayerManager_1", UnitLayer.jvm_setAllBinaryGameLayerManager_1)

UnitLayer.jvm_updateWaypointBehavior_1 <- function(this, geographicMapInterface) {
        hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
        JR.send(hashtable, "jm_put_2", JR.get(this$groupCommonFactory, "ID"), JR.send(this, "jm_getGroupInterface_0"))
        JR.send(hashtable, "jm_put_2", Layer.jstatic_ID(), this)
        JR.send(hashtable, "jm_put_2", AllBinaryGameLayerManager.jstatic_ID(), this$allBinaryGameLayerManagerP)
        JR.send(this, "jm_setWaypointBehavior_1", UnitWaypointBehavior2.jnew_2(this, JR.send(this$waypointLayerInterfaceFactoryInterface, "jm_getNextInstance_4", hashtable, this$x, this$y, this$z)))
        features <- Features.jm_getInstance_0()
        waypoint <- (if (J2MEUtil.jm_isHTML_0()) MultipassNoCacheWaypoint.jnew_2(this, AttackSound.jm_getInstance_0()) else NoCacheWaypoint.jnew_2(this, AttackSound.jm_getInstance_0()))
        JR.send(JR.send(this, "jm_getWaypointBehavior_0"), "jm_setWaypoint_1", waypoint)
        JR.sendSuper(UnitLayer.jclass, this, "jm_updateWaypointBehavior_1", geographicMapInterface)
        JR.send(this, "jm_initRangeHack_0")
}
JR.defineMethod(UnitLayer.jclass, "jm_updateWaypointBehavior_1", UnitLayer.jvm_updateWaypointBehavior_1)

UnitLayer.jvm_construct_1 <- function(this, rtsPlayerLayerInterface) {
        JR.sendSuper(UnitLayer.jclass, this, "jm_construct_1", rtsPlayerLayerInterface)
        JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
        JR.send(WaypointEventHandlerFactory.jm_getInstance_1(JR.aget(JR.send(this, "jm_getGroupInterface_0"), 0)), "jm_addListenerInterface_1", JR.send(this, "jm_getUnitWaypointBehavior_0"))
        JR.send(BuildingEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
        JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_setCurrentPathGeographicMapCellPosition_1", JR.send(this, "jm_getCurrentGeographicMapCellPosition_0"))
        JR.send(this, "jm_updateSensorGeographicMapCellPositionList_0")
        JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_setLastPathGeographicMapCellPosition_1", JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_getCurrentPathGeographicMapCellPosition_0"))
}
JR.defineMethod(UnitLayer.jclass, "jm_construct_1", UnitLayer.jvm_construct_1)

UnitLayer.jvm_updateSensorGeographicMapCellPositionList_0 <- function(this) {
        if (JR.send(VisibleCellPositionsSingleton.jm_getInstance_0(), "jm_shouldProcess_0")) {
            currentGeographicMapCellPosition <- JR.send(this, "jm_getCurrentGeographicMapCellPosition_0")
            JR.send(this$sensorGeographicMapCellPositionList, "jm_clear_0")
            JR.send(this$sensorGeographicMapCellPositionList, "jm_add_1", currentGeographicMapCellPosition)
            sensorRange <- JR.imul(this$weaponRange, UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER())
            geographicMapCompositeInterface <- this$allBinaryGameLayerManagerP
            geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
            tiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
            totalCells <- JR.idiv((JR.idiv(sensorRange, JR.send(tiledLayer, "jm_getCellHeight_0"))), 2)
            geographicMapCellPositionFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
            column <- JR.send(currentGeographicMapCellPosition, "jm_getColumn_0")
            row <- JR.send(currentGeographicMapCellPosition, "jm_getRow_0")
            lastColumn <- JR.i32(column + totalCells)
            lastRow <- JR.i32(row + totalCells)
            if (lastColumn > JR.send(tiledLayer, "jm_getColumns_0")) {
                lastColumn <- JR.send(tiledLayer, "jm_getColumns_0")
            }
            if (lastRow > JR.send(tiledLayer, "jm_getRows_0")) {
                lastRow <- JR.send(tiledLayer, "jm_getRows_0")
            }
            firstColumn <- JR.i32(column - totalCells)
            firstRow <- JR.i32(row - totalCells)
            if (firstColumn < 0) {
                firstColumn <- 0
            }
            if (firstRow < 0) {
                firstRow <- 0
            }
            {
                index <- JR.i32(lastColumn - 1)
                while (index >= firstColumn) {
                {
                    index2 <- JR.i32(lastRow - 1)
                    while (index2 >= firstRow) {
                    geographicMapCellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", index, index2)
                    if (!JR.send(this$sensorGeographicMapCellPositionList, "jm_contains_1", geographicMapCellPosition)) {
                        JR.send(this$sensorGeographicMapCellPositionList, "jm_add_1", geographicMapCellPosition)
                    }
                        index2 <- JR.i32(index2 - 1)
                    }
                }
                    index <- JR.i32(index - 1)
                }
            }
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_updateSensorGeographicMapCellPositionList_0", UnitLayer.jvm_updateSensorGeographicMapCellPositionList_0)

UnitLayer.jvm_getSensorGeographicMapCellPositionList_0 <- function(this) {
        return(this$sensorGeographicMapCellPositionList)
}
JR.defineMethod(UnitLayer.jclass, "jm_getSensorGeographicMapCellPositionList_0", UnitLayer.jvm_getSensorGeographicMapCellPositionList_0)

UnitLayer.jvm_select_0 <- function(this) {
        this$pathAnimation <- this$initPathAnimation
        JR.sendSuper(UnitLayer.jclass, this, "jm_select_0")
}
JR.defineMethod(UnitLayer.jclass, "jm_select_0", UnitLayer.jvm_select_0)

UnitLayer.jvm_deselect_0 <- function(this) {
        this$pathAnimation <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
        JR.sendSuper(UnitLayer.jclass, this, "jm_deselect_0")
}
JR.defineMethod(UnitLayer.jclass, "jm_deselect_0", UnitLayer.jvm_deselect_0)

UnitLayer.jvm_setSelected_1 <- function(this, selected) {
        JR.sendSuper(UnitLayer.jclass, this, "jm_setSelected_1", selected)
        if (selected) {
            if (this$debug) {
                this$rtsLogHelper <- RTSLayerSelectedLogHelper.jm_getInstance_0()
            }
            this$rtsLayer2LogHelper <- RTSLayer2SelectedLogHelper.jm_getInstance_0()
        } else {
            if (this$debug) {
                this$rtsLogHelper <- RTSLayerLogHelper.jm_getInstance_0()
            }
            this$rtsLayer2LogHelper <- RTSLayer2LogHelper.jm_getInstance_0()
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_setSelected_1", UnitLayer.jvm_setSelected_1)

UnitLayer.jvm_setClosestGeographicMapCellHistory_1 <- function(this, pathsList) {
        JR.send(this$rtsLogHelper, "jm_setClosestGeographicMapCellHistory_2", this, pathsList)
        closestIndex <- JR.i32(-1)
        shortestDistance <- Integer.jstatic_MAX_VALUE()
        currentDistance <- Integer.jstatic_MAX_VALUE()
        {
            index <- JR.i32(JR.send(pathsList, "jm_size_0") - 1)
            while (index >= 0) {
            geographicMapCellPositionBasicArrayList <- JR.send(pathsList, "jm_get_1", index)
            geographicMapCellPosition <- JR.send(geographicMapCellPositionBasicArrayList, "jm_get_1", JR.i32(JR.send(geographicMapCellPositionBasicArrayList, "jm_size_0") - 1))
            currentDistance <- JR.send(this$layerDistanceUtil, "jm_getDistanceAt_2", this, JR.send(geographicMapCellPosition, "jm_getMidPoint_0"))
            if (currentDistance < shortestDistance) {
                shortestDistance <- currentDistance
                closestIndex <- index
            }
                index <- JR.i32(index - 1)
            }
        }
        if (closestIndex >= 0) {
            geographicMapCellPositionBasicArrayList <- JR.send(pathsList, "jm_get_1", closestIndex)
            geographicMapCellPosition <- JR.send(geographicMapCellPositionBasicArrayList, "jm_get_1", 0)
            JR.send(this, "jm_teleportTo_1", geographicMapCellPosition)
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_setClosestGeographicMapCellHistory_1", UnitLayer.jvm_setClosestGeographicMapCellHistory_1)

UnitLayer.jvm_init_2 <- function(this, geographicMapCellHistory, geographicMapCellPositionBasicArrayList) {
        JR.send(geographicMapCellHistory, "jm_trackAll_1", geographicMapCellPositionBasicArrayList)
}
JR.defineMethod(UnitLayer.jclass, "jm_init_2", UnitLayer.jvm_init_2)

UnitLayer.jvm_onMovement_1 <- function(this, trackingEvent) {
        jcaught1 <- tryCatch({
            layerInterface <- JR.send(trackingEvent, "jm_getLayerInterface_0")
            if (!JR.same(JR.aget(JR.send(layerInterface, "jm_getGroupInterface_0"), 0), JR.aget(JR.send(this, "jm_getGroupInterface_0"), 0))) {
                JR.send(JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_getPossibleTargetList_0"), "jm_add_1", layerInterface)
                JR.send(layerInterface, "jm_onMovementFound_1", JR.send(this, "jm_getTrackingEvent_0"))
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
JR.defineMethod(UnitLayer.jclass, "jm_onMovement_1", UnitLayer.jvm_onMovement_1)

UnitLayer.jvm_onMovementFound_1 <- function(this, trackingEvent) {
        layerInterface <- JR.send(trackingEvent, "jm_getLayerInterface_0")
        if (!JR.same(JR.aget(JR.send(layerInterface, "jm_getGroupInterface_0"), 0), JR.aget(JR.send(this, "jm_getGroupInterface_0"), 0))) {
            JR.send(JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_getPossibleTargetList_0"), "jm_add_1", layerInterface)
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_onMovementFound_1", UnitLayer.jvm_onMovementFound_1)

UnitLayer.jvm_initRangeHack_0 <- function(this) {
        basicWeaponPart <- JR.aget(JR.send(this, "jm_getPartInterfaceArray_0"), 0)
        weaponProperties <- JR.send(basicWeaponPart, "jm_getWeaponProperties_0")
        this$weaponRange <- JR.send(weaponProperties, "jm_getRange_0")
        this$initRangeAnimation <- AdjustedCircleAnimation.jm_createW_4(this$weaponRange, this$weaponRange, JR.send(this, "jm_getWidth_0"), JR.get(this$basicColorFactory, "GREEN"))
        sensorRange <- JR.imul(this$weaponRange, UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER())
        this$initSensorRangeAnimation <- AdjustedCircleAnimation.jm_createW_4(sensorRange, sensorRange, JR.send(this, "jm_getWidth_0"), JR.get(this$basicColorFactory, "RED"))
        JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_initRange_1", this$weaponRange)
        JR.set(this$fireTimeHelper, "delay", (JR.i32(JR.send(weaponProperties, "jm_getReloadTime_0"))))
}
JR.defineMethod(UnitLayer.jclass, "jm_initRangeHack_0", UnitLayer.jvm_initRangeHack_0)

UnitLayer.jvm_processBuiltTick_1 <- function(this, allBinaryLayerManager) {
        if (!JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_isAlive_0")) {
            if (JR.send(this, "jm_isReadyForExplosion_0")) {
                currentFrame <- JR.send(this$destroyAnimationInterface, "jm_getFrame_0")
                size <- JR.i32(JR.send(this$destroyAnimationInterface, "jm_getSize_0") - 1)
                if (currentFrame == size) {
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
                JR.send(this, "jm_setReadyForExplosion_1", TRUE)
            }
        } else {
            JR.sendSuper(UnitLayer.jclass, this, "jm_processBuiltTick_1", allBinaryLayerManager)
        }
        JR.send(this$captionAnimationHelper, "jm_tick_0")
        JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_processTick_1", allBinaryLayerManager)
}
JR.defineMethod(UnitLayer.jclass, "jm_processBuiltTick_1", UnitLayer.jvm_processBuiltTick_1)

UnitLayer.jvm_teleportTo_1 <- function(this, geographicMapCellPosition) {
        point <- JR.send(geographicMapCellPosition, "jm_getMidPoint_0")
        JR.send(this, "jm_setPosition_3", JR.i32(JR.send(point, "jm_getX_0") - JR.send(this, "jm_getHalfWidth_0")), JR.i32(JR.send(point, "jm_getY_0") - JR.send(this, "jm_getHalfHeight_0")), this$z)
}
JR.defineMethod(UnitLayer.jclass, "jm_teleportTo_1", UnitLayer.jvm_teleportTo_1)

UnitLayer.jvm_getCurrentGeographicMapCellPosition_0 <- function(this) {
        geographicMapCompositeInterface <- this$allBinaryGameLayerManagerP
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        geographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXY_2", JR.i32(this$x + JR.send(this, "jm_getHalfWidth_0")), JR.i32(this$y + JR.send(this, "jm_getHalfHeight_0")))
        raceTrackGeographicMap <- geographicMapInterface
        if (!JR.send(raceTrackGeographicMap, "jm_isValid_1", geographicMapCellPosition)) {
            JR.throw(Exception.jnew_1(JR.concat("Position is not really on the map: ", JR.str(geographicMapCellPosition))))
        }
        return(geographicMapCellPosition)
}
JR.defineMethod(UnitLayer.jclass, "jm_getCurrentGeographicMapCellPosition_0", UnitLayer.jvm_getCurrentGeographicMapCellPosition_0)

UnitLayer.jvm_fire_2 <- function(this, layerManager, gameKeyEvent) {
        if (JR.send(this$fireTimeHelper, "jm_isTimeTNT_0")) {
            JR.send(this, "jm_fireAll_1", layerManager)
        } else {
            JR.send(this, "jm_reload_0")
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_fire_2", UnitLayer.jvm_fire_2)

UnitLayer.jvm_left_0 <- function(this) {
        JR.send(this$initResourceAnimation, "jm_previousRotation_0")
        JR.send(this$decalAnimation, "jm_previousRotation_0")
        JR.send(this$rotationAnimationInterfaceP, "jm_previousRotation_0")
}
JR.defineMethod(UnitLayer.jclass, "jm_left_0", UnitLayer.jvm_left_0)

UnitLayer.jvm_right_0 <- function(this) {
        JR.send(this$initResourceAnimation, "jm_nextRotation_0")
        JR.send(this$decalAnimation, "jm_nextRotation_0")
        JR.send(this$rotationAnimationInterfaceP, "jm_nextRotation_0")
}
JR.defineMethod(UnitLayer.jclass, "jm_right_0", UnitLayer.jvm_right_0)

UnitLayer.jvm_down_0 <- function(this) {
        velocityProperties <- JR.send(JR.send(this, "jm_getVehicleProperties_0"), "jm_getVelocityProperties_0")
        if (!JR.send(velocityProperties, "jm_isOverXYMaxForwardVelocity_0")) {
            JR.send(this, "jm_accelerate_1", this$decelerationBasicDecimal)
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_down_0", UnitLayer.jvm_down_0)

UnitLayer.jvm_up_0 <- function(this) {
        velocityProperties <- JR.send(JR.send(this, "jm_getVehicleProperties_0"), "jm_getVelocityProperties_0")
        if (!JR.send(velocityProperties, "jm_isOverXYMaxForwardVelocity_0")) {
            JR.send(this, "jm_accelerate_1", this$accelerationBasicDecimal)
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_up_0", UnitLayer.jvm_up_0)

UnitLayer.jvm_initInputProcessors_0 <- function(this) {
        JR.aset(this$inputProcessorArray, Canvas.jstatic_RIGHT(), SpecialRightGameInputProcessor.jnew_1(this))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_LEFT(), SpecialLeftGameInputProcessor.jnew_1(this))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_KEY_NUM0(), SpecialFireGameInputProcessor.jnew_1(this))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_KEY_POUND(), JR.aget(this$inputProcessorArray, Canvas.jstatic_KEY_NUM0()))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_DOWN(), SpecialDownGameInputProcessor.jnew_1(this))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_UP(), SpecialUpGameInputProcessor.jnew_1(this))
        JR.sendSuper(UnitLayer.jclass, this, "jm_initInputProcessors_0")
}
JR.defineMethod(UnitLayer.jclass, "jm_initInputProcessors_0", UnitLayer.jvm_initInputProcessors_0)

UnitLayer.jvm_processInput_1 <- function(this, layerManager) {
        list <- JR.send(this, "jm_getGameKeyEventList_0")
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            anyType <- JR.send(list, "jm_get_1", index)
            key <- GameKeyEventUtil.jm_getKey_1(anyType)
            JR.send(JR.aget(this$inputProcessorArray, key), "jm_processEvent_2", layerManager, GameKeyEvent.jstatic_NONE())
                index <- JR.i32(index + 1)
            }
        }
        JR.send(list, "jm_clear_0")
        JR.send(this, "jm_groundFriction_0")
        JR.send(this, "jm_move_0")
}
JR.defineMethod(UnitLayer.jclass, "jm_processInput_1", UnitLayer.jvm_processInput_1)

UnitLayer.jvm_accelerate_1 <- function(this, accelerate) {
        JR.send(JR.send(JR.send(this, "jm_getVehicleProperties_0"), "jm_getVelocityProperties_0"), "jm_addVelocityi_3", JR.send(accelerate, "jm_getUnscaled_0"), JR.send(JR.send(this$rotationAnimationInterfaceP, "jm_getAngleInfoP_0"), "jm_getAngle_0"), 90)
}
JR.defineMethod(UnitLayer.jclass, "jm_accelerate_1", UnitLayer.jvm_accelerate_1)

UnitLayer.jvm_fireAll_1 <- function(this, layerManager) {
        angleInfo <- JR.send(this$rotationAnimationInterfaceP, "jm_getAngleInfoP_0")
        angle <- (JR.i32(JR.send(angleInfo, "jm_getAngle_0") + this$slightAngle))
        JR.send(this$hashtable, "jm_put_2", JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 1), JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", JR.send(JR.send(AngleFactory.jm_getInstance_0(), "jm_getAt_1", angle), "jm_getValue_0")))
        salvoInterface <- JR.aget(JR.send(this, "jm_getPartInterfaceArray_0"), 0)
        JR.send(salvoInterface, "jm_process_3", layerManager, JR.i16(angle), JR.i16(90))
}
JR.defineMethod(UnitLayer.jclass, "jm_fireAll_1", UnitLayer.jvm_fireAll_1)

UnitLayer.jvm_downgrade_0 <- function(this) {
        if (JR.send(this, "jm_getLevel_0") > 1) {
            JR.sendSuper(UnitLayer.jclass, this, "jm_downgrade_0")
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_downgrade_0", UnitLayer.jvm_downgrade_0)

UnitLayer.jvm_upgrade_0 <- function(this) {
        JR.sendSuper(UnitLayer.jclass, this, "jm_upgrade_0")
        JR.send(this, "jm_initRangeHack_0")
}
JR.defineMethod(UnitLayer.jclass, "jm_upgrade_0", UnitLayer.jvm_upgrade_0)

UnitLayer.jvm_groundFriction_0 <- function(this) {
        vehicleFrictionProperties <- JR.send(JR.send(this, "jm_getVehicleProperties_0"), "jm_getVehicleFrictionProperties_0")
        JR.send(JR.send(JR.send(this, "jm_getVehicleProperties_0"), "jm_getVehicleFrictionProperties_0"), "jm_friction_2", JR.send(JR.send(this, "jm_getVehicleProperties_0"), "jm_getVelocityProperties_0"), JR.send(vehicleFrictionProperties, "jm_getTireFrictionNominator_0"))
}
JR.defineMethod(UnitLayer.jclass, "jm_groundFriction_0", UnitLayer.jvm_groundFriction_0)

UnitLayer.jvm_trackTo_1 <- function(this, reason) {
        waypointBehaviorBase <- this$waypointBehaviorBase
        nextUnvisitedPathGeographicMapCellPosition <- JR.send(waypointBehaviorBase, "jm_getNextUnvisitedPathGeographicMapCellPosition_0")
        point <- JR.send(nextUnvisitedPathGeographicMapCellPosition, "jm_getMidPoint_0")
        dx <- JR.i32((JR.i32(JR.send(this, "jm_getXP_0") + JR.send(this, "jm_getHalfWidth_0"))) - JR.send(point, "jm_getX_0"))
        dy <- JR.i32((JR.i32(JR.send(this, "jm_getYP_0") + JR.send(this, "jm_getHalfHeight_0"))) - JR.send(point, "jm_getY_0"))
        JR.send(this$rtsLogHelper, "jm_trackTo_5", this, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason)
        JR.send(this, "jm_trackToDXY_2", dx, dy)
}
JR.defineMethod(UnitLayer.jclass, "jm_trackTo_1", UnitLayer.jvm_trackTo_1)

UnitLayer.jvm_trackToDXY_2 <- function(this, dx, dy) {
        angleOfTarget <- 0
        JR.send(this, "jm_trackToDXYTargetAngle_3", dx, dy, angleOfTarget)
}
JR.defineMethod(UnitLayer.jclass, "jm_trackToDXY_2", UnitLayer.jvm_trackToDXY_2)

UnitLayer.jvm_turnTo_3 <- function(this, dx, dy, targetAngle) {
        waypointBehaviorBase <- this$waypointBehaviorBase
        nextUnvisitedPathGeographicMapCellPosition <- JR.send(waypointBehaviorBase, "jm_getNextUnvisitedPathGeographicMapCellPosition_0")
        evading <- FALSE
        if (JR.same(JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_getSensorAction_0"), JR.get(SensorActionFactory.jm_getInstance_0(), "EVADE"))) {
            JR.send(this$rtsLogHelper, "jm_evade_1", this)
            evading <- TRUE
            targetAngle <- JR.i32(targetAngle + (180))
        }
        angleInfo <- JR.send(this$rotationAnimationInterfaceP, "jm_getAngleInfoP_0")
        angle <- JR.send(FrameUtil.jm_getInstance_0(), "jm_adjustAngleToFrameAngle_1", JR.i32(JR.send(angleInfo, "jm_getAngle_0") - 270))
        JR.send(this$rtsLogHelper, "jm_turnTo_8", this, dx, dy, angleInfo, angle, this$movementAngle, evading, targetAngle)
        gameKeyEventFactory <- GameKeyEventFactory.jm_getInstance_0()
        if (dx == 0 && dy == 0) {
            JR.send(this$rtsLogHelper, "jm_doneMoving_1", this)
            return(TRUE)
        } else if ((JR.send(this$movementAngle, "jm_getValue_0")) == angle) {
            if (dx > 0 && JR.same(this$movementAngle, JR.get(this$angleFactory, "LEFT"))) {
                JR.send(this$rtsLogHelper, "jm_movingLeft_1", this)
                return(FALSE)
            }
            if (dx < 0 && JR.same(this$movementAngle, JR.get(this$angleFactory, "RIGHT"))) {
                JR.send(this$rtsLogHelper, "jm_movingRight_1", this)
                return(FALSE)
            }
            if (dy > 0 && JR.same(this$movementAngle, JR.get(this$angleFactory, "UP"))) {
                JR.send(this$rtsLogHelper, "jm_movingUp_1", this)
                return(FALSE)
            }
            if (dy < 0 && JR.same(this$movementAngle, JR.get(this$angleFactory, "DOWN"))) {
                JR.send(this$rtsLogHelper, "jm_movingDown_1", this)
                return(FALSE)
            }
            JR.send(this$rtsLogHelper, "jm_currentMoveEnded_1", this)
            if (JR.same(this$movementAngle, JR.get(this$angleFactory, "LEFT")) || JR.same(this$movementAngle, JR.get(this$angleFactory, "RIGHT"))) {
                JR.send(this, "jm_handleDeltalY_2", dx, dy)
            } else if (JR.same(this$movementAngle, JR.get(this$angleFactory, "UP")) || JR.same(this$movementAngle, JR.get(this$angleFactory, "DOWN"))) {
                JR.send(this, "jm_handleDeltalX_2", dx, dy)
            }
            return(TRUE)
        } else {
            if (!JR.same(nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
                if (!JR.same(this$steeringInsideGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition)) {
                    if (Math.jm_abs_1(dx) > Math.jm_abs_1(dy) && dy != 0) {
                        JR.send(this, "jm_handleDeltalY_2", dx, dy)
                    } else if (dx != 0) {
                        JR.send(this, "jm_handleDeltalX_2", dx, dy)
                    } else {
                        JR.send(this, "jm_handleDeltalY_2", dx, dy)
                    }
                }
                deltaAngle2 <- JR.i32(JR.send(this$movementAngle, "jm_getValue_0") - angle)
                if (deltaAngle2 > 0) {
                    JR.send(this$rtsLogHelper, "jm_rotateRight_1", this)
                    JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_RIGHT()))
                } else {
                    JR.send(this$rtsLogHelper, "jm_rotateLeft_1", this)
                    JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_LEFT()))
                }
                return(TRUE)
            } else {
                JR.send(this$rtsLogHelper, "jm_noRotation_1", this)
            }
            return(FALSE)
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_turnTo_3", UnitLayer.jvm_turnTo_3)

UnitLayer.jvm_handleDeltalX_2 <- function(this, dx, dy) {
        waypointBehaviorBase <- this$waypointBehaviorBase
        nextUnvisitedPathGeographicMapCellPosition <- JR.send(waypointBehaviorBase, "jm_getNextUnvisitedPathGeographicMapCellPosition_0")
        if (dx > 0) {
            this$movementAngle <- JR.get(this$angleFactory, "LEFT")
            this$steeringInsideGeographicMapCellPosition <- nextUnvisitedPathGeographicMapCellPosition
        } else {
            this$movementAngle <- JR.get(this$angleFactory, "RIGHT")
            this$steeringInsideGeographicMapCellPosition <- nextUnvisitedPathGeographicMapCellPosition
        }
        JR.send(this$rtsLogHelper, "jm_handle_2", this, this$movementAngle)
}
JR.defineMethod(UnitLayer.jclass, "jm_handleDeltalX_2", UnitLayer.jvm_handleDeltalX_2)

UnitLayer.jvm_handleDeltalY_2 <- function(this, dx, dy) {
        waypointBehaviorBase <- this$waypointBehaviorBase
        nextUnvisitedPathGeographicMapCellPosition <- JR.send(waypointBehaviorBase, "jm_getNextUnvisitedPathGeographicMapCellPosition_0")
        if (dy > 0) {
            this$movementAngle <- JR.get(this$angleFactory, "UP")
            this$steeringInsideGeographicMapCellPosition <- nextUnvisitedPathGeographicMapCellPosition
        } else {
            this$movementAngle <- JR.get(this$angleFactory, "DOWN")
            this$steeringInsideGeographicMapCellPosition <- nextUnvisitedPathGeographicMapCellPosition
        }
        JR.send(this$rtsLogHelper, "jm_handle_2", this, this$movementAngle)
}
JR.defineMethod(UnitLayer.jclass, "jm_handleDeltalY_2", UnitLayer.jvm_handleDeltalY_2)

UnitLayer.jvm_trackToDXYTargetAngle_3 <- function(this, dx, dy, targetAngle) {
        list <- JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_getSteeringVisitorList_0")
        if (JR.send(list, "jm_size_0") > 0) {
            {
                index <- JR.i32(JR.send(list, "jm_size_0") - 1)
                while (index >= 0) {
                steeringVisitor <- JR.send(list, "jm_get_1", index)
                anyType <- JR.send(steeringVisitor, "jm_visit_1", this)
                if (is.null(anyType)) {
                    JR.send(list, "jm_removeAt_1", index)
                }
                    index <- JR.i32(index - 1)
                }
            }
            JR.send(this, "jm_fireOrMove_0")
        } else if (!JR.send(this, "jm_turnTo_3", dx, dy, targetAngle)) {
            JR.send(this, "jm_fireOrMove_0")
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_trackToDXYTargetAngle_3", UnitLayer.jvm_trackToDXYTargetAngle_3)

UnitLayer.jvm_fireOrMove_0 <- function(this) {
        gameKeyEventFactory <- GameKeyEventFactory.jm_getInstance_0()
        if (JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_needToMove_0")) {
            JR.send(this$rtsLayer2LogHelper, "jm_steeringUp_1", this)
            if (this$showMoreCaptionStates && !JR.send(this$captionAnimationHelper, "jm_isShowing_0")) {
                JR.send(this$captionAnimationHelper, "jm_update_2", UnitLayer.jstatic_MOVE(), JR.get(this$basicColorFactory, "GREEN"))
            }
            JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_UP()))
        } else {
            JR.send(this$captionAnimationHelper, "jm_update_2", JR.get(CommonPhoneStrings.jm_getInstance_0(), "FIRE"), JR.get(this$basicColorFactory, "RED"))
            JR.send(this$rtsLayer2LogHelper, "jm_steeringFireOrStop_1", this)
            JR.send(this, "jm_allStop_0")
            JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_add_1", JR.send(gameKeyEventFactory, "jm_getInstanceForKey_2", this, Canvas.jstatic_KEY_NUM0()))
            JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_fireEvent_1", JR.send(this, "jm_getTrackingEvent_0"))
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_fireOrMove_0", UnitLayer.jvm_fireOrMove_0)

UnitLayer.jvm_move_0 <- function(this) {
        jcaught1 <- tryCatch({
            velocityProperties <- JR.send(JR.send(this, "jm_getVehicleProperties_0"), "jm_getVelocityProperties_0")
            velocityXScaled <- JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_getScaled_0")
            velocityYScaled <- JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_getScaled_0")
            JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_move_0")
            if (velocityXScaled != 0 || velocityYScaled != 0) {
                JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_setMoving_1", TRUE)
                geographicMapCompositeInterface <- this$allBinaryGameLayerManagerP
                geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
                JR.send(this$layerPartialCellPositionsUtil, "jm_getAllDXY_5", geographicMapInterface, this, JR.i32(velocityXScaled), JR.i32(velocityYScaled), UnitLayer.jm_getPartialpositionlist_0())
                cellPosition <- JR.send(DropCellPositionHistory.jm_getInstance_0(), "jm_getCellPositionWithDrop_1", UnitLayer.jm_getPartialpositionlist_0())
                if (JR.same(cellPosition, JR.get(this$cellPositionFactory, "NONE"))) {
                    tiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
                    tiledLayerUtil <- TiledLayerUtil.jm_getInstance_0()
                    x <- JR.i32(this$x + JR.i32(velocityXScaled))
                    y <- JR.i32(this$y + JR.i32(velocityYScaled))
                    x <- JR.send(tiledLayerUtil, "jm_keepOnMapX_3", tiledLayer, x, JR.send(this, "jm_getWidth_0"))
                    y <- JR.send(tiledLayerUtil, "jm_keepOnMapY_3", tiledLayer, y, JR.send(this, "jm_getHeight_0"))
                    JR.send(this, "jm_setPosition_3", x, y, this$z)
                } else {
                    allbinaryLayer <- JR.send(DropCellPositionHistory.jm_getInstance_0(), "jm_getLayerInterface_1", cellPosition)
                    JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_setMovingFromStopped_1", FALSE)
                    JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_addBuildingChase_2", allbinaryLayer, cellPosition)
                }
            }
            if (JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_isMoving_0")) {
                JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_fireEvent_1", JR.send(this, "jm_getTrackingEvent_0"))
            } else {
                JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_setMovingFromStopped_1", FALSE)
            }
            if (JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_isMovingFromStopped_0") && JR.send(this, "jm_isVisible_0")) {
                JR.send(SecondaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", this$moveSoundInterface)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "move", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_move_0", UnitLayer.jvm_move_0)

UnitLayer.jvm_allStop_0 <- function(this) {
        velocityProperties <- JR.send(JR.send(this, "jm_getVehicleProperties_0"), "jm_getVelocityProperties_0")
        JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_setint_1", 0)
        JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_setint_1", 0)
}
JR.defineMethod(UnitLayer.jclass, "jm_allStop_0", UnitLayer.jvm_allStop_0)

UnitLayer.jvm_paint_1 <- function(this, graphics) {
        if (JR.send(this, "jm_isVisible_0")) {
            JR.sendSuper(UnitLayer.jclass, this, "jm_paint_1", graphics)
            viewPosition <- JR.send(this, "jm_getViewPosition_0")
            viewX <- JR.send(viewPosition, "jm_getX_0")
            viewY <- JR.send(viewPosition, "jm_getY_0")
            JR.send(this$decalAnimation, "jm_paintXY_3", graphics, viewX, viewY)
            JR.send(this$rangeAnimation, "jm_paintXY_3", graphics, viewX, viewY)
            JR.send(this$sensorRangeAnimation, "jm_paintXY_3", graphics, viewX, viewY)
            JR.send(this$damageFloatersPaintableInterface, "jm_paint_1", graphics)
            JR.send(this$healthBar, "jm_paint_1", graphics)
            JR.send(this$captionAnimationHelper, "jm_paintXY_3", graphics, viewX, viewY)
            JR.send(this$pathAnimation, "jm_paintXY_3", graphics, viewX, viewY)
            JR.send(this$resourceAnimation, "jm_paintXY_3", graphics, viewX, viewY)
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_paint_1", UnitLayer.jvm_paint_1)

UnitLayer.jvm_onBuildingEvent_1 <- function(this, event) {
        buildingLayer <- JR.send(event, "jm_getRtsLayer_0")
        JR.send(JR.send(this, "jm_getUnitWaypointBehavior_0"), "jm_moveAwayFromBuilding_1", buildingLayer)
}
JR.defineMethod(UnitLayer.jclass, "jm_onBuildingEvent_1", UnitLayer.jvm_onBuildingEvent_1)

UnitLayer.jvm_getVehicleProperties_0 <- function(this) {
        return(this$vehicleProperties)
}
JR.defineMethod(UnitLayer.jclass, "jm_getVehicleProperties_0", UnitLayer.jvm_getVehicleProperties_0)

UnitLayer.jvm_damage_2 <- function(this, damage, damageType) {
        JR.sendSuper(UnitLayer.jclass, this, "jm_damage_2", damage, damageType)
        JR.send(this$damageFloaters, "jm_add_1", damage)
        if (damage > 0) {
            JR.send(JR.send(this, "jm_getHealthInterface_0"), "jm_damage_1", damage)
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_damage_2", UnitLayer.jvm_damage_2)

UnitLayer.jvm_getDamage_1 <- function(this, damageType) {
        return(0)
}
JR.defineMethod(UnitLayer.jclass, "jm_getDamage_1", UnitLayer.jvm_getDamage_1)

UnitLayer.jvm_setDestroyed_1 <- function(this, destroyed) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "setDestroyed")
        JR.sendSuper(UnitLayer.jclass, this, "jm_setDestroyed_1", destroyed)
        if (JR.send(this, "jm_isDestroyed_0")) {
            JR.send(WaypointEventHandlerFactory.jm_getInstance_1(JR.aget(JR.send(this, "jm_getGroupInterface_0"), 0)), "jm_removeListener_1", JR.send(this, "jm_getUnitWaypointBehavior_0"))
            JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
            JR.send(BuildingEventHandler.jm_getInstance_0(), "jm_removeListener_1", this)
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
JR.defineMethod(UnitLayer.jclass, "jm_setDestroyed_1", UnitLayer.jvm_setDestroyed_1)

UnitLayer.jvm_getLoad_0 <- function(this) {
        return(this$resourceLoad)
}
JR.defineMethod(UnitLayer.jclass, "jm_getLoad_0", UnitLayer.jvm_getLoad_0)

UnitLayer.jvm_clearResourceAnimation_0 <- function(this) {
        this$resourceAnimation <- JR.send(NullIndexedAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
}
JR.defineMethod(UnitLayer.jclass, "jm_clearResourceAnimation_0", UnitLayer.jvm_clearResourceAnimation_0)

UnitLayer.jvm_setLoad_1 <- function(this, resource) {
        if (resource > 0) {
            this$resourceAnimation <- this$initResourceAnimation
        } else {
            JR.send(this, "jm_clearResourceAnimation_0")
        }
        this$resourceLoad <- resource
}
JR.defineMethod(UnitLayer.jclass, "jm_setLoad_1", UnitLayer.jvm_setLoad_1)

UnitLayer.jvm_addLoad_1 <- function(this, resource) {
        this$resourceLoad <- JR.i32(this$resourceLoad + (resource))
}
JR.defineMethod(UnitLayer.jclass, "jm_addLoad_1", UnitLayer.jvm_addLoad_1)

UnitLayer.jvm_handleCost_1 <- function(this, ownerLayer) {
        if (JR.send(this, "jm_getLoad_0") > 0) {
            JR.send(this$CAPITAL_EVENT, "jm_setValue_1", JR.send(this, "jm_getLoad_0"))
            JR.send(CapitalEventHandlerFactory.jm_getInstance_1(JR.aget(JR.send(ownerLayer, "jm_getGroupInterface_0"), 0)), "jm_fireEvent_1", this$CAPITAL_EVENT)
            JR.send(this, "jm_setLoad_1", 0)
        }
}
JR.defineMethod(UnitLayer.jclass, "jm_handleCost_1", UnitLayer.jvm_handleCost_1)

UnitLayer.jvm_createHudPaintable_0 <- function(this) {
        rtsLayerHudPaintable <- RTSLayerHudPaintable.jm_getInstance_0()
        JR.send(rtsLayerHudPaintable, "jm_setBasicColorP_1", JR.send(this$allBinaryGameLayerManagerP, "jm_getForegroundBasicColor_0"))
        JR.send(rtsLayerHudPaintable, "jm_setRtsLayer_1", this)
        return(rtsLayerHudPaintable)
}
JR.defineMethod(UnitLayer.jclass, "jm_createHudPaintable_0", UnitLayer.jvm_createHudPaintable_0)

UnitLayer.jvm_getHudPaintable_0 <- function(this) {
        rtsLayerHudPaintable <- RTSLayerHudPaintable.jm_getInstance_0()
        return(rtsLayerHudPaintable)
}
JR.defineMethod(UnitLayer.jclass, "jm_getHudPaintable_0", UnitLayer.jvm_getHudPaintable_0)

UnitLayer.jvm_getType_0 <- function(this) {
        return(1)
}
JR.defineMethod(UnitLayer.jclass, "jm_getType_0", UnitLayer.jvm_getType_0)

UnitLayer.jm_getStaticType_0 <- function() {
        return(1)
}

UnitLayer.jvm_getUnitWaypointBehavior_0 <- function(this) {
        return(JR.send(this, "jm_getWaypointBehavior_0"))
}
JR.defineMethod(UnitLayer.jclass, "jm_getUnitWaypointBehavior_0", UnitLayer.jvm_getUnitWaypointBehavior_0)

UnitLayer.jvm_getTrackingEvent_0 <- function(this) {
        return(this$trackingEvent)
}
JR.defineMethod(UnitLayer.jclass, "jm_getTrackingEvent_0", UnitLayer.jvm_getTrackingEvent_0)

UnitLayer.jvm_getCaptionAnimationHelper_0 <- function(this) {
        return(this$captionAnimationHelper)
}
JR.defineMethod(UnitLayer.jclass, "jm_getCaptionAnimationHelper_0", UnitLayer.jvm_getCaptionAnimationHelper_0)

UnitLayer.jvm_isSelfUpgradeable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(UnitLayer.jclass, "jm_isSelfUpgradeable_0", UnitLayer.jvm_isSelfUpgradeable_0)

UnitLayer.jvm_getMaxResourceLoad_0 <- function(this) {
        return(this$maxResourceLoad)
}
JR.defineMethod(UnitLayer.jclass, "jm_getMaxResourceLoad_0", UnitLayer.jvm_getMaxResourceLoad_0)

UnitLayer.jm_getPartialpositionlist_0 <- function() {
        return(UnitLayer.jstatic_partialPositionList())
}



