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

RaceTrackGeographicMapCellTypeFactory.jclass <- JR.newClass("RaceTrackGeographicMapCellTypeFactory", function() GeographicMapCellTypeFactory.jclass, function() list(),
    list(EMPTY_CELL_TYPE = NULL, EASY_CELL_TYPE = NULL, BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = NULL, BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = NULL, TOP_LEFT_TURN_ROAD_CELL_TYPE = NULL, TOP_RIGHT_TURN_ROAD_CELL_TYPE = NULL, HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = NULL, VERTICAL_STRAIGHT_ROAD_CELL_TYPE = NULL, START_LINE_ROAD_CELL_TYPE = NULL, DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = NULL, FINISH_LINE_ROAD_CELL_TYPE = NULL), FALSE)
RaceTrackGeographicMapCellTypeFactory.jcell_instanceC <- NULL
RaceTrackGeographicMapCellTypeFactory.jclinitDone <- FALSE
RaceTrackGeographicMapCellTypeFactory.jclinit <- function() {
    if (!RaceTrackGeographicMapCellTypeFactory.jclinitDone) {
        RaceTrackGeographicMapCellTypeFactory.jclinitDone <<- TRUE
        RaceTrackGeographicMapCellTypeFactory.jcell_instanceC <<- RaceTrackGeographicMapCellTypeFactory.jnew_0()
    }
    invisible(NULL)
}
RaceTrackGeographicMapCellTypeFactory.jstatic_instanceC <- function() { RaceTrackGeographicMapCellTypeFactory.jclinit(); RaceTrackGeographicMapCellTypeFactory.jcell_instanceC }
RaceTrackGeographicMapCellTypeFactory.jsetstatic_instanceC <- function(jvalue) { RaceTrackGeographicMapCellTypeFactory.jclinit(); RaceTrackGeographicMapCellTypeFactory.jcell_instanceC <<- jvalue; invisible(jvalue) }

RaceTrackGeographicMapCellTypeFactory.jfields <- function(this) {
    this$EMPTY_CELL_TYPE <- GeographicMapCellType.jnew_2(0, JR.i32(-1))
    this$EASY_CELL_TYPE <- this$EMPTY_CELL_TYPE
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$FINISH_LINE_ROAD_CELL_TYPE <- GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE()
    invisible(NULL)
}

RaceTrackGeographicMapCellTypeFactory.jinit_0 <- function(this) {
    GeographicMapCellTypeFactory.jinit_0(this)
    RaceTrackGeographicMapCellTypeFactory.jfields(this)
        raceTrackGeographicMapCellTypes <- RaceTrackGeographicMapCellTypes.jm_getInstance_0()
        this$BOTTOM_LEFT_TURN_ROAD_CELL_TYPE <- JR.get(raceTrackGeographicMapCellTypes, "BOTTOM_LEFT_TURN_ROAD_CELL_TYPE")
        this$BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE <- JR.get(raceTrackGeographicMapCellTypes, "BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE")
        this$TOP_LEFT_TURN_ROAD_CELL_TYPE <- JR.get(raceTrackGeographicMapCellTypes, "TOP_LEFT_TURN_ROAD_CELL_TYPE")
        this$TOP_RIGHT_TURN_ROAD_CELL_TYPE <- JR.get(raceTrackGeographicMapCellTypes, "TOP_RIGHT_TURN_ROAD_CELL_TYPE")
        this$HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE <- JR.get(raceTrackGeographicMapCellTypes, "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE")
        this$VERTICAL_STRAIGHT_ROAD_CELL_TYPE <- JR.get(raceTrackGeographicMapCellTypes, "VERTICAL_STRAIGHT_ROAD_CELL_TYPE")
        this$START_LINE_ROAD_CELL_TYPE <- JR.get(raceTrackGeographicMapCellTypes, "START_LINE_ROAD_CELL_TYPE")
        this$DEFAULT_FINISH_LINE_ROAD_CELL_TYPE <- JR.get(raceTrackGeographicMapCellTypes, "DEFAULT_FINISH_LINE_ROAD_CELL_TYPE")
    invisible(this)
}
RaceTrackGeographicMapCellTypeFactory.jnew_0 <- function() { this <- JR.newObject(RaceTrackGeographicMapCellTypeFactory.jclass); RaceTrackGeographicMapCellTypeFactory.jinit_0(this); this }

RaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 <- function() {
        return(RaceTrackGeographicMapCellTypeFactory.jstatic_instanceC())
}

RaceTrackGeographicMapCellTypeFactory.jvm_getStartType_0 <- function(this) {
        return(JR.send(this$START_LINE_ROAD_CELL_TYPE, "jm_getType_0"))
}
JR.defineMethod(RaceTrackGeographicMapCellTypeFactory.jclass, "jm_getStartType_0", RaceTrackGeographicMapCellTypeFactory.jvm_getStartType_0)

RaceTrackGeographicMapCellTypeFactory.jvm_getEndType_0 <- function(this) {
        return(JR.send(this$FINISH_LINE_ROAD_CELL_TYPE, "jm_getType_0"))
}
JR.defineMethod(RaceTrackGeographicMapCellTypeFactory.jclass, "jm_getEndType_0", RaceTrackGeographicMapCellTypeFactory.jvm_getEndType_0)

RaceTrackGeographicMapCellTypeFactory.jvm_getEmptyType_0 <- function(this) {
        return(JR.send(this$EMPTY_CELL_TYPE, "jm_getType_0"))
}
JR.defineMethod(RaceTrackGeographicMapCellTypeFactory.jclass, "jm_getEmptyType_0", RaceTrackGeographicMapCellTypeFactory.jvm_getEmptyType_0)

RaceTrackGeographicMapCellTypeFactory.jvm_isPath_1 <- function(this, cellType) {
        if (!JR.same(cellType, this$EMPTY_CELL_TYPE) && !JR.same(cellType, this$EASY_CELL_TYPE)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(RaceTrackGeographicMapCellTypeFactory.jclass, "jm_isPath_1", RaceTrackGeographicMapCellTypeFactory.jvm_isPath_1)



