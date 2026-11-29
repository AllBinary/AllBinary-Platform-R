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
# package org.allbinary.media.graphics.geography.pathfinding

PathFinder.jclass <- JR.newClass("PathFinder", function() GeographicPathFinderBase.jclass, function() list(),
    list(logUtil = NULL, basicArrayListUtil = NULL, mathUtil = NULL, openPriorityQueue = NULL, closedSet = NULL, geographicMapInterface = NULL, costArray = NULL), FALSE)
PathFinder.jclinitDone <- FALSE
PathFinder.jclinit <- function() {
    if (!PathFinder.jclinitDone) {
        PathFinder.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathFinder.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    this$mathUtil <- MathUtil.jm_getInstance_0()
    this$openPriorityQueue <- ABPriorityQueue.jnew_0()
    this$closedSet <- ABHashSet.jnew_0()
    this$geographicMapInterface <- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    this$costArray <- PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY()
    invisible(NULL)
}
PathFinder.jinit_0 <- function(this) {
    GeographicPathFinderBase.jinit_0(this)
    PathFinder.jfields(this)
    invisible(this)
}
PathFinder.jnew_0 <- function() { this <- JR.newObject(PathFinder.jclass); PathFinder.jinit_0(this); this }

PathFinder.jvm_init_1 <- function(this, geographicMapInterface) {
        this$geographicMapInterface <- geographicMapInterface
        tiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        this$costArray <- JR.newArray(NULL, JR.send(tiledLayer, "jm_getColumns_0"), JR.send(tiledLayer, "jm_getRows_0"))
        basicGeographicMapCellPositionFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        node <- NULL
        sizeX <- JR.alength(this$costArray)
        sizeY <- JR.alength(JR.aget(this$costArray, 0))
        {
            column <- 0
            while (column < sizeX) {
            {
                row <- 0
                while (row < sizeY) {
                geographicMapCellType <- JR.send(geographicMapInterface, "jm_getCellTypeAt_1", JR.send(basicGeographicMapCellPositionFactory, "jm_getAt_2", column, row))
                raceTrackGeographicMapCellType <- geographicMapCellType
                node <- PathFindingNodeCost.jnew_3(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"), JR.send(basicGeographicMapCellPositionFactory, "jm_getAt_2", column, row), PathFindingNodeCostInfo.jnew_2(JR.send(raceTrackGeographicMapCellType, "jm_getTravelCost_0"), (JR.i32(-1))))
                JR.aset(JR.aget(this$costArray, column), row, node)
                    row <- JR.i32(row + 1)
                }
            }
                column <- JR.i32(column + 1)
            }
        }
}
JR.defineMethod(PathFinder.jclass, "jm_init_1", PathFinder.jvm_init_1)

PathFinder.jvm_searchTotalPath_3 <- function(this, startPathFindingNodeList, endPathFindingNodeList, totalPaths) {
        jcaught1 <- tryCatch({
            return(JR.send(this, "jm_search_2", JR.send(startPathFindingNodeList, "jm_get_1", 0), JR.send(endPathFindingNodeList, "jm_get_1", 0)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "search", e)
            return(JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PathFinder.jclass, "jm_searchTotalPath_3", PathFinder.jvm_searchTotalPath_3)

PathFinder.jvm_searchTotalPathN_4 <- function(this, startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState) {
        if (JR.get(multipassState, "step") == 0) {
            JR.set(multipassState, "step", JR.i32(JR.get(multipassState, "step") + 1))
        } else if (JR.get(multipassState, "step") == 1) {
            JR.send(this, "jm_searchStart_3", JR.send(startPathFindingNodeList, "jm_get_1", 0), JR.send(endPathFindingNodeList, "jm_get_1", 0), multipassState)
        } else if (JR.get(multipassState, "step") == 2) {
            return(JR.send(this, "jm_searchN_3", JR.send(startPathFindingNodeList, "jm_get_1", 0), JR.send(endPathFindingNodeList, "jm_get_1", 0), multipassState))
        }
        return(JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))
}
JR.defineMethod(PathFinder.jclass, "jm_searchTotalPathN_4", PathFinder.jvm_searchTotalPathN_4)

PathFinder.jvm_search_2 <- function(this, startPathFindingNode, endPathFindingNode) {
        list <- JR.send(this, "jm_findPath_2", JR.get(startPathFindingNode, "geographicMapCellPosition"), JR.get(endPathFindingNode, "geographicMapCellPosition"))
        pathList <- BasicArrayListD.jnew_0()
        JR.send(pathList, "jm_add_1", list)
        return(pathList)
}
JR.defineMethod(PathFinder.jclass, "jm_search_2", PathFinder.jvm_search_2)

PathFinder.jvm_searchStart_3 <- function(this, startPathFindingNode, endPathFindingNode, multipassState) {
        JR.send(this, "jm_findPathStart_3", JR.get(startPathFindingNode, "geographicMapCellPosition"), JR.get(endPathFindingNode, "geographicMapCellPosition"), multipassState)
}
JR.defineMethod(PathFinder.jclass, "jm_searchStart_3", PathFinder.jvm_searchStart_3)

PathFinder.jvm_searchN_3 <- function(this, startPathFindingNode, endPathFindingNode, multipassState) {
        list <- JR.send(this, "jm_findPathEnd_3", JR.get(startPathFindingNode, "geographicMapCellPosition"), JR.get(endPathFindingNode, "geographicMapCellPosition"), multipassState)
        if (is.null(list)) {
            return(JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))
        }
        pathList <- BasicArrayListD.jnew_0()
        JR.send(pathList, "jm_add_1", list)
        JR.set(multipassState, "iteration", 0)
        JR.set(multipassState, "step", 0)
        return(pathList)
}
JR.defineMethod(PathFinder.jclass, "jm_searchN_3", PathFinder.jvm_searchN_3)

PathFinder.jvm_findPath_2 <- function(this, start, target) {
        JR.send(this$openPriorityQueue, "jm_clear_0")
        JR.send(this$closedSet, "jm_clear_0")
        discoveryCalculation <- 0
        node <- NULL
        targetColumn <- JR.send(target, "jm_getColumn_0")
        targetRow <- JR.send(target, "jm_getRow_0")
        sizeX <- JR.alength(this$costArray)
        sizeY <- JR.alength(JR.aget(this$costArray, 0))
        {
            column <- 0
            while (column < sizeX) {
            {
                row <- 0
                while (row < sizeY) {
                discoveryCalculation <- JR.i64(JR.send(this$mathUtil, "jm_abs_1", JR.i32(column - targetColumn)) + JR.send(this$mathUtil, "jm_abs_1", JR.i32(row - targetRow)))
                node <- JR.aget(JR.aget(this$costArray, column), row)
                JR.set(JR.get(node, "pathFindingNodeCostInfoP"), "totalCostP", 0)
                JR.set(JR.get(node, "pathFindingNodeCostInfoP"), "costToEndP", discoveryCalculation)
                    row <- JR.i32(row + 1)
                }
            }
                column <- JR.i32(column + 1)
            }
        }
        startNode <- JR.aget(JR.aget(this$costArray, JR.send(start, "jm_getColumn_0")), JR.send(start, "jm_getRow_0"))
        JR.send(this$openPriorityQueue, "jm_add_1", startNode)
        geographicMapInterface <- this$geographicMapInterface
        basicGeographicMapCellPositionFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        allBinaryTiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        targetNode <- JR.aget(JR.aget(this$costArray, JR.send(target, "jm_getColumn_0")), JR.send(target, "jm_getRow_0"))
        current <- NULL
        repeat {
            current <- JR.send(this$openPriorityQueue, "jm_poll_0")
            JR.send(this$closedSet, "jm_add_1", current)
            if (JR.equals(current, targetNode)) {
                return(JR.send(this, "jm_extractPath_2", start, current))
            }
            neighbor <- NULL
            neighborInfo <- NULL
            calculatedCost <- 0
            {
                column <- JR.i32(JR.send(JR.get(current, "geographicMapCellPosition"), "jm_getColumn_0") - 1)
                while (column < JR.i32(JR.send(JR.get(current, "geographicMapCellPosition"), "jm_getColumn_0") + 2)) {
                {
                    row <- JR.i32(JR.send(JR.get(current, "geographicMapCellPosition"), "jm_getRow_0") - 1)
                    while (row < JR.i32(JR.send(JR.get(current, "geographicMapCellPosition"), "jm_getRow_0") + 2)) {
                    if (column > 0 && row > 0 && column < JR.send(allBinaryTiledLayer, "jm_getColumns_0") && row < JR.send(allBinaryTiledLayer, "jm_getRows_0") && JR.send(geographicMapInterface, "jm_isOnMap_1", JR.send(basicGeographicMapCellPositionFactory, "jm_getAt_2", column, row))) {
                        neighbor <- JR.aget(JR.aget(this$costArray, column), row)
                        if (JR.send(this$closedSet, "jm_contains_1", neighbor)) {
                            { row <- JR.i32(row + 1); next }
                        }
                        neighborInfo <- JR.get(neighbor, "pathFindingNodeCostInfoP")
                        calculatedCost <- JR.i64(JR.i64(JR.get(neighborInfo, "costToEndP") + JR.get(neighborInfo, "costFromStartP")) + JR.get(JR.get(current, "pathFindingNodeCostInfoP"), "totalCostP"))
                        if (calculatedCost < JR.get(neighborInfo, "totalCostP") || !JR.send(this$openPriorityQueue, "jm_contains_1", neighbor)) {
                            JR.set(neighborInfo, "totalCostP", calculatedCost)
                            JR.set(neighbor, "parent", current)
                            if (!JR.send(this$openPriorityQueue, "jm_contains_1", neighbor)) {
                                if (JR.send(geographicMapInterface, "jm_isOfFourDirections_2", JR.get(current, "geographicMapCellPosition"), JR.get(neighbor, "geographicMapCellPosition"))) {
                                    JR.send(this$openPriorityQueue, "jm_add_1", neighbor)
                                }
                            }
                        }
                    }
                        row <- JR.i32(row + 1)
                    }
                }
                    column <- JR.i32(column + 1)
                }
            }
            if (!(!JR.send(this$openPriorityQueue, "jm_isEmpty_0"))) break
        }
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PathFinder.jclass, "jm_findPath_2", PathFinder.jvm_findPath_2)

PathFinder.jvm_findPathStart_3 <- function(this, start, target, multipassState) {
        JR.send(this$openPriorityQueue, "jm_clear_0")
        JR.send(this$closedSet, "jm_clear_0")
        discoveryCalculation <- 0
        node <- NULL
        targetColumn <- JR.send(target, "jm_getColumn_0")
        targetRow <- JR.send(target, "jm_getRow_0")
        sizeX <- JR.alength(this$costArray)
        sizeY <- JR.alength(JR.aget(this$costArray, 0))
        {
            column <- 0
            while (column < sizeX) {
            {
                row <- 0
                while (row < sizeY) {
                discoveryCalculation <- JR.i64(JR.send(this$mathUtil, "jm_abs_1", JR.i32(column - targetColumn)) + JR.send(this$mathUtil, "jm_abs_1", JR.i32(row - targetRow)))
                node <- JR.aget(JR.aget(this$costArray, column), row)
                JR.set(JR.get(node, "pathFindingNodeCostInfoP"), "totalCostP", 0)
                JR.set(JR.get(node, "pathFindingNodeCostInfoP"), "costToEndP", discoveryCalculation)
                    row <- JR.i32(row + 1)
                }
            }
                column <- JR.i32(column + 1)
            }
        }
        startNode <- JR.aget(JR.aget(this$costArray, JR.send(start, "jm_getColumn_0")), JR.send(start, "jm_getRow_0"))
        JR.send(this$openPriorityQueue, "jm_add_1", startNode)
        JR.set(multipassState, "step", JR.i32(JR.get(multipassState, "step") + 1))
}
JR.defineMethod(PathFinder.jclass, "jm_findPathStart_3", PathFinder.jvm_findPathStart_3)

PathFinder.jvm_findPathEnd_3 <- function(this, start, target, multipassState) {
        geographicMapInterface <- this$geographicMapInterface
        basicGeographicMapCellPositionFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        allBinaryTiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        targetNode <- JR.aget(JR.aget(this$costArray, JR.send(target, "jm_getColumn_0")), JR.send(target, "jm_getRow_0"))
        current <- NULL
        total <- 0
        repeat {
            current <- JR.send(this$openPriorityQueue, "jm_poll_0")
            JR.send(this$closedSet, "jm_add_1", current)
            if (JR.equals(current, targetNode)) {
                return(JR.send(this, "jm_extractPath_2", start, current))
            }
            neighbor <- NULL
            neighborInfo <- NULL
            calculatedCost <- 0
            {
                column <- JR.i32(JR.send(JR.get(current, "geographicMapCellPosition"), "jm_getColumn_0") - 1)
                while (column < JR.i32(JR.send(JR.get(current, "geographicMapCellPosition"), "jm_getColumn_0") + 2)) {
                {
                    row <- JR.i32(JR.send(JR.get(current, "geographicMapCellPosition"), "jm_getRow_0") - 1)
                    while (row < JR.i32(JR.send(JR.get(current, "geographicMapCellPosition"), "jm_getRow_0") + 2)) {
                    if (column > 0 && row > 0 && column < JR.send(allBinaryTiledLayer, "jm_getColumns_0") && row < JR.send(allBinaryTiledLayer, "jm_getRows_0") && JR.send(geographicMapInterface, "jm_isOnMap_1", JR.send(basicGeographicMapCellPositionFactory, "jm_getAt_2", column, row))) {
                        neighbor <- JR.aget(JR.aget(this$costArray, column), row)
                        if (JR.send(this$closedSet, "jm_contains_1", neighbor)) {
                            { row <- JR.i32(row + 1); next }
                        }
                        neighborInfo <- JR.get(neighbor, "pathFindingNodeCostInfoP")
                        calculatedCost <- JR.i64(JR.i64(JR.get(neighborInfo, "costToEndP") + JR.get(neighborInfo, "costFromStartP")) + JR.get(JR.get(current, "pathFindingNodeCostInfoP"), "totalCostP"))
                        if (calculatedCost < JR.get(neighborInfo, "totalCostP") || !JR.send(this$openPriorityQueue, "jm_contains_1", neighbor)) {
                            JR.set(neighborInfo, "totalCostP", calculatedCost)
                            JR.set(neighbor, "parent", current)
                            if (!JR.send(this$openPriorityQueue, "jm_contains_1", neighbor)) {
                                if (JR.send(geographicMapInterface, "jm_isOfFourDirections_2", JR.get(current, "geographicMapCellPosition"), JR.get(neighbor, "geographicMapCellPosition"))) {
                                    JR.send(this$openPriorityQueue, "jm_add_1", neighbor)
                                }
                            }
                        }
                    }
                        row <- JR.i32(row + 1)
                    }
                }
                    column <- JR.i32(column + 1)
                }
            }
            total <- JR.i32(total + 1)
            if (total > 10) {
                return(JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))
            }
            if (!(!JR.send(this$openPriorityQueue, "jm_isEmpty_0"))) break
        }
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PathFinder.jclass, "jm_findPathEnd_3", PathFinder.jvm_findPathEnd_3)

PathFinder.jvm_extractPath_2 <- function(this, start, current) {
        path <- BasicArrayListD.jnew_0()
        while (!JR.same(JR.get(current, "parent"), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            JR.send(path, "jm_add_1", JR.get(current, "geographicMapCellPosition"))
            current <- JR.get(current, "parent")
        }
        JR.send(path, "jm_add_1", start)
        JR.send(this$basicArrayListUtil, "jm_reverse_1", path)
        return(path)
}
JR.defineMethod(PathFinder.jclass, "jm_extractPath_2", PathFinder.jvm_extractPath_2)



