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
# package org.allbinary.game.layer

PathAnimation.jclass <- JR.newClass("PathAnimation", function() Animation.jclass, function() list(),
    list(logUtil = NULL, linePathAnimation = NULL, pathFindingLayer = NULL, allBinaryGameLayerManagerP = NULL, startColor = NULL, middleColor = NULL, endColor = NULL), FALSE)
PathAnimation.jclinitDone <- FALSE
PathAnimation.jclinit <- function() {
    if (!PathAnimation.jclinitDone) {
        PathAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathAnimation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$allBinaryGameLayerManagerP <- AllBinaryGameLayerManager.jm_getNullInstance_0()
    this$startColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "RED")
    this$middleColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "BLUE")
    this$endColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "GREEN")
    invisible(NULL)
}

PathAnimation.jinit_2 <- function(this, pathFindingLayer, linePathAnimation) {
    Animation.jinit_0(this)
    PathAnimation.jfields(this)
        this$pathFindingLayer <- pathFindingLayer
        this$linePathAnimation <- linePathAnimation
    invisible(this)
}
PathAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PathAnimation.jclass); PathAnimation.jinit_2(this, jp1, jp2); this }

PathAnimation.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        this$allBinaryGameLayerManagerP <- allBinaryGameLayerManager
}
JR.defineMethod(PathAnimation.jclass, "jm_setAllBinaryGameLayerManager_1", PathAnimation.jvm_setAllBinaryGameLayerManager_1)

PathAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(PathAnimation.jclass, "jm_nextFrame_0", PathAnimation.jvm_nextFrame_0)

PathAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        jcaught1 <- tryCatch({
            waypointBehaviorBase <- JR.send(this$pathFindingLayer, "jm_getWaypointBehavior_0")
            if (!is.null(waypointBehaviorBase)) {
                geographicMapCellHistory <- JR.send(waypointBehaviorBase, "jm_getCurrentGeographicMapCellHistory_0")
                list <- JR.send(geographicMapCellHistory, "jm_getTracked_0")
                size <- JR.send(list, "jm_size_0")
                if (size > 0) {
                    geographicMapCompositeInterface <- this$allBinaryGameLayerManagerP
                    geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
                    tiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
                    geographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
                    nextPoint <- NULL
                    point <- NULL
                    start <- JR.i32(size - 2)
                    {
                        index <- 0
                        while (index < JR.i32(size - 1)) {
                        if (index == start) {
                            JR.send(this, "jm_setBasicColorP_1", this$startColor)
                            JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
                        } else if (JR.send(geographicMapCellHistory, "jm_isVisited_1", geographicMapCellPosition)) {
                            JR.send(this, "jm_setBasicColorP_1", this$endColor)
                            JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
                        } else {
                            JR.send(this, "jm_setBasicColorP_1", this$middleColor)
                            JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
                        }
                        geographicMapCellPosition <- JR.send(list, "jm_get_1", index)
                        point <- JR.send(geographicMapCellPosition, "jm_getMidPoint_0")
                        geographicMapCellPosition <- JR.send(list, "jm_get_1", JR.i32(index + 1))
                        nextPoint <- JR.send(geographicMapCellPosition, "jm_getMidPoint_0")
                        JR.send(this$linePathAnimation, "jm_paint_4", graphics, point, nextPoint, tiledLayer)
                            index <- JR.i32(index + 1)
                        }
                    }
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_putF_3", "Cleared Target", this, JR.get(CanvasStrings.jm_getInstance_0(), "PAINT"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PathAnimation.jclass, "jm_paintXY_3", PathAnimation.jvm_paintXY_3)



