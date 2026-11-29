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

PathFindingInfoFactory.jclass <- JR.newClass("PathFindingInfoFactory", function() BasePathFindingInfoFactory.jclass, function() list(),
    list(MAX_DIRECTIONS = 0, pathFindingInfo = NULL, basicGeographicMapGraph = NULL, basicGeographicMapPathFinder = NULL, pathFinderGraphVisitorFactoryInterface = NULL), FALSE)
PathFindingInfoFactory.jcell_instance <- NULL
PathFindingInfoFactory.jclinitDone <- FALSE
PathFindingInfoFactory.jclinit <- function() {
    if (!PathFindingInfoFactory.jclinitDone) {
        PathFindingInfoFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
PathFindingInfoFactory.jstatic_instance <- function() { PathFindingInfoFactory.jclinit(); PathFindingInfoFactory.jcell_instance }
PathFindingInfoFactory.jsetstatic_instance <- function(jvalue) { PathFindingInfoFactory.jclinit(); PathFindingInfoFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PathFindingInfoFactory.jfields <- function(this) {
    this$MAX_DIRECTIONS <- 4
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PathFindingInfoFactory.jinit_2 <- function(this, pathFinderGraphVisitorFactoryInterface, max) {
    BasePathFindingInfoFactory.jinit_0(this)
    PathFindingInfoFactory.jfields(this)
        commonStrings <- CommonStrings.jm_getInstance_0()
        PreLogUtil.jm_put_3("Using Dynamic Path Finding", this, JR.get(commonStrings, "GET_INSTANCE"))
        this$basicGeographicMapPathFinder <- BasicGeographicMapPathFinder.jnew_1(max)
        this$pathFindingInfo <- PathFindingInfo.jnew_3(PathFindingNodeCostInfoFactory.jnew_1(max), BasicArrayListS.jnew_1(1), BasicArrayListS.jnew_1(1))
        this$basicGeographicMapGraph <- BasicGeographicMapGraph.jnew_1(JR.send(this$pathFindingInfo, "jm_getPathFindingNodeCostInfoFactoryInterface_0"))
        this$pathFinderGraphVisitorFactoryInterface <- pathFinderGraphVisitorFactoryInterface
    invisible(this)
}
PathFindingInfoFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PathFindingInfoFactory.jclass); PathFindingInfoFactory.jinit_2(this, jp1, jp2); this }

PathFindingInfoFactory.jm_getInstance_0 <- function() {
        return(PathFindingInfoFactory.jstatic_instance())
}

PathFindingInfoFactory.jm_initMax_1 <- function(max) {
        PathFindingInfoFactory.jsetstatic_instance(PathFindingInfoFactory.jnew_2(SimplePathFinderGraphVisitorFactory.jnew_3(1, 1, Integer.jstatic_MAX_VALUE()), max))
}

PathFindingInfoFactory.jvm_getInstancePathFindingInfo_2 <- function(this, geographicMapInterface, mapArray) {
        pathFindingInfo <- PathFindingInfo.jnew_3(JR.send(this$pathFindingInfo, "jm_getPathFindingNodeCostInfoFactoryInterface_0"), BasicArrayListS.jnew_1(1), BasicArrayListS.jnew_1(1))
        JR.send(RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0(), "jm_init_0")
        JR.send(this, "jm_init_3", geographicMapInterface, pathFindingInfo, mapArray)
        JR.send(this$basicGeographicMapPathFinder, "jm_init_3", geographicMapInterface, this$basicGeographicMapGraph, JR.send(this$pathFinderGraphVisitorFactoryInterface, "jm_getInstance_1", geographicMapInterface))
        JR.send(pathFindingInfo, "jm_setPathFinder_1", this$basicGeographicMapPathFinder)
        return(pathFindingInfo)
}
JR.defineMethod(PathFindingInfoFactory.jclass, "jm_getInstancePathFindingInfo_2", PathFindingInfoFactory.jvm_getInstancePathFindingInfo_2)

PathFindingInfoFactory.jvm_init_3 <- function(this, geographicMapInterface, pathFindingInfo, mapArray) {
        JR.sendSuper(PathFindingInfoFactory.jclass, this, "jm_init_3", geographicMapInterface, pathFindingInfo, mapArray)
        JR.send(this, "jm_buildPathFindingNodes_3", geographicMapInterface, pathFindingInfo, mapArray)
}
JR.defineMethod(PathFindingInfoFactory.jclass, "jm_init_3", PathFindingInfoFactory.jvm_init_3)

PathFindingInfoFactory.jvm_buildPathFindingNodesForCellPosition_4 <- function(this, geographicMapInterface, pathFindingInfo, mapArray, cellPosition) {
        geographicMapCellPositionFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        cellTypeId <- JR.aget(JR.aget(mapArray, JR.send(cellPosition, "jm_getRow_0")), JR.send(cellPosition, "jm_getColumn_0"))
        geographicMapCellType <- JR.send(GeographicMapCellTypeFactory.jm_getInstance_0(), "jm_get_1", JR.send(geographicMapInterface, "jm_getCellTypeFromMapCellTypeInt_1", cellTypeId))
        raceTrackGeographicMapCellType <- geographicMapCellType
        allBinaryTiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        pathFindingNodeCostInfoFactoryInterface <- JR.send(pathFindingInfo, "jm_getPathFindingNodeCostInfoFactoryInterface_0")
        basicGeographicMapUtil <- BasicGeographicMapUtil.jm_getInstance_0()
        row <- 0
        column <- 0
        goingToGeographicMapCellPosition <- NULL
        costFromStart <- 0
        costToEnd <- 0
        {
            index <- 0
            while (index < this$MAX_DIRECTIONS) {
            row <- JR.send(basicGeographicMapUtil, "jm_getBorderingRow_2", index, cellPosition)
            column <- JR.send(basicGeographicMapUtil, "jm_getBorderingColumn_2", index, cellPosition)
            if (row < JR.send(allBinaryTiledLayer, "jm_getRows_0") && column < JR.send(allBinaryTiledLayer, "jm_getColumns_0") && row >= 0 && column >= 0) {
                goingToGeographicMapCellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", column, row)
                costFromStart <- JR.send(raceTrackGeographicMapCellType, "jm_getTravelCost_0")
                costToEnd <- costFromStart
                JR.send(pathFindingNodeCostInfoFactoryInterface, "jm_create_5", geographicMapInterface, goingToGeographicMapCellPosition, cellPosition, costFromStart, costToEnd)
            }
                index <- JR.i32(index + 1)
            }
        }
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



