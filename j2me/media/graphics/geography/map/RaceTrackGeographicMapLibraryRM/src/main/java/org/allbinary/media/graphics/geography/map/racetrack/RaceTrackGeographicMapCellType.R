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

RaceTrackGeographicMapCellType.jclass <- JR.newClass("RaceTrackGeographicMapCellType", function() GeographicMapCellType.jclass, function() list(),
    list(name = NULL, travelCost = 0), FALSE)
RaceTrackGeographicMapCellType.jclinitDone <- FALSE
RaceTrackGeographicMapCellType.jclinit <- function() {
    if (!RaceTrackGeographicMapCellType.jclinitDone) {
        RaceTrackGeographicMapCellType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RaceTrackGeographicMapCellType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RaceTrackGeographicMapCellType.jinit_4 <- function(this, name, type, travelCost, reset) {
        GeographicMapCellType.jinit_2(this, type, reset)
        RaceTrackGeographicMapCellType.jfields(this)
        this$name <- name
        this$travelCost <- travelCost
    invisible(this)
}
RaceTrackGeographicMapCellType.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(RaceTrackGeographicMapCellType.jclass); RaceTrackGeographicMapCellType.jinit_4(this, jp1, jp2, jp3, jp4); this }

RaceTrackGeographicMapCellType.jvm_getTravelCost_0 <- function(this) {
        return(this$travelCost)
}
JR.defineMethod(RaceTrackGeographicMapCellType.jclass, "jm_getTravelCost_0", RaceTrackGeographicMapCellType.jvm_getTravelCost_0)



