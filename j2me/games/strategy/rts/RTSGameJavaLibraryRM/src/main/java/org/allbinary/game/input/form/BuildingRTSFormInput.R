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
# package org.allbinary.game.input.form

BuildingRTSFormInput.jclass <- JR.newClass("BuildingRTSFormInput", function() RTSFormInput.jclass, function() list(),
    list(isUnitProducer = FALSE, buildOnPathGameNotificationEvent = NULL, spotTakenGameNotificationEvent = NULL, selectBuildSpotGameNotificationEvent = NULL, roadCollisionGameNotificationEvent = NULL, noMoneyGameNotificationEvent = NULL, buildingCollisionGameNotificationEvent = NULL, structureToCloseCollisionGameNotificationEvent = NULL, buildingGameNotificationEvent = NULL, mapEdgeGameNotificationEvent = NULL, dropCellPositionHistory = NULL), FALSE)
BuildingRTSFormInput.jclinitDone <- FALSE
BuildingRTSFormInput.jclinit <- function() {
    if (!BuildingRTSFormInput.jclinitDone) {
        BuildingRTSFormInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BuildingRTSFormInput.jfields <- function(this) {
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
    this$dropCellPositionHistory <- DropCellPositionHistory.jm_getInstance_0()
    invisible(NULL)
}

BuildingRTSFormInput.jinit_2 <- function(this, groupInterface, isUnitProducer) {
        RTSFormInput.jinit_1(this, groupInterface)
        BuildingRTSFormInput.jfields(this)
        this$isUnitProducer <- isUnitProducer
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        basicColorFactory <- BasicColorFactory.jm_getInstance_0()
        this$buildOnPathGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "BUILD_ON_PATH"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$spotTakenGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "SPOT_TAKEN"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$selectBuildSpotGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "SELECT_BUILD_SPOT"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$roadCollisionGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "ROAD_COLLISION"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$noMoneyGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "NO_MONEY"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$buildingCollisionGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "BUILDING_COLLISION"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$structureToCloseCollisionGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "STRUCTURE_TO_CLOSE"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$buildingGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "BUILDING"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$mapEdgeGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "MAP_EDGE"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
    invisible(this)
}
BuildingRTSFormInput.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BuildingRTSFormInput.jclass); BuildingRTSFormInput.jinit_2(this, jp1, jp2); this }

BuildingRTSFormInput.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.sendSuper(BuildingRTSFormInput.jclass, this, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
        geographicMapCompositeInterface <- allBinaryGameLayerManager
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        JR.send(this$buildOnPathGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$spotTakenGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$selectBuildSpotGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$roadCollisionGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$noMoneyGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$buildingCollisionGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$structureToCloseCollisionGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$buildingGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$mapEdgeGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
}
JR.defineMethod(BuildingRTSFormInput.jclass, "jm_setAllBinaryGameLayerManager_1", BuildingRTSFormInput.jvm_setAllBinaryGameLayerManager_1)

BuildingRTSFormInput.jvm_processGameSpecific_5 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        JR.sendSuper(BuildingRTSFormInput.jclass, this, "jm_process_1", layerManager)
        JR.send(this, "jm_buildFromMotionInput_4", rtsPlayerLayerInterface, layerManager, item, itemIndex)
}
JR.defineMethod(BuildingRTSFormInput.jclass, "jm_processGameSpecific_5", BuildingRTSFormInput.jvm_processGameSpecific_5)

BuildingRTSFormInput.jvm_isPositionBlocked_0 <- function(this) {
        return(JR.send(this$dropCellPositionHistory, "jm_isCellPositionWithDrop_1", JR.send(this, "jm_getSelectedGeographicCellPosition_0")))
}
JR.defineMethod(BuildingRTSFormInput.jclass, "jm_isPositionBlocked_0", BuildingRTSFormInput.jvm_isPositionBlocked_0)

BuildingRTSFormInput.jvm_isDemoLocked_1 <- function(this, item) {
        factoryItem <- item
        layerInterfaceFactoryInterface <- JR.send(factoryItem, "jm_getLayerInterfaceFactoryInterface_0")
        if (JR.send(LockedUtil.jm_getInstance_0(), "jm_isLocked_0") && JR.send(layerInterfaceFactoryInterface, "jm_isDemoLocked_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(BuildingRTSFormInput.jclass, "jm_isDemoLocked_1", BuildingRTSFormInput.jvm_isDemoLocked_1)

BuildingRTSFormInput.jvm_buildFromMotionInput_4 <- function(this, rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, "buildFromMotionInput")
        if (is.null(layerManager)) {
            JR.throw(RuntimeException.jnew_0())
        }
        geographicMapCompositeInterface <- layerManager
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        if (JR.send(this, "jm_isDemoLocked_1", item)) {
            JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
            JR.send(LockedFeatureNotificationUtil.jm_getInstance_0(), "jm_fireWithColor_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
            return(invisible(NULL))
        }
        geographicMapCellPosition <- JR.send(this, "jm_getSelectedGeographicCellPosition_0")
        if (!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            if (!JR.send(this, "jm_isPositionBlocked_0")) {
                geographicMapCellType <- JR.send(geographicMapInterface, "jm_getCellTypeAt_1", geographicMapCellPosition)
                raceTrackGeographicMapCellTypeFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellTypeFactory_0")
                if (!JR.send(raceTrackGeographicMapCellTypeFactory, "jm_isPath_1", geographicMapCellType)) {
                    if (JR.same(JR.aget(this$newUnconstructedRTSLayerInterfaceArray, itemIndex), CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
                        JR.aset(this$newUnconstructedRTSLayerInterfaceArray, itemIndex, JR.send(this, "jm_getInstance_3", layerManager, item, geographicMapCellPosition))
                    } else {
                        positionedLayer <- JR.aget(this$newUnconstructedRTSLayerInterfaceArray, itemIndex)
                        cellPoint <- JR.send(geographicMapCellPosition, "jm_getPoint_0")
                        JR.send(positionedLayer, "jm_setPosition_3", JR.send(cellPoint, "jm_getX_0"), JR.send(cellPoint, "jm_getY_0"), JR.send(cellPoint, "jm_getZ_0"))
                        JR.send(JR.get(positionedLayer, "geographicMapCellPositionAreaBase"), "jm_update_1", geographicMapInterface)
                    }
                    rtsLayer <- JR.aget(this$newUnconstructedRTSLayerInterfaceArray, itemIndex)
                    JR.send(this, "jm_attemptBuild_4", rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex)
                } else {
                    JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
                    if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                        JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$buildOnPathGameNotificationEvent)
                    }
                }
            } else {
                JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
                if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                    JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$spotTakenGameNotificationEvent)
                }
            }
        } else {
            JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
            if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$selectBuildSpotGameNotificationEvent)
            }
        }
}
JR.defineMethod(BuildingRTSFormInput.jclass, "jm_buildFromMotionInput_4", BuildingRTSFormInput.jvm_buildFromMotionInput_4)

BuildingRTSFormInput.jvm_attemptBuild_4 <- function(this, rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Layer: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", layerInterface))), this, "attemptBuild")
        geographicMapCellPositionArea <- JR.get(layerInterface, "geographicMapCellPositionAreaBase")
        occupyList <- JR.send(geographicMapCellPositionArea, "jm_getOccupyingGeographicMapCellPositionList_0")
        if (!JR.send(this, "jm_isBuildAttemptValid_2", rtsPlayerLayerInterface, layerInterface)) {
            return(FALSE)
        }
        geographicMapCellType <- NULL
        {
            index <- JR.i32(JR.send(occupyList, "jm_size_0") - 1)
            while (index >= 0) {
            geographicMapCompositeInterface <- layerManager
            geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
            geographicMapCellType <- JR.send(geographicMapInterface, "jm_getCellTypeAt_1", JR.send(occupyList, "jm_get_1", index))
            raceTrackGeographicMapCellTypeFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellTypeFactory_0")
            if (JR.send(raceTrackGeographicMapCellTypeFactory, "jm_isPath_1", geographicMapCellType)) {
                JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
                if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                    JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$roadCollisionGameNotificationEvent)
                }
                return(FALSE)
            }
                index <- JR.i32(index - 1)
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
            JR.send(this, "jm_add_3", rtsPlayerLayerInterface, layerManager, layerInterface)
            return(TRUE)
        } else {
            JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
            if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$noMoneyGameNotificationEvent)
            }
            return(FALSE)
        }
}
JR.defineMethod(BuildingRTSFormInput.jclass, "jm_attemptBuild_4", BuildingRTSFormInput.jvm_attemptBuild_4)

BuildingRTSFormInput.jvm_isBuildAttemptValid_2 <- function(this, rtsPlayerLayerInterface, layerInterface) {
        geographicMapCellPositionArea <- JR.get(layerInterface, "geographicMapCellPositionAreaBase")
        occupyList <- JR.send(geographicMapCellPositionArea, "jm_getOccupyingGeographicMapCellPositionList_0")
        if (JR.send(this$dropCellPositionHistory, "jm_anyCellPositionWithDrop_1", occupyList)) {
            JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
            if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$buildingCollisionGameNotificationEvent)
            }
            return(FALSE)
        }
        if (this$isUnitProducer && JR.send(this$dropCellPositionHistory, "jm_anyCellPositionWithDrop_1", JR.send(geographicMapCellPositionArea, "jm_getSurroundingGeographicMapCellPositionList_0"))) {
            JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
            if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$structureToCloseCollisionGameNotificationEvent)
            }
            return(FALSE)
        } else {
            if (JR.send(this, "jm_isSurroundingCellsOffMap_1", layerInterface)) {
                JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
                if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                    JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$mapEdgeGameNotificationEvent)
                }
                return(FALSE)
            }
        }
        return(TRUE)
}
JR.defineMethod(BuildingRTSFormInput.jclass, "jm_isBuildAttemptValid_2", BuildingRTSFormInput.jvm_isBuildAttemptValid_2)

BuildingRTSFormInput.jvm_add_3 <- function(this, rtsPlayerLayerInterface, layerManager, layerInterface) {
        geographicMapCellPositionArea <- JR.get(layerInterface, "geographicMapCellPositionAreaBase")
        occupyList <- JR.send(geographicMapCellPositionArea, "jm_getOccupyingGeographicMapCellPositionList_0")
        JR.send(this$dropCellPositionHistory, "jm_addAll_2", occupyList, layerInterface)
        rtsPlayerGameInput <- JR.send(rtsPlayerLayerInterface, "jm_getPlayerGameInput_0")
        JR.send(rtsPlayerGameInput, "jm_setSelectedRTSLayer_2", layerInterface, JR.send(this, "jm_getSelectedGeographicCellPosition_0"))
        JR.send(layerManager, "jm_append_1", layerInterface)
        JR.send(rtsPlayerLayerInterface, "jm_add_1", BuildingSound.jm_getInstance_0())
        if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
            JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$buildingGameNotificationEvent)
        }
}
JR.defineMethod(BuildingRTSFormInput.jclass, "jm_add_3", BuildingRTSFormInput.jvm_add_3)

BuildingRTSFormInput.jvm_isSurroundingCellsOffMap_1 <- function(this, layerInterface) {
        geographicMapCellPositionArea <- JR.get(layerInterface, "geographicMapCellPositionAreaBase")
        occupyList <- JR.send(geographicMapCellPositionArea, "jm_getOccupyingGeographicMapCellPositionList_0")
        surroundList <- JR.send(geographicMapCellPositionArea, "jm_getSurroundingGeographicMapCellPositionList_0")
        occupySize <- JR.send(occupyList, "jm_size_0")
        surroundSize <- JR.send(surroundList, "jm_size_0")
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "occupySize: ")
        JR.send(stringBuffer, "jm_appendint_1", occupySize)
        JR.send(stringBuffer, "jm_append_1", " surroundSize: ")
        JR.send(stringBuffer, "jm_appendint_1", surroundSize)
        JR.send(stringBuffer, "jm_append_1", " surroundList: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", surroundList))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "isSurroundingCellsOffMap")
        isSurroundOffMap <- FALSE
        if (occupySize == 1 && surroundSize != 8) {
            isSurroundOffMap <- TRUE
        } else if (occupySize == 4 && surroundSize != 12) {
            isSurroundOffMap <- TRUE
        }
        if (occupySize == 0 || isSurroundOffMap) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(BuildingRTSFormInput.jclass, "jm_isSurroundingCellsOffMap_1", BuildingRTSFormInput.jvm_isSurroundingCellsOffMap_1)



