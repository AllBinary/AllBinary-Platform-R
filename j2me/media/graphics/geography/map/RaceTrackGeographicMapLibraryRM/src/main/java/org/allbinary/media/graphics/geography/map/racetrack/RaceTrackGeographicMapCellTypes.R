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

RaceTrackGeographicMapCellTypes.jclass <- JR.newClass("RaceTrackGeographicMapCellTypes", function() JObject.jclass, function() list(),
    list(BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = NULL, BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = NULL, TOP_LEFT_TURN_ROAD_CELL_TYPE = NULL, TOP_RIGHT_TURN_ROAD_CELL_TYPE = NULL, HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = NULL, VERTICAL_STRAIGHT_ROAD_CELL_TYPE = NULL, START_LINE_ROAD_CELL_TYPE = NULL, DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = NULL), FALSE)
RaceTrackGeographicMapCellTypes.jcell_instance <- NULL
RaceTrackGeographicMapCellTypes.jclinitDone <- FALSE
RaceTrackGeographicMapCellTypes.jclinit <- function() {
    if (!RaceTrackGeographicMapCellTypes.jclinitDone) {
        RaceTrackGeographicMapCellTypes.jclinitDone <<- TRUE
        RaceTrackGeographicMapCellTypes.jcell_instance <<- RaceTrackGeographicMapCellTypes.jnew_0()
    }
    invisible(NULL)
}
RaceTrackGeographicMapCellTypes.jstatic_instance <- function() { RaceTrackGeographicMapCellTypes.jclinit(); RaceTrackGeographicMapCellTypes.jcell_instance }
RaceTrackGeographicMapCellTypes.jsetstatic_instance <- function(jvalue) { RaceTrackGeographicMapCellTypes.jclinit(); RaceTrackGeographicMapCellTypes.jcell_instance <<- jvalue; invisible(jvalue) }

RaceTrackGeographicMapCellTypes.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RaceTrackGeographicMapCellTypes.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RaceTrackGeographicMapCellTypes.jfields(this)
        this$BOTTOM_LEFT_TURN_ROAD_CELL_TYPE <- RaceTrackGeographicMapCellType.jnew_4("Bottom Left Turn", 1, 1, 0)
        this$BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE <- RaceTrackGeographicMapCellType.jnew_4("Bottom Right Turn", 2, 1, 0)
        this$TOP_LEFT_TURN_ROAD_CELL_TYPE <- RaceTrackGeographicMapCellType.jnew_4("Top Left Turn", 3, 1, 0)
        this$TOP_RIGHT_TURN_ROAD_CELL_TYPE <- RaceTrackGeographicMapCellType.jnew_4("Top Right Turne", 4, 1, 0)
        this$HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE <- RaceTrackGeographicMapCellType.jnew_4("Horizontal Straight", 5, 1, 0)
        this$VERTICAL_STRAIGHT_ROAD_CELL_TYPE <- RaceTrackGeographicMapCellType.jnew_4("Vertical Straight", 6, 1, 0)
        this$START_LINE_ROAD_CELL_TYPE <- RaceTrackGeographicMapCellType.jnew_4("Start Line", 7, 1, 0)
        this$DEFAULT_FINISH_LINE_ROAD_CELL_TYPE <- RaceTrackGeographicMapCellType.jnew_4("Finish Line", 8, 1, 0)
    invisible(this)
}
RaceTrackGeographicMapCellTypes.jnew_0 <- function() { this <- JR.newObject(RaceTrackGeographicMapCellTypes.jclass); RaceTrackGeographicMapCellTypes.jinit_0(this); this }

RaceTrackGeographicMapCellTypes.jm_getInstance_0 <- function() {
        return(RaceTrackGeographicMapCellTypes.jstatic_instance())
}



