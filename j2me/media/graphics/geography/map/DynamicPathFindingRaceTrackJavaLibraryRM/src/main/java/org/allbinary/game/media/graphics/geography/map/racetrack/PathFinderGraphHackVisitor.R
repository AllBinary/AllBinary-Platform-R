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

PathFinderGraphHackVisitor.jclass <- JR.newClass("PathFinderGraphHackVisitor", function() BasePathFinderGraphVisitor.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PathFinderGraphHackVisitor.jclinitDone <- FALSE
PathFinderGraphHackVisitor.jclinit <- function() {
    if (!PathFinderGraphHackVisitor.jclinitDone) {
        PathFinderGraphHackVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathFinderGraphHackVisitor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PathFinderGraphHackVisitor.jinit_4 <- function(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight) {
        BasePathFinderGraphVisitor.jinit_4(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        PathFinderGraphHackVisitor.jfields(this)
    invisible(this)
}
PathFinderGraphHackVisitor.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(PathFinderGraphHackVisitor.jclass); PathFinderGraphHackVisitor.jinit_4(this, jp1, jp2, jp3, jp4); this }

PathFinderGraphHackVisitor.jvm_visit_3 <- function(this, graph, startPathFindingNodeList, endPathFindingNodeList) {
        JR.send(this, "jm_fixStart_2", graph, startPathFindingNodeList)
        JR.send(this, "jm_fixEnd_2", graph, endPathFindingNodeList)
        JR.send(this, "jm_fixOverPassEdges_1", graph)
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_visit_3", PathFinderGraphHackVisitor.jvm_visit_3)

PathFinderGraphHackVisitor.jvm_fixStart_2 <- function(this, graph, startPathFindingNodeList) {
        geographicMapCellPositionFactory <- JR.send(this$geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        tiledLayer <- JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        {
            index <- JR.i32(JR.send(startPathFindingNodeList, "jm_size_0") - 1)
            while (index >= 0) {
            startPathFindingNode <- JR.send(startPathFindingNodeList, "jm_get_1", index)
            geographicMapCellPosition <- JR.get(startPathFindingNode, "geographicMapCellPosition")
            column <- JR.send(geographicMapCellPosition, "jm_getColumn_0")
            row <- JR.send(geographicMapCellPosition, "jm_getRow_0")
            nextRow <- JR.i32(row + 1)
            if (JR.send(tiledLayer, "jm_isOnTileLayer_2", column, nextRow)) {
                geographicMapCellPositionNeighbor <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", column, nextRow)
                JR.send(graph, "jm_removeEdge_2", geographicMapCellPosition, geographicMapCellPositionNeighbor)
            }
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_fixStart_2", PathFinderGraphHackVisitor.jvm_fixStart_2)

PathFinderGraphHackVisitor.jvm_fixEnd_2 <- function(this, graph, endPathFindingNodeList) {
        geographicMapCellPositionFactory <- JR.send(this$geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        tiledLayer <- JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        {
            index <- JR.i32(JR.send(endPathFindingNodeList, "jm_size_0") - 1)
            while (index >= 0) {
            endPathFindingNode <- JR.send(endPathFindingNodeList, "jm_get_1", index)
            geographicMapCellPosition <- JR.get(endPathFindingNode, "geographicMapCellPosition")
            JR.send(graph, "jm_addVertex_1", geographicMapCellPosition)
            column <- JR.send(geographicMapCellPosition, "jm_getColumn_0")
            row <- JR.send(geographicMapCellPosition, "jm_getRow_0")
            nextRow <- JR.i32(row + 1)
            if (JR.send(tiledLayer, "jm_isOnTileLayer_2", column, nextRow)) {
                geographicMapCellPositionNeighbor <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", column, nextRow)
                JR.send(graph, "jm_addEdge_2", geographicMapCellPosition, geographicMapCellPositionNeighbor)
            }
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_fixEnd_2", PathFinderGraphHackVisitor.jvm_fixEnd_2)

PathFinderGraphHackVisitor.jvm_fixOverPassEdges_1 <- function(this, graph) {
        geographicMapCellPositionFactory <- JR.send(this$geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        raceTrackGeographicMap <- this$geographicMapInterface
        CellPositionArray <- JR.send(JR.send(raceTrackGeographicMap, "jm_getRaceTrackData_0"), "jm_getOverPassGeographicMapCellPositionArray_0")
        {
            index <- JR.i32(JR.alength(CellPositionArray) - 1)
            while (index >= 0) {
            overPassGeographicMapCellPosition <- JR.aget(CellPositionArray, index)
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Fixing Over Pass: ", JR.str(JR.send(overPassGeographicMapCellPosition, "jm_getColumn_0")))), ", ")), JR.str(JR.send(overPassGeographicMapCellPosition, "jm_getRow_0"))), this, "fixOverPassEdges")
            underPassGeographicMapCellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", JR.send(overPassGeographicMapCellPosition, "jm_getColumn_0"), JR.send(overPassGeographicMapCellPosition, "jm_getRow_0"))
            rightUnderPassGeographicMapCellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", JR.i32(JR.send(overPassGeographicMapCellPosition, "jm_getColumn_0") + 1), JR.send(overPassGeographicMapCellPosition, "jm_getRow_0"))
            leftUnderPassGeographicMapCellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", JR.i32(JR.send(overPassGeographicMapCellPosition, "jm_getColumn_0") - 1), JR.send(overPassGeographicMapCellPosition, "jm_getRow_0"))
            JR.send(graph, "jm_removeEdge_2", underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
            JR.send(graph, "jm_removeEdge_2", underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)
            JR.send(graph, "jm_addVertex_1", overPassGeographicMapCellPosition)
            JR.send(graph, "jm_addEdge_2", overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
            JR.send(graph, "jm_addEdge_2", overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_fixOverPassEdges_1", PathFinderGraphHackVisitor.jvm_fixOverPassEdges_1)

PathFinderGraphHackVisitor.jvm_fixPath_3 <- function(this, startPathFindingNodeList, endPathFindingNodeList, pathList) {
        {
            index <- JR.i32(JR.send(startPathFindingNodeList, "jm_size_0") - 1)
            while (index >= 0) {
            endPathFindingNode <- JR.send(endPathFindingNodeList, "jm_get_1", index)
            startPathFindingNode <- JR.send(startPathFindingNodeList, "jm_get_1", index)
            if (JR.send(BasicGeographicMapUtil.jm_getInstance_0(), "jm_isSameCellPosition_2", JR.get(startPathFindingNode, "geographicMapCellPosition"), JR.get(endPathFindingNode, "geographicMapCellPosition"))) {
                if (JR.send(pathList, "jm_remove_1", JR.get(endPathFindingNode, "geographicMapCellPosition"))) {
                    JR.send(pathList, "jm_remove_1", JR.get(startPathFindingNode, "geographicMapCellPosition"))
                    JR.send(pathList, "jm_addAt_2", 0, JR.get(startPathFindingNode, "geographicMapCellPosition"))
                }
            }
                index <- JR.i32(index - 1)
            }
        }
        JR.send(this, "jm_removeOverPassEdges_1", pathList)
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_fixPath_3", PathFinderGraphHackVisitor.jvm_fixPath_3)

PathFinderGraphHackVisitor.jvm_removeOverPassEdges_1 <- function(this, pathList) {
        geographicMapCellPositionFactory <- JR.send(this$geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        raceTrackGeographicMap <- this$geographicMapInterface
        CellPositionArray <- JR.send(JR.send(raceTrackGeographicMap, "jm_getRaceTrackData_0"), "jm_getOverPassGeographicMapCellPositionArray_0")
        {
            index <- JR.i32(JR.alength(CellPositionArray) - 1)
            while (index >= 0) {
            overPassGeographicMapCellPosition <- JR.aget(CellPositionArray, index)
            underPassGeographicMapCellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", JR.send(overPassGeographicMapCellPosition, "jm_getColumn_0"), JR.send(overPassGeographicMapCellPosition, "jm_getRow_0"))
            indexOf <- JR.send(pathList, "jm_indexOf_1", overPassGeographicMapCellPosition)
            if (indexOf != JR.i32(-1)) {
                JR.send(pathList, "jm_set_2", indexOf, underPassGeographicMapCellPosition)
            }
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_removeOverPassEdges_1", PathFinderGraphHackVisitor.jvm_removeOverPassEdges_1)

PathFinderGraphHackVisitor.jvm_isValid_1 <- function(this, graphPath) {
        if (JR.send(JR.send(graphPath, "jm_getEdgeList_0"), "jm_size_0") > this$edgeMinimum && JR.send(graphPath, "jm_getWeight_0") < this$maxPathWeight && JR.send(graphPath, "jm_getWeight_0") > this$minPathWeight) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_isValid_1", PathFinderGraphHackVisitor.jvm_isValid_1)



