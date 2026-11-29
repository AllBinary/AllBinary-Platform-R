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

NormalRaceTrackGeographicMapCellTypeFactory.jclass <- JR.newClass("NormalRaceTrackGeographicMapCellTypeFactory", function() RaceTrackGeographicMapCellTypeFactory.jclass, function() list(),
    list(), FALSE)
NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC <- NULL
NormalRaceTrackGeographicMapCellTypeFactory.jclinitDone <- FALSE
NormalRaceTrackGeographicMapCellTypeFactory.jclinit <- function() {
    if (!NormalRaceTrackGeographicMapCellTypeFactory.jclinitDone) {
        NormalRaceTrackGeographicMapCellTypeFactory.jclinitDone <<- TRUE
        NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC <<- NormalRaceTrackGeographicMapCellTypeFactory.jnew_0()
    }
    invisible(NULL)
}
NormalRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC <- function() { NormalRaceTrackGeographicMapCellTypeFactory.jclinit(); NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC }
NormalRaceTrackGeographicMapCellTypeFactory.jsetstatic_instanceC <- function(jvalue) { NormalRaceTrackGeographicMapCellTypeFactory.jclinit(); NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC <<- jvalue; invisible(jvalue) }

NormalRaceTrackGeographicMapCellTypeFactory.jfields <- function(this) {
    invisible(NULL)
}

NormalRaceTrackGeographicMapCellTypeFactory.jinit_0 <- function(this) {
    RaceTrackGeographicMapCellTypeFactory.jinit_0(this)
    NormalRaceTrackGeographicMapCellTypeFactory.jfields(this)
        this$EMPTY_CELL_TYPE <- JR.get(EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0(), "EMPTY_CELL_TYPE")
        this$EASY_CELL_TYPE <- this$EMPTY_CELL_TYPE
        this$FINISH_LINE_ROAD_CELL_TYPE <- this$DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
    invisible(this)
}
NormalRaceTrackGeographicMapCellTypeFactory.jnew_0 <- function() { this <- JR.newObject(NormalRaceTrackGeographicMapCellTypeFactory.jclass); NormalRaceTrackGeographicMapCellTypeFactory.jinit_0(this); this }

NormalRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 <- function() {
        return(NormalRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC())
}



