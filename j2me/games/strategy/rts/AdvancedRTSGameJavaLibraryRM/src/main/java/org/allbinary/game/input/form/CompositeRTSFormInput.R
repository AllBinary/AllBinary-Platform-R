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
# package org.allbinary.game.input.form

CompositeRTSFormInput.jclass <- JR.newClass("CompositeRTSFormInput", function() RTSFormInput.jclass, function() list(),
    list(rtsFormInputArray = NULL, itemIndex = NULL, isPrimaryWaypointCreator = FALSE), FALSE)
CompositeRTSFormInput.jclinitDone <- FALSE
CompositeRTSFormInput.jclinit <- function() {
    if (!CompositeRTSFormInput.jclinitDone) {
        CompositeRTSFormInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompositeRTSFormInput.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CompositeRTSFormInput.jinit_3 <- function(this, groupInterface, isPrimaryWaypointCreator, itemIndex) {
        RTSFormInput.jinit_1(this, groupInterface)
        CompositeRTSFormInput.jfields(this)
        this$itemIndex <- itemIndex
        this$isPrimaryWaypointCreator <- isPrimaryWaypointCreator
        this$rtsFormInputArray <- JR.newArray(NULL, 2)
        JR.aset(this$rtsFormInputArray, 0, WaypointRTSFormInput.jnew_2(this$groupInterfaceArray, isPrimaryWaypointCreator))
        JR.aset(this$rtsFormInputArray, 1, UnitRTSFormInput.jnew_1(this$groupInterfaceArray))
    invisible(this)
}
CompositeRTSFormInput.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CompositeRTSFormInput.jclass); CompositeRTSFormInput.jinit_3(this, jp1, jp2, jp3); this }

CompositeRTSFormInput.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.sendSuper(CompositeRTSFormInput.jclass, this, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
        geographicMapCompositeInterface <- allBinaryGameLayerManager
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        size <- JR.alength(this$rtsFormInputArray)
        {
            index <- 0
            while (index < size) {
            JR.send(JR.aget(this$rtsFormInputArray, index), "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(CompositeRTSFormInput.jclass, "jm_setAllBinaryGameLayerManager_1", CompositeRTSFormInput.jvm_setAllBinaryGameLayerManager_1)

CompositeRTSFormInput.jvm_processAtPoint_4 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        scrollSelectionForm <- JR.send(rtsPlayerLayerInterface, "jm_getCurrentScrollSelectionForm_0")
        index <- JR.send(scrollSelectionForm, "jm_getSelectedIndexForPoint_1", point)
        if (JR.send(this, "jm_isStickyItemSelected_0") && JR.same(associatedRtsLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            if (JR.send(this, "jm_getSelectedStickyItemIndex_0") <= JR.aget(this$itemIndex, 0)) {
                JR.send(JR.aget(this$rtsFormInputArray, 0), "jm_processAtPoint_4", associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
            }
        } else if (index > JR.aget(this$itemIndex, 0)) {
            JR.send(JR.aget(this$rtsFormInputArray, 1), "jm_processAtPoint_4", associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
        }
}
JR.defineMethod(CompositeRTSFormInput.jclass, "jm_processAtPoint_4", CompositeRTSFormInput.jvm_processAtPoint_4)

CompositeRTSFormInput.jvm_processGameSpecific_5 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "INDEX_LABEL")), JR.str(index))), " > ")), JR.str(JR.aget(this$itemIndex, 0))), this, JR.get(commonStrings, "PROCESS"))
        if (JR.send(this, "jm_isStickyItemSelected_0") && JR.same(associatedRtsLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance_0())) {
            if (JR.send(this, "jm_getSelectedStickyItemIndex_0") <= JR.aget(this$itemIndex, 0)) {
                JR.send(JR.aget(this$rtsFormInputArray, 0), "jm_processGameSpecific_5", associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
            }
        } else if (index > JR.aget(this$itemIndex, 0)) {
            JR.send(JR.aget(this$rtsFormInputArray, 1), "jm_processGameSpecific_5", associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        }
}
JR.defineMethod(CompositeRTSFormInput.jclass, "jm_processGameSpecific_5", CompositeRTSFormInput.jvm_processGameSpecific_5)

CompositeRTSFormInput.jvm_processSticky_4 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) {
        return(JR.send(JR.aget(this$rtsFormInputArray, 0), "jm_processSticky_4", associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point))
}
JR.defineMethod(CompositeRTSFormInput.jclass, "jm_processSticky_4", CompositeRTSFormInput.jvm_processSticky_4)

CompositeRTSFormInput.jvm_processStickyGameSpecific_5 <- function(this, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) {
        JR.send(JR.aget(this$rtsFormInputArray, 0), "jm_processStickyGameSpecific_5", associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
}
JR.defineMethod(CompositeRTSFormInput.jclass, "jm_processStickyGameSpecific_5", CompositeRTSFormInput.jvm_processStickyGameSpecific_5)

CompositeRTSFormInput.jvm_getSelectedStickyItemIndex_0 <- function(this) {
        return(JR.send(JR.aget(this$rtsFormInputArray, 0), "jm_getSelectedStickyItemIndex_0"))
}
JR.defineMethod(CompositeRTSFormInput.jclass, "jm_getSelectedStickyItemIndex_0", CompositeRTSFormInput.jvm_getSelectedStickyItemIndex_0)

CompositeRTSFormInput.jvm_isStickyItemSelected_0 <- function(this) {
        return(JR.send(JR.aget(this$rtsFormInputArray, 0), "jm_isStickyItemSelected_0"))
}
JR.defineMethod(CompositeRTSFormInput.jclass, "jm_isStickyItemSelected_0", CompositeRTSFormInput.jvm_isStickyItemSelected_0)

CompositeRTSFormInput.jvm_setStickyItemSelected_1 <- function(this, stickyItemSelected) {
        JR.send(JR.aget(this$rtsFormInputArray, 0), "jm_setStickyItemSelected_1", stickyItemSelected)
}
JR.defineMethod(CompositeRTSFormInput.jclass, "jm_setStickyItemSelected_1", CompositeRTSFormInput.jvm_setStickyItemSelected_1)

CompositeRTSFormInput.jvm_getSelectedStickyItem_0 <- function(this) {
        return(JR.send(JR.aget(this$rtsFormInputArray, 0), "jm_getSelectedStickyItem_0"))
}
JR.defineMethod(CompositeRTSFormInput.jclass, "jm_getSelectedStickyItem_0", CompositeRTSFormInput.jvm_getSelectedStickyItem_0)

CompositeRTSFormInput.jvm_setSelectedStickyItem_1 <- function(this, selectedStickyItem) {
        JR.send(JR.aget(this$rtsFormInputArray, 0), "jm_setSelectedStickyItem_1", selectedStickyItem)
}
JR.defineMethod(CompositeRTSFormInput.jclass, "jm_setSelectedStickyItem_1", CompositeRTSFormInput.jvm_setSelectedStickyItem_1)



