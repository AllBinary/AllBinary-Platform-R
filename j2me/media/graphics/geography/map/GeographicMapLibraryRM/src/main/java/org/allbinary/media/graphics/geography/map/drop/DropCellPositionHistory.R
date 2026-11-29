#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.media.graphics.geography.map.drop

DropCellPositionHistory.jclass <- JR.newClass("DropCellPositionHistory", function() JObject.jclass, function() list(),
    list(cellPositionFactory = NULL, positionList = NULL, layerList = NULL), FALSE)
DropCellPositionHistory.jcell_SINGLETON <- NULL
DropCellPositionHistory.jclinitDone <- FALSE
DropCellPositionHistory.jclinit <- function() {
    if (!DropCellPositionHistory.jclinitDone) {
        DropCellPositionHistory.jclinitDone <<- TRUE
        DropCellPositionHistory.jcell_SINGLETON <<- DropCellPositionHistory.jnew_0()
    }
    invisible(NULL)
}
DropCellPositionHistory.jstatic_SINGLETON <- function() { DropCellPositionHistory.jclinit(); DropCellPositionHistory.jcell_SINGLETON }
DropCellPositionHistory.jsetstatic_SINGLETON <- function(jvalue) { DropCellPositionHistory.jclinit(); DropCellPositionHistory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

DropCellPositionHistory.jfields <- function(this) {
    this$cellPositionFactory <- CellPositionFactory.jm_getInstance_0()
    this$positionList <- BasicArrayListD.jnew_0()
    this$layerList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
DropCellPositionHistory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DropCellPositionHistory.jfields(this)
    invisible(this)
}
DropCellPositionHistory.jnew_0 <- function() { this <- JR.newObject(DropCellPositionHistory.jclass); DropCellPositionHistory.jinit_0(this); this }

DropCellPositionHistory.jm_getInstance_0 <- function() {
        return(DropCellPositionHistory.jstatic_SINGLETON())
}

DropCellPositionHistory.jvm_add_2 <- function(this, cellPosition, layerInterface) {
        JR.send(this$positionList, "jm_add_1", cellPosition)
        JR.send(this$layerList, "jm_add_1", layerInterface)
}
JR.defineMethod(DropCellPositionHistory.jclass, "jm_add_2", DropCellPositionHistory.jvm_add_2)

DropCellPositionHistory.jvm_addAll_2 <- function(this, list, layerInterface) {
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            JR.send(this, "jm_add_2", JR.send(list, "jm_get_1", index), layerInterface)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(DropCellPositionHistory.jclass, "jm_addAll_2", DropCellPositionHistory.jvm_addAll_2)

DropCellPositionHistory.jvm_remove_1 <- function(this, cellPosition) {
        index <- JR.send(this$positionList, "jm_indexOf_1", cellPosition)
        if (index >= 0) {
            JR.send(this$positionList, "jm_removeAt_1", index)
            JR.send(this$layerList, "jm_removeAt_1", index)
        }
}
JR.defineMethod(DropCellPositionHistory.jclass, "jm_remove_1", DropCellPositionHistory.jvm_remove_1)

DropCellPositionHistory.jvm_removeAll_1 <- function(this, layerInterface) {
        index <- 0
        while (index != JR.i32(-1)) {
            index <- JR.send(this$layerList, "jm_indexOf_1", layerInterface)
            if (index >= 0) {
                JR.send(this$positionList, "jm_removeAt_1", index)
                JR.send(this$layerList, "jm_removeAt_1", index)
            }
        }
}
JR.defineMethod(DropCellPositionHistory.jclass, "jm_removeAll_1", DropCellPositionHistory.jvm_removeAll_1)

DropCellPositionHistory.jvm_clear_0 <- function(this) {
        JR.send(this$positionList, "jm_clear_0")
        JR.send(this$layerList, "jm_clear_0")
}
JR.defineMethod(DropCellPositionHistory.jclass, "jm_clear_0", DropCellPositionHistory.jvm_clear_0)

DropCellPositionHistory.jvm_isCellPositionWithDrop_1 <- function(this, cellPosition) {
        return(JR.send(this$positionList, "jm_contains_1", cellPosition))
}
JR.defineMethod(DropCellPositionHistory.jclass, "jm_isCellPositionWithDrop_1", DropCellPositionHistory.jvm_isCellPositionWithDrop_1)

DropCellPositionHistory.jvm_anyCellPositionWithDrop_1 <- function(this, list) {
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
JR.defineMethod(DropCellPositionHistory.jclass, "jm_anyCellPositionWithDrop_1", DropCellPositionHistory.jvm_anyCellPositionWithDrop_1)

DropCellPositionHistory.jvm_getCellPositionWithDrop_1 <- function(this, list) {
        cellPosition <- NULL
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            cellPosition <- JR.send(list, "jm_get_1", index)
            if (JR.send(this, "jm_isCellPositionWithDrop_1", cellPosition)) {
                return(cellPosition)
            }
                index <- JR.i32(index - 1)
            }
        }
        return(JR.get(this$cellPositionFactory, "NONE"))
}
JR.defineMethod(DropCellPositionHistory.jclass, "jm_getCellPositionWithDrop_1", DropCellPositionHistory.jvm_getCellPositionWithDrop_1)

DropCellPositionHistory.jvm_getLayerInterface_1 <- function(this, cellPosition) {
        index <- JR.send(this$positionList, "jm_indexOf_1", cellPosition)
        if (index >= 0) {
            return(JR.send(this$layerList, "jm_get_1", index))
        } else {
            return(AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())
        }
}
JR.defineMethod(DropCellPositionHistory.jclass, "jm_getLayerInterface_1", DropCellPositionHistory.jvm_getLayerInterface_1)



