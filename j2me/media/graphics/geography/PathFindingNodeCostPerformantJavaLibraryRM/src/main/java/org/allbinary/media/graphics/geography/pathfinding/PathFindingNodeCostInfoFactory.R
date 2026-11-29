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
    list(), FALSE)
PathFindingNodeCostInfoFactory.jclinitDone <- FALSE
PathFindingNodeCostInfoFactory.jclinit <- function() {
    if (!PathFindingNodeCostInfoFactory.jclinitDone) {
        PathFindingNodeCostInfoFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathFindingNodeCostInfoFactory.jfields <- function(this) {
    invisible(NULL)
}

PathFindingNodeCostInfoFactory.jinit_1 <- function(this, max) {
    PathFindingNodeCostInfoFactoryBase.jinit_0(this)
    PathFindingNodeCostInfoFactory.jfields(this)
    invisible(this)
}
PathFindingNodeCostInfoFactory.jnew_1 <- function(jp1) { this <- JR.newObject(PathFindingNodeCostInfoFactory.jclass); PathFindingNodeCostInfoFactory.jinit_1(this, jp1); this }

PathFindingNodeCostInfoFactory.jvm_create_5 <- function(this, geographicMapInterface, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
}
JR.defineMethod(PathFindingNodeCostInfoFactory.jclass, "jm_create_5", PathFindingNodeCostInfoFactory.jvm_create_5)

PathFindingNodeCostInfoFactory.jvm_getTotalCost_3 <- function(this, geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition) {
        geographicMapCellType <- JR.send(geographicMapInterface, "jm_getCellTypeAt_1", comingFromGeographicMapCellPosition)
        geographicMapCellType2 <- JR.send(geographicMapInterface, "jm_getCellTypeAt_1", geographicMapCellPosition)
        raceTrackGeographicMapCellType <- geographicMapCellType
        raceTrackGeographicMapCellType2 <- geographicMapCellType2
        return(JR.i64(JR.send(raceTrackGeographicMapCellType, "jm_getTravelCost_0") + JR.send(raceTrackGeographicMapCellType2, "jm_getTravelCost_0")))
}
JR.defineMethod(PathFindingNodeCostInfoFactory.jclass, "jm_getTotalCost_3", PathFindingNodeCostInfoFactory.jvm_getTotalCost_3)



