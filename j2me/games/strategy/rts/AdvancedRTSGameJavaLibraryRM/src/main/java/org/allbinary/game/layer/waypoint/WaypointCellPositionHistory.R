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
# package org.allbinary.game.layer.waypoint

WaypointCellPositionHistory.jclass <- JR.newClass("WaypointCellPositionHistory", function() JObject.jclass, function() list(),
    list(positionList = NULL, layerList = NULL), FALSE)
WaypointCellPositionHistory.jcell_SINGLETON <- NULL
WaypointCellPositionHistory.jclinitDone <- FALSE
WaypointCellPositionHistory.jclinit <- function() {
    if (!WaypointCellPositionHistory.jclinitDone) {
        WaypointCellPositionHistory.jclinitDone <<- TRUE
        WaypointCellPositionHistory.jcell_SINGLETON <<- WaypointCellPositionHistory.jnew_0()
    }
    invisible(NULL)
}
WaypointCellPositionHistory.jstatic_SINGLETON <- function() { WaypointCellPositionHistory.jclinit(); WaypointCellPositionHistory.jcell_SINGLETON }
WaypointCellPositionHistory.jsetstatic_SINGLETON <- function(jvalue) { WaypointCellPositionHistory.jclinit(); WaypointCellPositionHistory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

WaypointCellPositionHistory.jfields <- function(this) {
    this$positionList <- BasicArrayListD.jnew_0()
    this$layerList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
WaypointCellPositionHistory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WaypointCellPositionHistory.jfields(this)
    invisible(this)
}
WaypointCellPositionHistory.jnew_0 <- function() { this <- JR.newObject(WaypointCellPositionHistory.jclass); WaypointCellPositionHistory.jinit_0(this); this }

WaypointCellPositionHistory.jm_getInstance_0 <- function() {
        return(WaypointCellPositionHistory.jstatic_SINGLETON())
}

WaypointCellPositionHistory.jvm_add_2 <- function(this, cellPosition, layerInterface) {
        JR.send(this$positionList, "jm_add_1", cellPosition)
        JR.send(this$layerList, "jm_add_1", layerInterface)
}
JR.defineMethod(WaypointCellPositionHistory.jclass, "jm_add_2", WaypointCellPositionHistory.jvm_add_2)

WaypointCellPositionHistory.jvm_addList_2 <- function(this, list, layerInterface) {
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            JR.send(this, "jm_add_2", JR.send(list, "jm_get_1", index), layerInterface)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(WaypointCellPositionHistory.jclass, "jm_addList_2", WaypointCellPositionHistory.jvm_addList_2)

WaypointCellPositionHistory.jvm_remove_1 <- function(this, cellPosition) {
        index <- JR.send(this$positionList, "jm_indexOf_1", cellPosition)
        if (index >= 0) {
            JR.send(this$positionList, "jm_removeAt_1", index)
            JR.send(this$layerList, "jm_removeAt_1", index)
        }
}
JR.defineMethod(WaypointCellPositionHistory.jclass, "jm_remove_1", WaypointCellPositionHistory.jvm_remove_1)

WaypointCellPositionHistory.jvm_removeLayer_1 <- function(this, layerInterface) {
        index <- 0
        while (index != JR.i32(-1)) {
            index <- JR.send(this$layerList, "jm_indexOf_1", layerInterface)
            if (index >= 0) {
                JR.send(this$positionList, "jm_removeAt_1", index)
                JR.send(this$layerList, "jm_removeAt_1", index)
            }
        }
}
JR.defineMethod(WaypointCellPositionHistory.jclass, "jm_removeLayer_1", WaypointCellPositionHistory.jvm_removeLayer_1)

WaypointCellPositionHistory.jvm_clear_0 <- function(this) {
        JR.send(this$positionList, "jm_clear_0")
        JR.send(this$layerList, "jm_clear_0")
}
JR.defineMethod(WaypointCellPositionHistory.jclass, "jm_clear_0", WaypointCellPositionHistory.jvm_clear_0)

WaypointCellPositionHistory.jvm_isCellPositionWithDrop_1 <- function(this, cellPosition) {
        return(JR.send(this$positionList, "jm_contains_1", cellPosition))
}
JR.defineMethod(WaypointCellPositionHistory.jclass, "jm_isCellPositionWithDrop_1", WaypointCellPositionHistory.jvm_isCellPositionWithDrop_1)

WaypointCellPositionHistory.jvm_anyCellPositionWithDrop_1 <- function(this, list) {
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            if (JR.send(this, "jm_isCellPositionWithDrop_1", JR.send(list, "jm_get_1", index))) {
                return(TRUE)
            }
                index <- JR.i32(index - 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(WaypointCellPositionHistory.jclass, "jm_anyCellPositionWithDrop_1", WaypointCellPositionHistory.jvm_anyCellPositionWithDrop_1)

WaypointCellPositionHistory.jvm_getLayerInterface_1 <- function(this, cellPosition) {
        index <- JR.send(this$positionList, "jm_indexOf_1", cellPosition)
        if (index >= 0) {
            return(JR.send(this$layerList, "jm_get_1", index))
        } else {
            return(AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())
        }
}
JR.defineMethod(WaypointCellPositionHistory.jclass, "jm_getLayerInterface_1", WaypointCellPositionHistory.jvm_getLayerInterface_1)



