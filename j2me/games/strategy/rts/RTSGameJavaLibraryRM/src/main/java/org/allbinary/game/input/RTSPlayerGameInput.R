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

RTSPlayerGameInput.jclass <- JR.newClass("RTSPlayerGameInput", function() PlayerGameInput.jclass, function() list(),
    list(inputProcessorArray = NULL, removeInputProcessorArray = NULL, inputList = NULL, isSingleKeyProcessing = FALSE, gameCanvas = NULL, motionGestureInputList = NULL, scrollPlayerGameInput = NULL, selectedRTSLayerPlayerGameInput = NULL, towerInfoPaintable = NULL, rtsPlayerLayerInterface = NULL, layerPositionFinderInterface = NULL, selectedRtsFormInput = NULL), FALSE)
RTSPlayerGameInput.jclinitDone <- FALSE
RTSPlayerGameInput.jclinit <- function() {
    if (!RTSPlayerGameInput.jclinitDone) {
        RTSPlayerGameInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSPlayerGameInput.jfields <- function(this) {
    this$inputProcessorArray <- JR.newArray(NULL, JR.get(InputFactory.jm_getInstance_0(), "MAX"))
    this$removeInputProcessorArray <- JR.newArray(NULL, JR.get(InputFactory.jm_getInstance_0(), "MAX"))
    invisible(NULL)
    this$isSingleKeyProcessing <- JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "SINGLE_KEY_REPEAT_PRESS")) || JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(InputFeatureFactory.jm_getInstance_0(), "SINGLE_KEY_PRESS"))
    invisible(NULL)
    this$motionGestureInputList <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$selectedRtsFormInput <- NullRTSFormInputFactory.jm_getInstance_0()
    invisible(NULL)
}

RTSPlayerGameInput.jinit_7 <- function(this, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface) {
        PlayerGameInput.jinit_3(this, inputList, BasicArrayListD.jnew_0(), playerInputId)
        RTSPlayerGameInput.jfields(this)
        JR.send(this, "jm_initInputProcessors_0")
        this$gameCanvas <- gameCanvas
        this$inputList <- inputList
        this$towerInfoPaintable <- towerInfoPaintable
        this$rtsPlayerLayerInterface <- rtsPlayerLayerInterface
        this$selectedRTSLayerPlayerGameInput <- SelectedRTSLayersPlayerGameInput.jnew_5(JR.send(this, "jm_getRTSLayerInfoPaintable_0"), JR.send(this, "jm_getRtsPlayerLayerInterface_0"), this$inputList, playerInputId, selectRTSLayerVisitorFactoryInterface)
        if (!JR.same(this$rtsPlayerLayerInterface, NullRTSLayer.jstatic_NULL_RTS_LAYER())) {
            JR.send(this, "jm_setSelectedRtsFormInput_1", JR.send(this$rtsPlayerLayerInterface, "jm_getRTSFormInput_0"))
        }
        geographicMapCompositeInterface <- JR.send(this$gameCanvas, "jm_getLayerManager_0")
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        this$scrollPlayerGameInput <- ScrollMapPlayerGameInput.jnew_3(geographicMapInterface, this$inputList, playerInputId)
        this$layerPositionFinderInterface <- layerPositionFinderInterface
    invisible(this)
}
RTSPlayerGameInput.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(RTSPlayerGameInput.jclass); RTSPlayerGameInput.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

RTSPlayerGameInput.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.send(this$selectedRTSLayerPlayerGameInput, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
        if (!JR.same(this$selectedRtsFormInput, NullRTSFormInputFactory.jm_getInstance_0())) {
            JR.send(this$selectedRtsFormInput, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
        }
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_setAllBinaryGameLayerManager_1", RTSPlayerGameInput.jvm_setAllBinaryGameLayerManager_1)

RTSPlayerGameInput.jvm_onDisplayChangeEvent_1 <- function(this, displayChangeEvent) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "onDisplayChangeEvent")
            JR.send(JR.send(this, "jm_getRTSLayerInfoPaintable_0"), "jm_update_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "onDisplayChangeEvent", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_onDisplayChangeEvent_1", RTSPlayerGameInput.jvm_onDisplayChangeEvent_1)

RTSPlayerGameInput.jvm_left_0 <- function(this) {
        JR.send(JR.send(this$rtsPlayerLayerInterface, "jm_getCurrentScrollSelectionForm_0"), "jm_processInputKey_1", Canvas.jstatic_LEFT())
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_left_0", RTSPlayerGameInput.jvm_left_0)

RTSPlayerGameInput.jvm_right_0 <- function(this) {
        JR.send(JR.send(this$rtsPlayerLayerInterface, "jm_getCurrentScrollSelectionForm_0"), "jm_processInputKey_1", Canvas.jstatic_RIGHT())
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_right_0", RTSPlayerGameInput.jvm_right_0)

RTSPlayerGameInput.jvm_initInputProcessors_0 <- function(this) {
        JR.aset(this$inputProcessorArray, Canvas.jstatic_LEFT(), RTSPlayerLeftGameInputProcessor.jnew_1(this))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_KEY_NUM0(), JR.aget(this$inputProcessorArray, Canvas.jstatic_LEFT()))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_RIGHT(), RTSPlayerRightGameInputProcessor.jnew_1(this))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_KEY_POUND(), JR.aget(this$inputProcessorArray, Canvas.jstatic_RIGHT()))
        JR.aset(this$removeInputProcessorArray, Canvas.jstatic_KEY_NUM1(), RTSPlayerFireGameInputProcessor.jnew_1(this))
        JR.aset(this$removeInputProcessorArray, Canvas.jstatic_KEY_NUM3(), JR.aget(this$removeInputProcessorArray, Canvas.jstatic_KEY_NUM1()))
        JR.aset(this$removeInputProcessorArray, Canvas.jstatic_KEY_NUM3(), JR.aget(this$removeInputProcessorArray, Canvas.jstatic_KEY_NUM1()))
        JR.aset(this$removeInputProcessorArray, Canvas.jstatic_LEFT(), JR.aget(this$removeInputProcessorArray, Canvas.jstatic_KEY_NUM1()))
        JR.aset(this$removeInputProcessorArray, Canvas.jstatic_RIGHT(), JR.aget(this$removeInputProcessorArray, Canvas.jstatic_KEY_NUM1()))
        JR.aset(this$removeInputProcessorArray, Canvas.jstatic_KEY_NUM0(), JR.aget(this$removeInputProcessorArray, Canvas.jstatic_KEY_NUM1()))
        JR.aset(this$removeInputProcessorArray, Canvas.jstatic_KEY_POUND(), JR.aget(this$removeInputProcessorArray, Canvas.jstatic_KEY_NUM1()))
        GameInputProcessorUtil.jm_init_1(this$inputProcessorArray)
        GameInputProcessorUtil.jm_init_1(this$removeInputProcessorArray)
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_initInputProcessors_0", RTSPlayerGameInput.jvm_initInputProcessors_0)

RTSPlayerGameInput.jvm_processInput_1 <- function(this, layerManager) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_processMotionInput_1", layerManager)
            size <- JR.send(this$inputList, "jm_size_0")
            key <- 0
            {
                index <- 0
                while (index < size) {
                gameKeyEvent <- JR.send(this$inputList, "jm_get_1", index)
                key <- JR.send(gameKeyEvent, "jm_getKey_0")
                JR.send(JR.send(this, "jm_getScrollPlayerGameInput_0"), "jm_processInputKey_1", key)
                JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_processInputKey_1", key)
                JR.send(JR.aget(this$inputProcessorArray, key), "jm_processEvent_2", layerManager, gameKeyEvent)
                JR.send(JR.aget(this$removeInputProcessorArray, key), "jm_processEvent_2", layerManager, gameKeyEvent)
                    index <- JR.i32(index + 1)
                }
            }
            if (JR.send(this, "jm_isIsSingleKeyProcessing_0")) {
                JR.send(this, "jm_clear_0")
            } else {
                JR.send(this, "jm_update_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$gameInputStrings, "PROCESS_INPUT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_processInput_1", RTSPlayerGameInput.jvm_processInput_1)

RTSPlayerGameInput.jvm_processMotionInput_1 <- function(this, layerManager) {
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_processMotionInput_1", RTSPlayerGameInput.jvm_processMotionInput_1)

RTSPlayerGameInput.jvm_select_1 <- function(this, motionGestureEvent) {
        point <- JR.send(motionGestureEvent, "jm_getCurrentPoint_0")
        geographicMapCompositeInterface <- JR.send(this$gameCanvas, "jm_getLayerManager_0")
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        allBinaryTiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        x <- JR.i32(JR.send(point, "jm_getX_0") + JR.send(allBinaryTiledLayer, "jm_getXP_0"))
        y <- JR.i32(JR.send(point, "jm_getY_0") + JR.send(allBinaryTiledLayer, "jm_getYP_0"))
        geographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXYNoThrow_2", x, y)
        if (!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            JR.send(SecondaryPlayerQueueFactory.jm_getInstance_0(), "jm_add_1", SelectSound.jm_getInstance_0())
            layer <- JR.send(this$layerPositionFinderInterface, "jm_getLayerInterface_1", geographicMapCellPosition)
            if (JR.same(layer, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())) {
                layer <- CollidableDestroyableDamageableLayer.jm_getNullInstance_0()
            } else {
                geographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXY_2", JR.send(layer, "jm_getXP_0"), JR.send(layer, "jm_getYP_0"))
            }
            foundRTSLayer <- layer
            JR.send(this, "jm_setSelectedRTSLayer_2", foundRTSLayer, geographicMapCellPosition)
        } else {
            commonLabels <- CommonLabels.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Off Of Map -"), "jm_append_1", JR.get(commonLabels, "WIDTH_LABEL")), "jm_appendint_1", JR.send(allBinaryTiledLayer, "jm_getWidth_0")), "jm_append_1", JR.get(commonLabels, "HEIGHT_LABEL")), "jm_appendint_1", JR.send(allBinaryTiledLayer, "jm_getHeight_0"))), this, "select")
        }
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_select_1", RTSPlayerGameInput.jvm_select_1)

RTSPlayerGameInput.jvm_setSelectedRTSLayer_2 <- function(this, rtsLayer, geographicMapCellPosition) {
        JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_setSelectedRTSLayer_1", rtsLayer)
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_setSelectedRTSLayer_2", RTSPlayerGameInput.jvm_setSelectedRTSLayer_2)

RTSPlayerGameInput.jvm_paint_1 <- function(this, graphics) {
        geographicMapCellPosition <- JR.send(JR.send(this, "jm_getSelectedRtsFormInput_0"), "jm_getSelectedGeographicCellPosition_0")
        geographicMapCompositeInterface <- JR.send(this$gameCanvas, "jm_getLayerManager_0")
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        allBinaryTiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        JR.send(graphics, "jm_setColor_1", JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "GREEN"), "jm_intValue_0"))
        list <- JR.send(JR.send(this, "jm_getSelectedBuildingPlayerGameInput_0"), "jm_getPaintSelectedRTSLayersList_0")
        width <- 0
        height <- 0
        if (JR.send(list, "jm_size_0") > 0) {
            {
                index <- JR.i32(JR.send(list, "jm_size_0") - 1)
                while (index >= 0) {
                rtsLayer <- JR.send(list, "jm_get_1", index)
                width <- JR.send(rtsLayer, "jm_getWidth_0")
                height <- JR.send(rtsLayer, "jm_getHeight_0")
                JR.send(graphics, "jm_drawRect_4", JR.i32(JR.send(rtsLayer, "jm_getXP_0") - JR.send(allBinaryTiledLayer, "jm_getXP_0")), JR.i32(JR.send(rtsLayer, "jm_getYP_0") - JR.send(allBinaryTiledLayer, "jm_getYP_0")), width, height)
                    index <- JR.i32(index - 1)
                }
            }
        } else if (!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            point <- JR.send(geographicMapCellPosition, "jm_getPoint_0")
            width <- JR.send(allBinaryTiledLayer, "jm_getCellWidth_0")
            height <- JR.send(allBinaryTiledLayer, "jm_getCellHeight_0")
            JR.send(graphics, "jm_drawRect_4", JR.i32(JR.send(point, "jm_getX_0") - JR.send(allBinaryTiledLayer, "jm_getXP_0")), JR.i32(JR.send(point, "jm_getY_0") - JR.send(allBinaryTiledLayer, "jm_getYP_0")), width, height)
        }
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_paint_1", RTSPlayerGameInput.jvm_paint_1)

RTSPlayerGameInput.jvm_updatePaintable_0 <- function(this) {
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_updatePaintable_0", RTSPlayerGameInput.jvm_updatePaintable_0)

RTSPlayerGameInput.jvm_getSelectedBuildingPlayerGameInput_0 <- function(this) {
        return(this$selectedRTSLayerPlayerGameInput)
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_getSelectedBuildingPlayerGameInput_0", RTSPlayerGameInput.jvm_getSelectedBuildingPlayerGameInput_0)

RTSPlayerGameInput.jvm_getSelectedRtsFormInput_0 <- function(this) {
        return(this$selectedRtsFormInput)
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_getSelectedRtsFormInput_0", RTSPlayerGameInput.jvm_getSelectedRtsFormInput_0)

RTSPlayerGameInput.jvm_setSelectedRtsFormInput_1 <- function(this, selectedRtsFormInput) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "RTSFormInput: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", selectedRtsFormInput))), this, "setSelectedRtsFormInput")
        this$selectedRtsFormInput <- selectedRtsFormInput
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_setSelectedRtsFormInput_1", RTSPlayerGameInput.jvm_setSelectedRtsFormInput_1)

RTSPlayerGameInput.jvm_getRtsPlayerLayerInterface_0 <- function(this) {
        return(this$rtsPlayerLayerInterface)
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_getRtsPlayerLayerInterface_0", RTSPlayerGameInput.jvm_getRtsPlayerLayerInterface_0)

RTSPlayerGameInput.jvm_getRTSLayerInfoPaintable_0 <- function(this) {
        return(this$towerInfoPaintable)
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_getRTSLayerInfoPaintable_0", RTSPlayerGameInput.jvm_getRTSLayerInfoPaintable_0)

RTSPlayerGameInput.jvm_getMotionGestureInputList_0 <- function(this) {
        return(this$motionGestureInputList)
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_getMotionGestureInputList_0", RTSPlayerGameInput.jvm_getMotionGestureInputList_0)

RTSPlayerGameInput.jvm_getGameCanvas_0 <- function(this) {
        return(this$gameCanvas)
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_getGameCanvas_0", RTSPlayerGameInput.jvm_getGameCanvas_0)

RTSPlayerGameInput.jvm_isIsSingleKeyProcessing_0 <- function(this) {
        return(this$isSingleKeyProcessing)
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_isIsSingleKeyProcessing_0", RTSPlayerGameInput.jvm_isIsSingleKeyProcessing_0)

RTSPlayerGameInput.jvm_getScrollPlayerGameInput_0 <- function(this) {
        return(this$scrollPlayerGameInput)
}
JR.defineMethod(RTSPlayerGameInput.jclass, "jm_getScrollPlayerGameInput_0", RTSPlayerGameInput.jvm_getScrollPlayerGameInput_0)



