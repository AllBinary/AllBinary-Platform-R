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
# package org.allbinary.game.input

HumanRTSPlayerGameInput.jclass <- JR.newClass("HumanRTSPlayerGameInput", function() RTSPlayerGameInput.jclass, function() list(BaseMotionGestureEventListener.jclass),
    list(isDragging = FALSE, gameStateFactory = NULL, rectangleCollisionUtil = NULL, touchMotionGestureFactory = NULL, PRESSED = NULL, RELEASED = NULL, touchButtonsBuilderFactory = NULL, notYoursGameNotificationEvent = NULL, selectedRtsLayer = NULL, startPoint = NULL, endPoint = NULL, POSSIBLE = NULL, AT = NULL, METHOD = NULL, ADDING = NULL, SPACE = NULL, multiSelectPaintable = NULL), FALSE)
HumanRTSPlayerGameInput.jclinitDone <- FALSE
HumanRTSPlayerGameInput.jclinit <- function() {
    if (!HumanRTSPlayerGameInput.jclinitDone) {
        HumanRTSPlayerGameInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HumanRTSPlayerGameInput.jfields <- function(this) {
    this$isDragging <- FALSE
    this$gameStateFactory <- GameStateFactory.jm_getInstance_0()
    this$rectangleCollisionUtil <- RectangleCollisionUtil.jm_getInstance_0()
    this$touchMotionGestureFactory <- TouchMotionGestureFactory.jm_getInstance_0()
    this$PRESSED <- JR.get(this$touchMotionGestureFactory, "PRESSED")
    this$RELEASED <- JR.get(this$touchMotionGestureFactory, "RELEASED")
    invisible(NULL)
    invisible(NULL)
    this$selectedRtsLayer <- CollidableDestroyableDamageableLayer.jm_getNullInstance_0()
    this$startPoint <- JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")
    this$endPoint <- JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")
    this$POSSIBLE <- "Possible: "
    this$AT <- "At: "
    this$METHOD <- "makeSelection"
    this$ADDING <- "Adding: "
    this$SPACE <- JR.get(CommonSeps.jm_getInstance_0(), "SPACE")
    this$multiSelectPaintable <- MultiSelectPaintable.jnew_0()
    invisible(NULL)
}

HumanRTSPlayerGameInput.jinit_8 <- function(this, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory) {
        RTSPlayerGameInput.jinit_7(this, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
        HumanRTSPlayerGameInput.jfields(this)
        this$touchButtonsBuilderFactory <- touchButtonsBuilderFactory
        basicColorFactory <- BasicColorFactory.jm_getInstance_0()
        this$notYoursGameNotificationEvent <- GameNotificationEvent.jnew_5(this, JR.get(RTSGameStrings.jm_getInstance_0(), "NOT_YOURS"), JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 2), JR.get(basicColorFactory, "PINK"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
        JR.send(BasicMotionGesturesHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
    invisible(this)
}
HumanRTSPlayerGameInput.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(HumanRTSPlayerGameInput.jclass); HumanRTSPlayerGameInput.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }

HumanRTSPlayerGameInput.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        geographicMapCompositeInterface <- allBinaryGameLayerManager
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        JR.send(this$notYoursGameNotificationEvent, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_setAllBinaryGameLayerManager_1", HumanRTSPlayerGameInput.jvm_setAllBinaryGameLayerManager_1)

HumanRTSPlayerGameInput.jvm_processDraggingMotionInput_1 <- function(this, layerManager) {
        motionGestureEvent <- JR.send(JR.send(this, "jm_getMotionGestureInputList_0"), "jm_get_1", JR.i32(JR.send(JR.send(this, "jm_getMotionGestureInputList_0"), "jm_size_0") - 1))
        motionGestureInput <- JR.send(motionGestureEvent, "jm_getMotionGesture_0")
        rtsFormInput <- JR.send(this, "jm_getSelectedRtsFormInput_0")
        if (JR.same(motionGestureInput, this$PRESSED)) {
            point <- JR.send(motionGestureEvent, "jm_getCurrentPoint_0")
            if (JR.send(JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_getCurrentScrollSelectionForm_0"), "jm_isInForm_1", point)) {
                this$isDragging <- JR.send(rtsFormInput, "jm_processSticky_4", JR.send(this, "jm_getSelectedRtsLayer_0"), JR.send(this, "jm_getRtsPlayerLayerInterface_0"), layerManager, point)
            }
        } else if (JR.same(motionGestureInput, this$RELEASED)) {
            point <- JR.send(motionGestureEvent, "jm_getCurrentPoint_0")
            if (JR.send(JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_getCurrentScrollSelectionForm_0"), "jm_isInForm_1", point)) {
                JR.send(rtsFormInput, "jm_processAtPoint_4", JR.send(this, "jm_getSelectedRtsLayer_0"), JR.send(this, "jm_getRtsPlayerLayerInterface_0"), layerManager, point)
            } else if (JR.send(rtsFormInput, "jm_isStickyItemSelected_0")) {
                previousRtsFormInput <- rtsFormInput
                JR.send(this, "jm_select_1", motionGestureEvent)
                JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_selectAllPreselected_0")
                JR.send(previousRtsFormInput, "jm_processAtPoint_4", JR.send(this, "jm_getSelectedRtsLayer_0"), JR.send(this, "jm_getRtsPlayerLayerInterface_0"), layerManager, point)
                JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_deselectAllPreselected_0")
            } else {
                JR.send(this, "jm_select_1", motionGestureEvent)
            }
            JR.send(rtsFormInput, "jm_setStickyItemSelected_1", FALSE)
            JR.send(rtsFormInput, "jm_setSelectedStickyItem_1", ABCustomItem.jm_getNullInstance_0())
            JR.send(rtsFormInput, "jm_setSelectedStickyItemIndex_1", JR.i32(-1))
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_processDraggingMotionInput_1", HumanRTSPlayerGameInput.jvm_processDraggingMotionInput_1)

HumanRTSPlayerGameInput.jvm_makeSelection_0 <- function(this) {
        rtsLayerList <- JR.get(JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_getPlayerOwnedRTSLayers_0"), "rtsLayerList")
        rectX1 <- JR.send(this$startPoint, "jm_getX_0")
        rectY1 <- JR.send(this$startPoint, "jm_getY_0")
        rectX2 <- JR.send(this$endPoint, "jm_getX_0")
        rectY2 <- JR.send(this$endPoint, "jm_getY_0")
        if (rectX1 > rectX2) {
            rectX2 <- rectX1
            rectX1 <- JR.send(this$endPoint, "jm_getX_0")
        }
        if (rectY1 > rectY2) {
            rectY2 <- rectY1
            rectY1 <- JR.send(this$endPoint, "jm_getY_0")
        }
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", this$AT)
        JR.send(stringBuffer, "jm_appendint_1", rectX1)
        JR.send(stringBuffer, "jm_append_1", this$SPACE)
        JR.send(stringBuffer, "jm_appendint_1", rectY1)
        JR.send(stringBuffer, "jm_append_1", this$SPACE)
        JR.send(stringBuffer, "jm_appendint_1", rectX2)
        JR.send(stringBuffer, "jm_append_1", this$SPACE)
        JR.send(stringBuffer, "jm_appendint_1", rectY2)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD)
        rtsLayer <- NULL
        {
            index <- JR.i32(JR.send(rtsLayerList, "jm_size_0") - 1)
            while (index >= 0) {
            rtsLayer <- JR.send(rtsLayerList, "jm_get_1", index)
            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
            viewPosition <- JR.send(rtsLayer, "jm_getViewPosition_0")
            JR.send(stringBuffer, "jm_append_1", this$POSSIBLE)
            JR.send(stringBuffer, "jm_append_1", JR.send(rtsLayer, "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", this$SPACE)
            JR.send(stringBuffer, "jm_append_1", this$AT)
            JR.send(stringBuffer, "jm_appendint_1", (JR.i32(JR.send(viewPosition, "jm_getX_0") + JR.send(rtsLayer, "jm_getHalfWidth_0"))))
            JR.send(stringBuffer, "jm_append_1", this$SPACE)
            JR.send(stringBuffer, "jm_appendint_1", (JR.i32(JR.send(viewPosition, "jm_getY_0") + JR.send(rtsLayer, "jm_getHalfHeight_0"))))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD)
            if (JR.send(this$rectangleCollisionUtil, "jm_isInside_6", rectX1, rectY1, rectX2, rectY2, JR.i32(JR.send(viewPosition, "jm_getX_0") + JR.send(rtsLayer, "jm_getHalfWidth_0")), JR.i32(JR.send(viewPosition, "jm_getY_0") + JR.send(rtsLayer, "jm_getHalfHeight_0")))) {
                JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$ADDING), "jm_append_1", JR.send(rtsLayer, "jm_getName_0"))), this, this$METHOD)
                JR.send(rtsLayer, "jm_select_0")
                JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_addSelectedRTSLayer_1", rtsLayer)
            }
                index <- JR.i32(index - 1)
            }
        }
        gameLayer <- JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_getLastSelectedRtsLayer_0")
        if (!JR.same(gameLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            lastRTSLayer <- gameLayer
            if (!JR.same(JR.send(lastRTSLayer, "jm_getScrollSelectionForm_0"), ScrollSelectionForm.jm_getNullScrollSelectionForm_0())) {
                JR.send(this, "jm_updateForm_2", JR.send(lastRTSLayer, "jm_getScrollSelectionForm_0"), JR.send(lastRTSLayer, "jm_getRTSFormInput_0"))
                JR.send(this, "jm_setSelectedRtsLayer_1", lastRTSLayer)
            }
        }
        JR.send(this, "jm_updatePaintable_0")
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_makeSelection_0", HumanRTSPlayerGameInput.jvm_makeSelection_0)

HumanRTSPlayerGameInput.jvm_processSelectionBoxMotionInput_1 <- function(this, layerManager) {
        {
            index <- JR.i32(JR.send(JR.send(this, "jm_getMotionGestureInputList_0"), "jm_size_0") - 1)
            while (index >= 0) {
            motionGestureEvent <- JR.send(JR.send(this, "jm_getMotionGestureInputList_0"), "jm_get_1", index)
            motionGestureInput <- JR.send(motionGestureEvent, "jm_getMotionGesture_0")
            point <- JR.send(motionGestureEvent, "jm_getCurrentPoint_0")
            if (JR.same(motionGestureInput, JR.get(this$touchMotionGestureFactory, "PRESSED"))) {
                this$startPoint <- point
                this$endPoint <- point
            } else if (JR.same(motionGestureInput, JR.get(this$touchMotionGestureFactory, "RELEASED"))) {
                this$endPoint <- point
                JR.send(this, "jm_makeSelection_0")
                this$startPoint <- JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")
                this$endPoint <- JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")
            } else {
                this$endPoint <- point
            }
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_processSelectionBoxMotionInput_1", HumanRTSPlayerGameInput.jvm_processSelectionBoxMotionInput_1)

HumanRTSPlayerGameInput.jvm_processMotionInput_1 <- function(this, layerManager) {
        if (JR.send(JR.send(this, "jm_getMotionGestureInputList_0"), "jm_size_0") > 0) {
            endDrag <- JR.send(this, "jm_processDraggingMotionInput_1", layerManager)
            if (!this$isDragging) {
                JR.send(this, "jm_processSelectionBoxMotionInput_1", layerManager)
            }
            if (endDrag) {
                this$isDragging <- FALSE
            }
        }
        JR.send(JR.send(this, "jm_getMotionGestureInputList_0"), "jm_clear_0")
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_processMotionInput_1", HumanRTSPlayerGameInput.jvm_processMotionInput_1)

HumanRTSPlayerGameInput.jvm_setSelectedRtsFormInput_1 <- function(this, selectedRtsFormInput) {
        logUtil <- LogUtil.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", selectedRtsFormInput))), this, "setSelectedRtsFormInput")
        JR.sendSuper(HumanRTSPlayerGameInput.jclass, this, "jm_setSelectedRtsFormInput_1", selectedRtsFormInput)
        JR.send(this, "jm_setSelectedRtsLayer_1", CollidableDestroyableDamageableLayer.jm_getNullInstance_0())
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_setSelectedRtsFormInput_1", HumanRTSPlayerGameInput.jvm_setSelectedRtsFormInput_1)

HumanRTSPlayerGameInput.jvm_updateFormForLayer_1 <- function(this, rtsLayer) {
        scrollSelectionForm <- JR.send(rtsLayer, "jm_getScrollSelectionForm_0")
        if (!JR.same(scrollSelectionForm, ScrollSelectionForm.jm_getNullScrollSelectionForm_0()) && JR.same(JR.aget(JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_getGroupInterface_0"), 0), JR.aget(JR.send(rtsLayer, "jm_getGroupInterface_0"), 0))) {
            JR.send(this, "jm_updateForm_2", scrollSelectionForm, JR.send(rtsLayer, "jm_getRTSFormInput_0"))
            JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_setSelectedRTSLayer_1", CollidableDestroyableDamageableLayer.jm_getNullInstance_0())
            JR.send(this, "jm_setSelectedRtsLayer_1", rtsLayer)
        } else {
            JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_setCurrentScrollSelectionForm_1", JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_getBuildingScrollSelectionForm_0"))
            JR.send(this, "jm_setSelectedRtsFormInput_1", JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_getRTSFormInput_0"))
            JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_setSelectedRTSLayer_1", CollidableDestroyableDamageableLayer.jm_getNullInstance_0())
        }
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_updateFormForLayer_1", HumanRTSPlayerGameInput.jvm_updateFormForLayer_1)

HumanRTSPlayerGameInput.jvm_updateForm_2 <- function(this, scrollSelectionForm, rtfFormInput) {
        JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_setCurrentScrollSelectionForm_1", scrollSelectionForm)
        JR.send(this, "jm_setSelectedRtsFormInput_1", rtfFormInput)
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_updateForm_2", HumanRTSPlayerGameInput.jvm_updateForm_2)

HumanRTSPlayerGameInput.jvm_setSelectedRTSLayer_2 <- function(this, rtSLayer, geographicMapCellPosition) {
        if (!JR.same(rtSLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance_0()) && !JR.same(JR.aget(JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_getGroupInterface_0"), 0), JR.aget(JR.send(rtSLayer, "jm_getGroupInterface_0"), 0))) {
            JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_add_1", ErrorSound.jm_getInstance_0())
            JR.send(GameNotificationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$notYoursGameNotificationEvent)
            return(invisible(NULL))
        }
        gameCanvas <- JR.send(this, "jm_getGameCanvas_0")
        if (!JR.same(rtSLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_add_1", SelectBuildingSound.jm_getInstance_0())
            rtsLayer <- rtSLayer
            JR.send(rtsLayer, "jm_select_0")
            JR.send(this, "jm_updateFormForLayer_1", rtsLayer)
            if (JR.same(JR.send(gameCanvas, "jm_getGameState_0"), JR.get(this$gameStateFactory, "PLAYING_GAME_STATE"))) {
                if (JR.send(rtsLayer, "jm_isSelfUpgradeable_0")) {
                    JR.send(gameCanvas, "jm_updateCurrentTouchInputFactory_1", RTSTouchButtonsBuilder.jnew_0())
                } else {
                    JR.send(gameCanvas, "jm_updateCurrentTouchInputFactory_1", NoBuildingSelectedTouchButtonsBuilder.jnew_0())
                }
            } else {
                endLevelTouchButtonsBuilder <- EndLevelTouchButtonsBuilder.jnew_0()
                if (!is.null(this$touchButtonsBuilderFactory)) {
                    JR.send(endLevelTouchButtonsBuilder, "jm_add_1", JR.send(this$touchButtonsBuilderFactory, "jm_getInstance_0"))
                }
                JR.send(gameCanvas, "jm_updateCurrentTouchInputFactory_1", endLevelTouchButtonsBuilder)
            }
        } else {
            JR.send(this$logUtil, "jm_putF_3", "Set Player Default Form", this, "setSelectedRTSLayer")
            JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_setCurrentScrollSelectionForm_1", JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_getBuildingScrollSelectionForm_0"))
            JR.send(this, "jm_setSelectedRtsFormInput_1", JR.send(JR.send(this, "jm_getRtsPlayerLayerInterface_0"), "jm_getRTSFormInput_0"))
            JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_setSelectedRTSLayer_1", CollidableDestroyableDamageableLayer.jm_getNullInstance_0())
            if (JR.same(JR.send(gameCanvas, "jm_getGameState_0"), JR.get(this$gameStateFactory, "PLAYING_GAME_STATE"))) {
                JR.send(gameCanvas, "jm_updateCurrentTouchInputFactory_1", NoBuildingSelectedTouchButtonsBuilder.jnew_0())
            } else {
                endLevelNoBuildingSelectedTouchButtonsBuilder <- EndLevelNoBuildingSelectedTouchButtonsBuilder.jnew_0()
                if (!is.null(this$touchButtonsBuilderFactory)) {
                    JR.send(endLevelNoBuildingSelectedTouchButtonsBuilder, "jm_add_1", JR.send(this$touchButtonsBuilderFactory, "jm_getInstance_0"))
                }
                JR.send(gameCanvas, "jm_updateCurrentTouchInputFactory_1", endLevelNoBuildingSelectedTouchButtonsBuilder)
            }
        }
        JR.send(JR.send(this, "jm_getSelectedRtsFormInput_0"), "jm_setSelectedGeographicCellPosition_1", geographicMapCellPosition)
        JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_setSelectedRTSLayer_1", rtSLayer)
        JR.send(this, "jm_updatePaintable_0")
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_setSelectedRTSLayer_2", HumanRTSPlayerGameInput.jvm_setSelectedRTSLayer_2)

HumanRTSPlayerGameInput.jvm_updatePaintable_0 <- function(this) {
        list <- JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_getSelectedBasicArrayList_0")
        if (JR.send(list, "jm_size_0") > 1) {
            geographicMapCompositeInterface <- JR.send(this, "jm_getGameCanvas_0")
            geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
            JR.send(this$multiSelectPaintable, "jm_setBasicColorP_1", JR.send(geographicMapInterface, "jm_getForegroundBasicColor_0"))
            JR.send(this$multiSelectPaintable, "jm_update_1", list)
            JR.send(JR.send(this, "jm_getRTSLayerInfoPaintable_0"), "jm_updateRTSLayerInfoSelection_1", this$multiSelectPaintable)
        } else if (JR.send(list, "jm_size_0") == 1) {
            rtsLayer <- JR.send(list, "jm_get_1", 0)
            JR.send(JR.send(this, "jm_getRTSLayerInfoPaintable_0"), "jm_updateRTSLayerInfoSelection_1", JR.send(rtsLayer, "jm_createHudPaintable_0"))
        } else {
            JR.send(JR.send(this, "jm_getRTSLayerInfoPaintable_0"), "jm_updateRTSLayerInfoInit_1", NullInitUpdatePaintable.jm_getInstance_0())
        }
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_updatePaintable_0", HumanRTSPlayerGameInput.jvm_updatePaintable_0)

HumanRTSPlayerGameInput.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(HumanRTSPlayerGameInput.jclass, this, "jm_paint_1", graphics)
        if (!JR.same(this$startPoint, JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")) && !JR.same(this$endPoint, JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"))) {
            JR.send(graphics, "jm_setColor_1", JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "RED"), "jm_intValue_0"))
            rectX1 <- JR.send(this$startPoint, "jm_getX_0")
            rectY1 <- JR.send(this$startPoint, "jm_getY_0")
            rectX2 <- JR.send(this$endPoint, "jm_getX_0")
            rectY2 <- JR.send(this$endPoint, "jm_getY_0")
            if (rectX1 > rectX2) {
                rectX2 <- rectX1
                rectX1 <- JR.send(this$endPoint, "jm_getX_0")
            }
            if (rectY1 > rectY2) {
                rectY2 <- rectY1
                rectY1 <- JR.send(this$endPoint, "jm_getY_0")
            }
            JR.send(graphics, "jm_drawRect_4", rectX1, rectY1, JR.i32(rectX2 - rectX1), JR.i32(rectY2 - rectY1))
        }
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_paint_1", HumanRTSPlayerGameInput.jvm_paint_1)

HumanRTSPlayerGameInput.jvm_onMotionGestureEvent_1 <- function(this, motionGestureEvent) {
        JR.send(JR.send(this, "jm_getMotionGestureInputList_0"), "jm_add_1", motionGestureEvent)
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_onMotionGestureEvent_1", HumanRTSPlayerGameInput.jvm_onMotionGestureEvent_1)

HumanRTSPlayerGameInput.jvm_onScrolledMotionGestureEvent_1 <- function(this, motionGestureEvent) {
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_onScrolledMotionGestureEvent_1", HumanRTSPlayerGameInput.jvm_onScrolledMotionGestureEvent_1)

HumanRTSPlayerGameInput.jvm_getSelectedRtsLayer_0 <- function(this) {
        return(this$selectedRtsLayer)
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_getSelectedRtsLayer_0", HumanRTSPlayerGameInput.jvm_getSelectedRtsLayer_0)

HumanRTSPlayerGameInput.jvm_setSelectedRtsLayer_1 <- function(this, selectedRtsLayer) {
        this$selectedRtsLayer <- selectedRtsLayer
}
JR.defineMethod(HumanRTSPlayerGameInput.jclass, "jm_setSelectedRtsLayer_1", HumanRTSPlayerGameInput.jvm_setSelectedRtsLayer_1)



