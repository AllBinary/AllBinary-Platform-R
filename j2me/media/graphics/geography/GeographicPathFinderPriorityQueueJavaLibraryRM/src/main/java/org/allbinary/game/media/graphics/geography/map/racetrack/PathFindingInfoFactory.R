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
# package org.allbinary.game.media.graphics.geography.map.racetrack

#1.4.2
PathFindingInfoFactory.jclass <- JR.newClass("PathFindingInfoFactory", function() BasePathFindingInfoFactory.jclass, function() list(),
    list(pathFindingInfo = NULL, pathFinder = NULL), FALSE)
PathFindingInfoFactory.jcell_instance <- NULL
PathFindingInfoFactory.jcell_MAX <- 0
PathFindingInfoFactory.jclinitDone <- FALSE
PathFindingInfoFactory.jclinit <- function() {
    if (!PathFindingInfoFactory.jclinitDone) {
        PathFindingInfoFactory.jclinitDone <<- TRUE
        PathFindingInfoFactory.jcell_instance <<- PathFindingInfoFactory.jnew_0()
        PathFindingInfoFactory.jcell_MAX <<- 32768
    }
    invisible(NULL)
}
PathFindingInfoFactory.jstatic_instance <- function() { PathFindingInfoFactory.jclinit(); PathFindingInfoFactory.jcell_instance }
PathFindingInfoFactory.jsetstatic_instance <- function(jvalue) { PathFindingInfoFactory.jclinit(); PathFindingInfoFactory.jcell_instance <<- jvalue; invisible(jvalue) }
PathFindingInfoFactory.jstatic_MAX <- function() { PathFindingInfoFactory.jclinit(); PathFindingInfoFactory.jcell_MAX }
PathFindingInfoFactory.jsetstatic_MAX <- function(jvalue) { PathFindingInfoFactory.jclinit(); PathFindingInfoFactory.jcell_MAX <<- jvalue; invisible(jvalue) }

PathFindingInfoFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PathFindingInfoFactory.jinit_0 <- function(this) {
    BasePathFindingInfoFactory.jinit_0(this)
    PathFindingInfoFactory.jfields(this)
        this$pathFindingInfo <- PathFindingInfo.jnew_3(PathFindingNodeCostInfoFactory.jnew_1(PathFindingInfoFactory.jstatic_MAX()), BasicArrayListS.jnew_1(1), BasicArrayListS.jnew_1(1))
        this$pathFinder <- PathFinder.jnew_0()
    invisible(this)
}
PathFindingInfoFactory.jnew_0 <- function() { this <- JR.newObject(PathFindingInfoFactory.jclass); PathFindingInfoFactory.jinit_0(this); this }

PathFindingInfoFactory.jm_getInstance_0 <- function() {
        return(PathFindingInfoFactory.jstatic_instance())
}

PathFindingInfoFactory.jm_initMax_1 <- function(max) {
        PathFindingInfoFactory.jsetstatic_MAX(max)
}

PathFindingInfoFactory.jvm_getInstancePathFindingInfo_2 <- function(this, geographicMapInterface, mapArray) {
        pathFindingInfo <- PathFindingInfo.jnew_3(JR.send(this$pathFindingInfo, "jm_getPathFindingNodeCostInfoFactoryInterface_0"), BasicArrayListS.jnew_1(1), BasicArrayListS.jnew_1(1))
        JR.send(RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0(), "jm_init_0")
        JR.send(this, "jm_init_3", geographicMapInterface, pathFindingInfo, mapArray)
        JR.send(this$pathFinder, "jm_init_1", geographicMapInterface)
        JR.send(pathFindingInfo, "jm_setPathFinder_1", this$pathFinder)
        return(pathFindingInfo)
}
JR.defineMethod(PathFindingInfoFactory.jclass, "jm_getInstancePathFindingInfo_2", PathFindingInfoFactory.jvm_getInstancePathFindingInfo_2)

PathFindingInfoFactory.jvm_init_3 <- function(this, geographicMapInterface, pathFindingInfo, mapArray) {
        JR.sendSuper(PathFindingInfoFactory.jclass, this, "jm_init_3", geographicMapInterface, pathFindingInfo, mapArray)
        JR.send(this, "jm_buildPathFindingNodes_3", geographicMapInterface, pathFindingInfo, mapArray)
}
JR.defineMethod(PathFindingInfoFactory.jclass, "jm_init_3", PathFindingInfoFactory.jvm_init_3)

PathFindingInfoFactory.jvm_buildPathFindingNodesForCellPosition_4 <- function(this, geographicMapInterface, pathFindingInfo, mapArray, cellPosition) {
}
JR.defineMethod(PathFindingInfoFactory.jclass, "jm_buildPathFindingNodesForCellPosition_4", PathFindingInfoFactory.jvm_buildPathFindingNodesForCellPosition_4)

PathFindingInfoFactory.jvm_buildPathFindingNodes_3 <- function(this, geographicMapInterface, pathFindingInfo, mapArray) {
        geographicMapCellPositionFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        allBinaryTiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        totalColumns <- JR.send(allBinaryTiledLayer, "jm_getColumns_0")
        totalRows <- JR.send(allBinaryTiledLayer, "jm_getRows_0")
        {
            column <- 0
            while (column < totalColumns) {
            {
                row <- 0
                while (row < totalRows) {
                JR.send(this, "jm_buildPathFindingNodesForCellPosition_4", geographicMapInterface, pathFindingInfo, mapArray, JR.send(geographicMapCellPositionFactory, "jm_getAt_2", column, row))
                    row <- JR.i32(row + 1)
                }
            }
                column <- JR.i32(column + 1)
            }
        }
}
JR.defineMethod(PathFindingInfoFactory.jclass, "jm_buildPathFindingNodes_3", PathFindingInfoFactory.jvm_buildPathFindingNodes_3)



