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

RaceTrackRoadsGeographicMapCellHistoryFactory.jclass <- JR.newClass("RaceTrackRoadsGeographicMapCellHistoryFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory <- NULL
RaceTrackRoadsGeographicMapCellHistoryFactory.jclinitDone <- FALSE
RaceTrackRoadsGeographicMapCellHistoryFactory.jclinit <- function() {
    if (!RaceTrackRoadsGeographicMapCellHistoryFactory.jclinitDone) {
        RaceTrackRoadsGeographicMapCellHistoryFactory.jclinitDone <<- TRUE
        RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory <<- GeographicMapCellHistory.jnew_0()
    }
    invisible(NULL)
}
RaceTrackRoadsGeographicMapCellHistoryFactory.jstatic_geographicMapCellHistory <- function() { RaceTrackRoadsGeographicMapCellHistoryFactory.jclinit(); RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory }
RaceTrackRoadsGeographicMapCellHistoryFactory.jsetstatic_geographicMapCellHistory <- function(jvalue) { RaceTrackRoadsGeographicMapCellHistoryFactory.jclinit(); RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory <<- jvalue; invisible(jvalue) }

RaceTrackRoadsGeographicMapCellHistoryFactory.jfields <- function(this) {
    invisible(NULL)
}

RaceTrackRoadsGeographicMapCellHistoryFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RaceTrackRoadsGeographicMapCellHistoryFactory.jfields(this)
    invisible(this)
}
RaceTrackRoadsGeographicMapCellHistoryFactory.jnew_0 <- function() { this <- JR.newObject(RaceTrackRoadsGeographicMapCellHistoryFactory.jclass); RaceTrackRoadsGeographicMapCellHistoryFactory.jinit_0(this); this }

RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0 <- function() {
        return(RaceTrackRoadsGeographicMapCellHistoryFactory.jstatic_geographicMapCellHistory())
}



