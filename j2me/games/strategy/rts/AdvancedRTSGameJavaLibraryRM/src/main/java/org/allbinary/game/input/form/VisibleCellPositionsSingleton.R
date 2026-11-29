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

VisibleCellPositionsSingleton.jclass <- JR.newClass("VisibleCellPositionsSingleton", function() JObject.jclass, function() list(BuildingEventListenerInterface.jclass, ScrollMapEventListenerInterface.jclass),
    list(stationaryVisibleCellPositions = NULL, visibleCellPositions = NULL, currentlyVisibleCellPositions = NULL, ALL_VISIBLE_TILEDLAYER = NULL, simpleTiledLayer = NULL, paintSimpleTiledLayer = NULL, currentIndex = 0), FALSE)
VisibleCellPositionsSingleton.jcell_instance <- NULL
VisibleCellPositionsSingleton.jclinitDone <- FALSE
VisibleCellPositionsSingleton.jclinit <- function() {
    if (!VisibleCellPositionsSingleton.jclinitDone) {
        VisibleCellPositionsSingleton.jclinitDone <<- TRUE
        VisibleCellPositionsSingleton.jcell_instance <<- VisibleCellPositionsSingleton.jnew_0()
    }
    invisible(NULL)
}
VisibleCellPositionsSingleton.jstatic_instance <- function() { VisibleCellPositionsSingleton.jclinit(); VisibleCellPositionsSingleton.jcell_instance }
VisibleCellPositionsSingleton.jsetstatic_instance <- function(jvalue) { VisibleCellPositionsSingleton.jclinit(); VisibleCellPositionsSingleton.jcell_instance <<- jvalue; invisible(jvalue) }

VisibleCellPositionsSingleton.jfields <- function(this) {
    this$stationaryVisibleCellPositions <- JR.get(NullUtil.jm_getInstance_0(), "NULL_SHORT_ARRAY_ARRAY")
    this$visibleCellPositions <- JR.get(NullUtil.jm_getInstance_0(), "NULL_SHORT_ARRAY_ARRAY")
    this$currentlyVisibleCellPositions <- JR.get(NullUtil.jm_getInstance_0(), "NULL_SHORT_ARRAY_ARRAY")
    this$ALL_VISIBLE_TILEDLAYER <- SimpleTiledLayer.jnew_4(0, 0, 0, 0)
    this$simpleTiledLayer <- this$ALL_VISIBLE_TILEDLAYER
    this$paintSimpleTiledLayer <- this$ALL_VISIBLE_TILEDLAYER
    invisible(NULL)
    invisible(NULL)
}

VisibleCellPositionsSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    VisibleCellPositionsSingleton.jfields(this)
        JR.send(LocalPlayerBuildingEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
        JR.send(ScrollMapEventHandler.jm_getInstance_0(), "jm_addListenerInterface_1", this)
    invisible(this)
}
VisibleCellPositionsSingleton.jnew_0 <- function() { this <- JR.newObject(VisibleCellPositionsSingleton.jclass); VisibleCellPositionsSingleton.jinit_0(this); this }

VisibleCellPositionsSingleton.jm_getInstance_0 <- function() {
        return(VisibleCellPositionsSingleton.jstatic_instance())
}

VisibleCellPositionsSingleton.jvm_init_1 <- function(this, simpleTiledLayer) {
        this$paintSimpleTiledLayer <- this$ALL_VISIBLE_TILEDLAYER
        this$currentIndex <- 0
        rows <- JR.send(simpleTiledLayer, "jm_getRows_0")
        columns <- JR.send(simpleTiledLayer, "jm_getColumns_0")
        this$stationaryVisibleCellPositions <- JR.newArray(0, rows, columns)
        this$visibleCellPositions <- JR.newArray(0, rows, columns)
        this$currentlyVisibleCellPositions <- JR.newArray(0, rows, columns)
        JR.send(this, "jm_setSimpleTiledLayer_1", simpleTiledLayer)
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_init_1", VisibleCellPositionsSingleton.jvm_init_1)

VisibleCellPositionsSingleton.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_onEvent_1", VisibleCellPositionsSingleton.jvm_onEvent_1)

VisibleCellPositionsSingleton.jvm_onBuildingEvent_1 <- function(this, event) {
        this$paintSimpleTiledLayer <- this$simpleTiledLayer
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_onBuildingEvent_1", VisibleCellPositionsSingleton.jvm_onBuildingEvent_1)

VisibleCellPositionsSingleton.jvm_onMoveEvent_1 <- function(this, scrollMapEvent) {
        JR.send(this, "jm_move_2", JR.send(scrollMapEvent, "jm_getDx_0"), JR.send(scrollMapEvent, "jm_getDy_0"))
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_onMoveEvent_1", VisibleCellPositionsSingleton.jvm_onMoveEvent_1)

VisibleCellPositionsSingleton.jvm_addStationaryCellPositions_1 <- function(this, list) {
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            cellPosition <- JR.send(list, "jm_get_1", index)
            JR.aset(JR.aget(this$stationaryVisibleCellPositions, JR.send(cellPosition, "jm_getRow_0")), JR.send(cellPosition, "jm_getColumn_0"), JR.i32(JR.aget(JR.aget(this$stationaryVisibleCellPositions, JR.send(cellPosition, "jm_getRow_0")), JR.send(cellPosition, "jm_getColumn_0")) + 1))
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_addStationaryCellPositions_1", VisibleCellPositionsSingleton.jvm_addStationaryCellPositions_1)

VisibleCellPositionsSingleton.jvm_removeStationaryCellPositions_1 <- function(this, list) {
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            cellPosition <- JR.send(list, "jm_get_1", index)
            JR.aset(JR.aget(this$stationaryVisibleCellPositions, JR.send(cellPosition, "jm_getRow_0")), JR.send(cellPosition, "jm_getColumn_0"), JR.i32(JR.aget(JR.aget(this$stationaryVisibleCellPositions, JR.send(cellPosition, "jm_getRow_0")), JR.send(cellPosition, "jm_getColumn_0")) - 1))
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_removeStationaryCellPositions_1", VisibleCellPositionsSingleton.jvm_removeStationaryCellPositions_1)

VisibleCellPositionsSingleton.jvm_update_0 <- function(this) {
        if (this$currentIndex == 0) {
            temp <- this$currentlyVisibleCellPositions
            this$currentlyVisibleCellPositions <- this$visibleCellPositions
            this$visibleCellPositions <- temp
            {
                index <- JR.i32(JR.alength(this$visibleCellPositions) - 1)
                while (index >= 0) {
                {
                    index2 <- JR.i32(JR.alength(JR.aget(this$visibleCellPositions, 0)) - 1)
                    while (index2 >= 0) {
                    JR.aset(JR.aget(this$visibleCellPositions, index), index2, JR.aget(JR.aget(this$stationaryVisibleCellPositions, index), index2))
                        index2 <- JR.i32(index2 - 1)
                    }
                }
                    index <- JR.i32(index - 1)
                }
            }
        }
        this$currentIndex <- JR.i32(this$currentIndex + 1)
        if (this$currentIndex > 10) {
            this$currentIndex <- 0
        }
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_update_0", VisibleCellPositionsSingleton.jvm_update_0)

VisibleCellPositionsSingleton.jvm_shouldProcess_0 <- function(this) {
        if (this$currentIndex == 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_shouldProcess_0", VisibleCellPositionsSingleton.jvm_shouldProcess_0)

VisibleCellPositionsSingleton.jvm_addCellPositions_1 <- function(this, list) {
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            cellPosition <- JR.send(list, "jm_get_1", index)
            JR.aset(JR.aget(this$visibleCellPositions, JR.send(cellPosition, "jm_getRow_0")), JR.send(cellPosition, "jm_getColumn_0"), JR.i32(JR.aget(JR.aget(this$visibleCellPositions, JR.send(cellPosition, "jm_getRow_0")), JR.send(cellPosition, "jm_getColumn_0")) + 1))
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_addCellPositions_1", VisibleCellPositionsSingleton.jvm_addCellPositions_1)

VisibleCellPositionsSingleton.jvm_isVisible_1 <- function(this, cellPosition) {
        if (JR.aget(JR.aget(this$visibleCellPositions, JR.send(cellPosition, "jm_getRow_0")), JR.send(cellPosition, "jm_getColumn_0")) > 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_isVisible_1", VisibleCellPositionsSingleton.jvm_isVisible_1)

VisibleCellPositionsSingleton.jvm_move_2 <- function(this, dx, dy) {
        JR.send(JR.send(this, "jm_getSimpleTiledLayer_0"), "jm_moveDXY_2", dx, dy)
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_move_2", VisibleCellPositionsSingleton.jvm_move_2)

VisibleCellPositionsSingleton.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$paintSimpleTiledLayer, "jm_paint_2", graphics, this$currentlyVisibleCellPositions)
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_paint_1", VisibleCellPositionsSingleton.jvm_paint_1)

VisibleCellPositionsSingleton.jvm_setSimpleTiledLayer_1 <- function(this, simpleTiledLayer) {
        this$simpleTiledLayer <- simpleTiledLayer
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_setSimpleTiledLayer_1", VisibleCellPositionsSingleton.jvm_setSimpleTiledLayer_1)

VisibleCellPositionsSingleton.jvm_getSimpleTiledLayer_0 <- function(this) {
        return(this$simpleTiledLayer)
}
JR.defineMethod(VisibleCellPositionsSingleton.jclass, "jm_getSimpleTiledLayer_0", VisibleCellPositionsSingleton.jvm_getSimpleTiledLayer_0)



