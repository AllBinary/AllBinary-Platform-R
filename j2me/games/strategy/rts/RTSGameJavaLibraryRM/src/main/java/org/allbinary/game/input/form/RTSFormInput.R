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

RTSFormInput.jclass <- JR.newClass("RTSFormInput", function() JObject.jclass, function() list(),
    list(logUtil = NULL, groupCommonFactory = NULL, hashtable = NULL, newUnconstructedRTSLayerInterfaceArray = NULL, groupInterfaceArray = NULL, selectedGeographicCellPosition = NULL, stickyItemSelected = FALSE, selectedStickyItemIndex = 0, selectedStickyItem = NULL), FALSE)
RTSFormInput.jclinitDone <- FALSE
RTSFormInput.jclinit <- function() {
    if (!RTSFormInput.jclinitDone) {
        RTSFormInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSFormInput.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$groupCommonFactory <- GroupCommonFactory.jm_getInstance_0()
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    this$newUnconstructedRTSLayerInterfaceArray <- JR.newArray(NULL, 7)
    invisible(NULL)
    this$selectedGeographicCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    invisible(NULL)
    invisible(NULL)
    this$selectedStickyItem <- ABCustomItem.jm_getNullInstance_0()
    invisible(NULL)
}

RTSFormInput.jinit_1 <- function(this, groupInterfaceArray) {
    JObject.jinit_0(this)
    RTSFormInput.jfields(this)
        size <- JR.alength(this$newUnconstructedRTSLayerInterfaceArray)
        {
            index <- 0
            while (index < size) {
            JR.aset(this$newUnconstructedRTSLayerInterfaceArray, index, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())
                index <- JR.i32(index + 1)
            }
        }
        this$groupInterfaceArray <- groupInterfaceArray
        JR.send(this$hashtable, "jm_put_2", JR.get(DirectionFactory.jm_getInstance_0(), "NAME"), JR.get(DirectionFactory.jm_getInstance_0(), "DOWN"))
        if (!is.null(groupInterfaceArray)) {
            JR.send(this$hashtable, "jm_put_2", JR.get(this$groupCommonFactory, "ID"), groupInterfaceArray)
        }
    invisible(this)
}
RTSFormInput.jnew_1 <- function(jp1) { this <- JR.newObject(RTSFormInput.jclass); RTSFormInput.jinit_1(this, jp1); this }

RTSFormInput.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
}
JR.defineMethod(RTSFormInput.jclass, "jm_setAllBinaryGameLayerManager_1", RTSFormInput.jvm_setAllBinaryGameLayerManager_1)

RTSFormInput.jvm_processAtPoint_4 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        index <- JR.send(this, "jm_getIndexAt_2", rtsPlayerLayerInterface, point)
        if (index < 0) {
            return(invisible(NULL))
        }
        scrollSelectionForm <- JR.send(rtsPlayerLayerInterface, "jm_getCurrentScrollSelectionForm_0")
        item <- JR.send(scrollSelectionForm, "jm_get_1", index)
        if (is.null(item)) {
            return(invisible(NULL))
        }
        JR.send(this, "jm_processGameSpecific_5", associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
}
JR.defineMethod(RTSFormInput.jclass, "jm_processAtPoint_4", RTSFormInput.jvm_processAtPoint_4)

RTSFormInput.jvm_process_1 <- function(this, layerManager) {
        JR.send(this, "jm_setAllBinaryGameLayerManager_1", layerManager)
}
JR.defineMethod(RTSFormInput.jclass, "jm_process_1", RTSFormInput.jvm_process_1)

RTSFormInput.jvm_processGameSpecific_5 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
}
JR.defineMethod(RTSFormInput.jclass, "jm_processGameSpecific_5", RTSFormInput.jvm_processGameSpecific_5)

RTSFormInput.jvm_processSticky_4 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        index <- JR.send(this, "jm_getIndexAt_2", rtsPlayerLayerInterface, point)
        if (index < 0) {
            return(FALSE)
        }
        scrollSelectionForm <- JR.send(rtsPlayerLayerInterface, "jm_getCurrentScrollSelectionForm_0")
        item <- JR.send(scrollSelectionForm, "jm_get_1", index)
        if (is.null(item)) {
            return(FALSE)
        }
        JR.send(this, "jm_processStickyGameSpecific_5", associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        return(TRUE)
}
JR.defineMethod(RTSFormInput.jclass, "jm_processSticky_4", RTSFormInput.jvm_processSticky_4)

RTSFormInput.jvm_processStickyGameSpecific_5 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
}
JR.defineMethod(RTSFormInput.jclass, "jm_processStickyGameSpecific_5", RTSFormInput.jvm_processStickyGameSpecific_5)

RTSFormInput.jvm_getItemAt_2 <- function(this, rtsPlayerLayerInterface, point) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Point: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", point))), this, "getItemAt")
        scrollSelectionForm <- JR.send(rtsPlayerLayerInterface, "jm_getCurrentScrollSelectionForm_0")
        return(JR.send(scrollSelectionForm, "jm_getSelectedItem_1", point))
}
JR.defineMethod(RTSFormInput.jclass, "jm_getItemAt_2", RTSFormInput.jvm_getItemAt_2)

RTSFormInput.jvm_getIndexAt_2 <- function(this, rtsPlayerLayerInterface, point) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Point: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", point))), this, "getItemAt")
        scrollSelectionForm <- JR.send(rtsPlayerLayerInterface, "jm_getCurrentScrollSelectionForm_0")
        return(JR.send(scrollSelectionForm, "jm_getSelectedIndexForPoint_1", point))
}
JR.defineMethod(RTSFormInput.jclass, "jm_getIndexAt_2", RTSFormInput.jvm_getIndexAt_2)

RTSFormInput.jvm_getInstance_3 <- function(this, layerManager, aItem, geographicMapCellPosition) {
        item <- aItem
        layerInterfaceFactoryInterface <- JR.send(item, "jm_getLayerInterfaceFactoryInterface_0")
        cellPoint <- JR.send(geographicMapCellPosition, "jm_getPoint_0")
        if (!is.null(layerInterfaceFactoryInterface)) {
            JR.send(this$hashtable, "jm_put_2", AllBinaryGameLayerManager.jstatic_ID(), layerManager)
            return(JR.send(layerInterfaceFactoryInterface, "jm_getNextInstance_4", JR.send(this, "jm_getHashtable_0"), JR.send(cellPoint, "jm_getX_0"), JR.send(cellPoint, "jm_getY_0"), JR.send(cellPoint, "jm_getZ_0")))
        }
        return(CollidableDestroyableDamageableLayer.jm_getNullInstance_0())
}
JR.defineMethod(RTSFormInput.jclass, "jm_getInstance_3", RTSFormInput.jvm_getInstance_3)

RTSFormInput.jvm_getSelectedGeographicCellPosition_0 <- function(this) {
        return(this$selectedGeographicCellPosition)
}
JR.defineMethod(RTSFormInput.jclass, "jm_getSelectedGeographicCellPosition_0", RTSFormInput.jvm_getSelectedGeographicCellPosition_0)

RTSFormInput.jvm_setSelectedGeographicCellPosition_1 <- function(this, selectedGeographicCellPosition) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Selected GeographicMapCellPosition: "), "jm_append_1", JR.toString(selectedGeographicCellPosition))), this, "setSelectedGeographicCellPosition")
        this$selectedGeographicCellPosition <- selectedGeographicCellPosition
}
JR.defineMethod(RTSFormInput.jclass, "jm_setSelectedGeographicCellPosition_1", RTSFormInput.jvm_setSelectedGeographicCellPosition_1)

RTSFormInput.jvm_isStickyItemSelected_0 <- function(this) {
        return(this$stickyItemSelected)
}
JR.defineMethod(RTSFormInput.jclass, "jm_isStickyItemSelected_0", RTSFormInput.jvm_isStickyItemSelected_0)

RTSFormInput.jvm_setStickyItemSelected_1 <- function(this, stickyItemSelected) {
        this$stickyItemSelected <- stickyItemSelected
}
JR.defineMethod(RTSFormInput.jclass, "jm_setStickyItemSelected_1", RTSFormInput.jvm_setStickyItemSelected_1)

RTSFormInput.jvm_getSelectedStickyItem_0 <- function(this) {
        return(this$selectedStickyItem)
}
JR.defineMethod(RTSFormInput.jclass, "jm_getSelectedStickyItem_0", RTSFormInput.jvm_getSelectedStickyItem_0)

RTSFormInput.jvm_setSelectedStickyItem_1 <- function(this, selectedStickyItem) {
        this$selectedStickyItem <- selectedStickyItem
}
JR.defineMethod(RTSFormInput.jclass, "jm_setSelectedStickyItem_1", RTSFormInput.jvm_setSelectedStickyItem_1)

RTSFormInput.jvm_getSelectedStickyItemIndex_0 <- function(this) {
        return(this$selectedStickyItemIndex)
}
JR.defineMethod(RTSFormInput.jclass, "jm_getSelectedStickyItemIndex_0", RTSFormInput.jvm_getSelectedStickyItemIndex_0)

RTSFormInput.jvm_setSelectedStickyItemIndex_1 <- function(this, selectedStickyItemIndex) {
        this$selectedStickyItemIndex <- selectedStickyItemIndex
}
JR.defineMethod(RTSFormInput.jclass, "jm_setSelectedStickyItemIndex_1", RTSFormInput.jvm_setSelectedStickyItemIndex_1)

RTSFormInput.jvm_getHashtable_0 <- function(this) {
        return(this$hashtable)
}
JR.defineMethod(RTSFormInput.jclass, "jm_getHashtable_0", RTSFormInput.jvm_getHashtable_0)



