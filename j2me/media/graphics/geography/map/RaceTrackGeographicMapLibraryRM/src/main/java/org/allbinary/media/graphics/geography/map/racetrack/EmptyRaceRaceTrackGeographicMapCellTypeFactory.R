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

EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclass <- JR.newClass("EmptyRaceRaceTrackGeographicMapCellTypeFactory", function() RaceTrackGeographicMapCellTypeFactory.jclass, function() list(),
    list(), FALSE)
EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC <- NULL
EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinitDone <- FALSE
EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinit <- function() {
    if (!EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinitDone) {
        EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinitDone <<- TRUE
        EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC <<- EmptyRaceRaceTrackGeographicMapCellTypeFactory.jnew_0()
    }
    invisible(NULL)
}
EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC <- function() { EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinit(); EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC }
EmptyRaceRaceTrackGeographicMapCellTypeFactory.jsetstatic_instanceC <- function(jvalue) { EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclinit(); EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC <<- jvalue; invisible(jvalue) }

EmptyRaceRaceTrackGeographicMapCellTypeFactory.jfields <- function(this) {
    invisible(NULL)
}

EmptyRaceRaceTrackGeographicMapCellTypeFactory.jinit_0 <- function(this) {
    RaceTrackGeographicMapCellTypeFactory.jinit_0(this)
    EmptyRaceRaceTrackGeographicMapCellTypeFactory.jfields(this)
        commonStrings <- CommonStrings.jm_getInstance_0()
        this$EMPTY_CELL_TYPE <- RaceTrackGeographicMapCellType.jnew_4(JR.get(commonStrings, "EMPTY"), 0, JR.get(PathFindingNodeCostInfoData.jm_getInstance_0(), "MAX_NODE_COST"), 1)
        this$EASY_CELL_TYPE <- RaceTrackGeographicMapCellType.jnew_4("Easy", 19, 1, 0)
        this$FINISH_LINE_ROAD_CELL_TYPE <- this$DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
    invisible(this)
}
EmptyRaceRaceTrackGeographicMapCellTypeFactory.jnew_0 <- function() { this <- JR.newObject(EmptyRaceRaceTrackGeographicMapCellTypeFactory.jclass); EmptyRaceRaceTrackGeographicMapCellTypeFactory.jinit_0(this); this }

EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 <- function() {
        return(EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC())
}



