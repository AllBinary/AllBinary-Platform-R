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
# package org.allbinary.game.input

SelectAdvancedRTSLayerVisitor.jclass <- JR.newClass("SelectAdvancedRTSLayerVisitor", function() Visitor.jclass, function() list(),
    list(selectedRTSLayersPlayerGameInput = NULL), FALSE)
SelectAdvancedRTSLayerVisitor.jclinitDone <- FALSE
SelectAdvancedRTSLayerVisitor.jclinit <- function() {
    if (!SelectAdvancedRTSLayerVisitor.jclinitDone) {
        SelectAdvancedRTSLayerVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectAdvancedRTSLayerVisitor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SelectAdvancedRTSLayerVisitor.jinit_1 <- function(this, selectedRTSLayersPlayerGameInput) {
    Visitor.jinit_0(this)
    SelectAdvancedRTSLayerVisitor.jfields(this)
        this$selectedRTSLayersPlayerGameInput <- selectedRTSLayersPlayerGameInput
    invisible(this)
}
SelectAdvancedRTSLayerVisitor.jnew_1 <- function(jp1) { this <- JR.newObject(SelectAdvancedRTSLayerVisitor.jclass); SelectAdvancedRTSLayerVisitor.jinit_1(this, jp1); this }

SelectAdvancedRTSLayerVisitor.jvm_visit_1 <- function(this, anyType) {
        selectedLayer <- anyType
        if (!JR.same(selectedLayer, CollidableDestroyableDamageableLayer.jm_getNullInstance_0()) && JR.send(selectedLayer, "jm_getType_0") == BuildingLayer.jm_getStaticType_0()) {
            rtsGameLayer <- selectedLayer
            assignWaypointsUtil <- AssignWaypointsUtil.jm_getInstance_0()
            list <- JR.send(this$selectedRTSLayersPlayerGameInput, "jm_getSelectedBasicArrayList_0")
            currentRTSLayer <- NULL
            unitLayer <- NULL
            {
                index <- JR.i32(JR.send(list, "jm_size_0") - 1)
                while (index >= 0) {
                currentRTSLayer <- JR.send(list, "jm_get_1", index)
                if (JR.send(currentRTSLayer, "jm_getType_0") == UnitLayer.jm_getStaticType_0()) {
                    unitLayer <- currentRTSLayer
                    JR.send(unitLayer, "jm_setParentLayer_1", rtsGameLayer)
                    JR.send(assignWaypointsUtil, "jm_set_2", unitLayer, rtsGameLayer)
                }
                    index <- JR.i32(index - 1)
                }
            }
        }
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}
JR.defineMethod(SelectAdvancedRTSLayerVisitor.jclass, "jm_visit_1", SelectAdvancedRTSLayerVisitor.jvm_visit_1)



