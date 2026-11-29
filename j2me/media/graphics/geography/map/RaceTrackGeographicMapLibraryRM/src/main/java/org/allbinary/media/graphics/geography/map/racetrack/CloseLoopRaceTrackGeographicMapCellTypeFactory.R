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

CloseLoopRaceTrackGeographicMapCellTypeFactory.jclass <- JR.newClass("CloseLoopRaceTrackGeographicMapCellTypeFactory", function() RaceTrackGeographicMapCellTypeFactory.jclass, function() list(),
    list(), FALSE)
CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC <- NULL
CloseLoopRaceTrackGeographicMapCellTypeFactory.jclinitDone <- FALSE
CloseLoopRaceTrackGeographicMapCellTypeFactory.jclinit <- function() {
    if (!CloseLoopRaceTrackGeographicMapCellTypeFactory.jclinitDone) {
        CloseLoopRaceTrackGeographicMapCellTypeFactory.jclinitDone <<- TRUE
        CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC <<- CloseLoopRaceTrackGeographicMapCellTypeFactory.jnew_0()
    }
    invisible(NULL)
}
CloseLoopRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC <- function() { CloseLoopRaceTrackGeographicMapCellTypeFactory.jclinit(); CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC }
CloseLoopRaceTrackGeographicMapCellTypeFactory.jsetstatic_instanceC <- function(jvalue) { CloseLoopRaceTrackGeographicMapCellTypeFactory.jclinit(); CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC <<- jvalue; invisible(jvalue) }

CloseLoopRaceTrackGeographicMapCellTypeFactory.jfields <- function(this) {
    invisible(NULL)
}

CloseLoopRaceTrackGeographicMapCellTypeFactory.jinit_0 <- function(this) {
    RaceTrackGeographicMapCellTypeFactory.jinit_0(this)
    CloseLoopRaceTrackGeographicMapCellTypeFactory.jfields(this)
        this$EMPTY_CELL_TYPE <- JR.get(EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0(), "EMPTY_CELL_TYPE")
        this$EASY_CELL_TYPE <- this$EMPTY_CELL_TYPE
        this$FINISH_LINE_ROAD_CELL_TYPE <- this$START_LINE_ROAD_CELL_TYPE
    invisible(this)
}
CloseLoopRaceTrackGeographicMapCellTypeFactory.jnew_0 <- function() { this <- JR.newObject(CloseLoopRaceTrackGeographicMapCellTypeFactory.jclass); CloseLoopRaceTrackGeographicMapCellTypeFactory.jinit_0(this); this }

CloseLoopRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 <- function() {
        return(CloseLoopRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC())
}



