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
# package org.allbinary.media.graphics.geography.pathfinding

PathFindingNodeCostInfoFactory.jclass <- JR.newClass("PathFindingNodeCostInfoFactory", function() PathFindingNodeCostInfoFactoryBase.jclass, function() list(),
    list(pathFindingNodeCostInfoAdjacencyList = NULL), FALSE)
PathFindingNodeCostInfoFactory.jclinitDone <- FALSE
PathFindingNodeCostInfoFactory.jclinit <- function() {
    if (!PathFindingNodeCostInfoFactory.jclinitDone) {
        PathFindingNodeCostInfoFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathFindingNodeCostInfoFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PathFindingNodeCostInfoFactory.jinit_1 <- function(this, max) {
    PathFindingNodeCostInfoFactoryBase.jinit_0(this)
    PathFindingNodeCostInfoFactory.jfields(this)
        this$pathFindingNodeCostInfoAdjacencyList <- JR.newArray(NULL, max, max)
    invisible(this)
}
PathFindingNodeCostInfoFactory.jnew_1 <- function(jp1) { this <- JR.newObject(PathFindingNodeCostInfoFactory.jclass); PathFindingNodeCostInfoFactory.jinit_1(this, jp1); this }

PathFindingNodeCostInfoFactory.jvm_create_5 <- function(this, geographicMapInterface, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
        JR.send(this, "jm_getInstance_4", goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd)
}
JR.defineMethod(PathFindingNodeCostInfoFactory.jclass, "jm_create_5", PathFindingNodeCostInfoFactory.jvm_create_5)

PathFindingNodeCostInfoFactory.jvm_getInstance_4 <- function(this, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
        pathFindingNodeCostInfo <- JR.send(this, "jm_getInstance_2", goingToGeographicMapCellPosition, geographicMapCellPosition)
        if (is.null(pathFindingNodeCostInfo)) {
            pathFindingNodeCostInfo <- PathFindingNodeCostInfo.jnew_2(costFromStart, costToEnd)
            JR.send(pathFindingNodeCostInfo, "jm_setCalculatedTotalCost_0")
            JR.aset(JR.aget(this$pathFindingNodeCostInfoAdjacencyList, JR.send(geographicMapCellPosition, "jm_getId_0")), JR.send(goingToGeographicMapCellPosition, "jm_getId_0"), pathFindingNodeCostInfo)
        } else {
            JR.send(pathFindingNodeCostInfo, "jm_setCostFromStart_1", costFromStart)
            JR.send(pathFindingNodeCostInfo, "jm_setCostToEnd_1", costToEnd)
            JR.send(pathFindingNodeCostInfo, "jm_setCalculatedTotalCost_0")
        }
        return(pathFindingNodeCostInfo)
}
JR.defineMethod(PathFindingNodeCostInfoFactory.jclass, "jm_getInstance_4", PathFindingNodeCostInfoFactory.jvm_getInstance_4)

PathFindingNodeCostInfoFactory.jvm_getInstance_2 <- function(this, goingToFromGeographicMapCellPosition, geographicMapCellPosition) {
        return(JR.aget(JR.aget(this$pathFindingNodeCostInfoAdjacencyList, JR.send(geographicMapCellPosition, "jm_getId_0")), JR.send(goingToFromGeographicMapCellPosition, "jm_getId_0")))
}
JR.defineMethod(PathFindingNodeCostInfoFactory.jclass, "jm_getInstance_2", PathFindingNodeCostInfoFactory.jvm_getInstance_2)

PathFindingNodeCostInfoFactory.jvm_getTotalCost_3 <- function(this, geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition) {
        return(JR.get(JR.send(this, "jm_getInstance_2", comingFromGeographicMapCellPosition, geographicMapCellPosition), "totalCostP"))
}
JR.defineMethod(PathFindingNodeCostInfoFactory.jclass, "jm_getTotalCost_3", PathFindingNodeCostInfoFactory.jvm_getTotalCost_3)



