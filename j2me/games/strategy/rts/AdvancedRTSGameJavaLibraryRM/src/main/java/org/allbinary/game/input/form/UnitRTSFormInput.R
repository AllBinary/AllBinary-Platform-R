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

UnitRTSFormInput.jclass <- JR.newClass("UnitRTSFormInput", function() RTSFormInput.jclass, function() list(),
    list(noMoneyGameNotificationEvent = NULL, newUnitGameNotificationEvent = NULL), FALSE)
UnitRTSFormInput.jcell_DECAL_ID <- NULL
UnitRTSFormInput.jclinitDone <- FALSE
UnitRTSFormInput.jclinit <- function() {
    if (!UnitRTSFormInput.jclinitDone) {
        UnitRTSFormInput.jclinitDone <<- TRUE
        UnitRTSFormInput.jcell_DECAL_ID <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 23)
    }
    invisible(NULL)
}
UnitRTSFormInput.jstatic_DECAL_ID <- function() { UnitRTSFormInput.jclinit(); UnitRTSFormInput.jcell_DECAL_ID }
UnitRTSFormInput.jsetstatic_DECAL_ID <- function(jvalue) { UnitRTSFormInput.jclinit(); UnitRTSFormInput.jcell_DECAL_ID <<- jvalue; invisible(jvalue) }

UnitRTSFormInput.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UnitRTSFormInput.jinit_1 <- function(this, groupInterface) {
        RTSFormInput.jinit_1(this, groupInterface)
        UnitRTSFormInput.jfields(this)
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        basicColorFactory <- BasicColorFactory.jm_getInstance_0()
        this$noMoneyGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "NO_MONEY"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "WHITE"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        this$newUnitGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "NEW_UNIT"), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 2), JR.get(basicColorFactory, "WHITE"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        JR.send(JR.send(this, "jm_getHashtable_0"), "jm_put_2", WorkWaypoint.jstatic_ID(), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 50))
    invisible(this)
}
UnitRTSFormInput.jnew_1 <- function(jp1) { this <- JR.newObject(UnitRTSFormInput.jclass); UnitRTSFormInput.jinit_1(this, jp1); this }

UnitRTSFormInput.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.sendSuper(UnitRTSFormInput.jclass, this, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
        geographicMapCompositeInterface <- allBinaryGameLayerManager
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        JR.send(this$noMoneyGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
        JR.send(this$newUnitGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
}
JR.defineMethod(UnitRTSFormInput.jclass, "jm_setAllBinaryGameLayerManager_1", UnitRTSFormInput.jvm_setAllBinaryGameLayerManager_1)

UnitRTSFormInput.jvm_processGameSpecific_5 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex) {
        JR.sendSuper(UnitRTSFormInput.jclass, this, "jm_process_1", layerManager)
        associatedRtsLayer2 <- associatedRtsLayer
        geographicMapCellPositionArea <- JR.get(associatedRtsLayer2, "geographicMapCellPositionAreaBase")
        geographicMapCellPosition <- JR.send(geographicMapCellPositionArea, "jm_getNextSurroundingGeographicMapCellPosition_0")
        JR.send(JR.send(this, "jm_getHashtable_0"), "jm_put_2", Layer.jstatic_ID(), associatedRtsLayer)
        JR.send(JR.send(this, "jm_getHashtable_0"), "jm_put_2", UnitRTSFormInput.jstatic_DECAL_ID(), JR.send((rtsPlayerLayerInterface), "jm_getDecalBasicColor_0"))
        if (JR.same(JR.aget(this$newUnconstructedRTSLayerInterfaceArray, itemIndex), CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            JR.aset(this$newUnconstructedRTSLayerInterfaceArray, itemIndex, JR.send(this, "jm_getInstance_3", layerManager, item, geographicMapCellPosition))
        } else {
            selectedCellPoint <- JR.send(geographicMapCellPosition, "jm_getPoint_0")
            positionedLayer <- JR.aget(this$newUnconstructedRTSLayerInterfaceArray, itemIndex)
            JR.send(positionedLayer, "jm_setPosition_3", JR.send(selectedCellPoint, "jm_getX_0"), JR.send(selectedCellPoint, "jm_getY_0"), JR.send(positionedLayer, "jm_getZP_0"))
            geographicMapCompositeInterface <- JR.get(positionedLayer, "allBinaryGameLayerManagerP")
            geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
            JR.send(JR.get(positionedLayer, "geographicMapCellPositionAreaBase"), "jm_update_1", geographicMapInterface)
        }
        cellPoint <- JR.send(geographicMapCellPosition, "jm_getMidPoint_0")
        rtsLayer <- JR.aget(this$newUnconstructedRTSLayerInterfaceArray, itemIndex)
        JR.send(rtsLayer, "jm_setPosition_3", JR.i32(JR.send(cellPoint, "jm_getX_0") - JR.send(rtsLayer, "jm_getHalfWidth_0")), JR.i32(JR.send(cellPoint, "jm_getY_0") - JR.send(rtsLayer, "jm_getHalfHeight_0")), JR.send(rtsLayer, "jm_getZP_0"))
        JR.send(this, "jm_attemptBuild_5", associatedRtsLayer2, rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex)
}
JR.defineMethod(UnitRTSFormInput.jclass, "jm_processGameSpecific_5", UnitRTSFormInput.jvm_processGameSpecific_5)

UnitRTSFormInput.jvm_attemptBuild_5 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex) {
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
            JR.send(rtsPlayerLayerInterface, "jm_add_1", BuildingSound.jm_getInstance_0())
            JR.send(capital, "jm_removeMoney_1", cost)
            JR.send(AssignWaypointsUtil.jm_getInstance_0(), "jm_set_2", layerInterface, associatedRtsLayer)
            JR.send(layerManager, "jm_appendAt_2", layerInterface, PlayersSingletonFactory.jstatic_total())
            advancedRTSPlayerLayerInterface <- rtsPlayerLayerInterface
            advancedPlayerOwnedRTSLayers <- JR.send(advancedRTSPlayerLayerInterface, "jm_getAdvancedPlayerOwnedRTSLayers_0")
            JR.send(advancedPlayerOwnedRTSLayers, "jm_addUnit_1", layerInterface)
            if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$newUnitGameNotificationEvent)
            }
        } else {
            JR.send(rtsPlayerLayerInterface, "jm_add_1", ErrorSound.jm_getInstance_0())
            if (!JR.send(rtsPlayerLayerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
                JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$noMoneyGameNotificationEvent)
            }
        }
}
JR.defineMethod(UnitRTSFormInput.jclass, "jm_attemptBuild_5", UnitRTSFormInput.jvm_attemptBuild_5)



