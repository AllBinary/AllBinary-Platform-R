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
# package org.allbinary.media.graphics.geography.map.racetrack

RaceTrackStartPointUtil.jclass <- JR.newClass("RaceTrackStartPointUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
RaceTrackStartPointUtil.jclinitDone <- FALSE
RaceTrackStartPointUtil.jclinit <- function() {
    if (!RaceTrackStartPointUtil.jclinitDone) {
        RaceTrackStartPointUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RaceTrackStartPointUtil.jfields <- function(this) {
    invisible(NULL)
}
RaceTrackStartPointUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RaceTrackStartPointUtil.jfields(this)
    invisible(this)
}
RaceTrackStartPointUtil.jnew_0 <- function() { this <- JR.newObject(RaceTrackStartPointUtil.jclass); RaceTrackStartPointUtil.jinit_0(this); this }

RaceTrackStartPointUtil.jm_get_3 <- function(geographicMapInterface, pathFindingInfo, index) {
        list <- JR.send(pathFindingInfo, "jm_getStartPathFindingNodeList_0")
        startPathFindingNode <- JR.send(list, "jm_get_1", index)
        geographicMapCellPosition <- JR.get(startPathFindingNode, "geographicMapCellPosition")
        point <- JR.send(geographicMapCellPosition, "jm_getPoint_0")
        return(JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.send(point, "jm_getX_0"), JR.i32(JR.send(point, "jm_getY_0") + JR.send(JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getHalfCellHeight_0"))))
}



