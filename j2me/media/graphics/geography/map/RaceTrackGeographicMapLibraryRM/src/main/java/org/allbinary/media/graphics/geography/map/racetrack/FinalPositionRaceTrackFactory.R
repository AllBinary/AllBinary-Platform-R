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

FinalPositionRaceTrackFactory.jclass <- JR.newClass("FinalPositionRaceTrackFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
FinalPositionRaceTrackFactory.jcell_FIRST_POSITION <- 0
FinalPositionRaceTrackFactory.jcell_index <- 0
FinalPositionRaceTrackFactory.jclinitDone <- FALSE
FinalPositionRaceTrackFactory.jclinit <- function() {
    if (!FinalPositionRaceTrackFactory.jclinitDone) {
        FinalPositionRaceTrackFactory.jclinitDone <<- TRUE
        FinalPositionRaceTrackFactory.jcell_FIRST_POSITION <<- 1
        FinalPositionRaceTrackFactory.jcell_index <<- FinalPositionRaceTrackFactory.jstatic_FIRST_POSITION()
    }
    invisible(NULL)
}
FinalPositionRaceTrackFactory.jstatic_FIRST_POSITION <- function() { FinalPositionRaceTrackFactory.jclinit(); FinalPositionRaceTrackFactory.jcell_FIRST_POSITION }
FinalPositionRaceTrackFactory.jsetstatic_FIRST_POSITION <- function(jvalue) { FinalPositionRaceTrackFactory.jclinit(); FinalPositionRaceTrackFactory.jcell_FIRST_POSITION <<- jvalue; invisible(jvalue) }
FinalPositionRaceTrackFactory.jstatic_index <- function() { FinalPositionRaceTrackFactory.jclinit(); FinalPositionRaceTrackFactory.jcell_index }
FinalPositionRaceTrackFactory.jsetstatic_index <- function(jvalue) { FinalPositionRaceTrackFactory.jclinit(); FinalPositionRaceTrackFactory.jcell_index <<- jvalue; invisible(jvalue) }

FinalPositionRaceTrackFactory.jfields <- function(this) {
    invisible(NULL)
}

FinalPositionRaceTrackFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FinalPositionRaceTrackFactory.jfields(this)
    invisible(this)
}
FinalPositionRaceTrackFactory.jnew_0 <- function() { this <- JR.newObject(FinalPositionRaceTrackFactory.jclass); FinalPositionRaceTrackFactory.jinit_0(this); this }

FinalPositionRaceTrackFactory.jm_getInstance_0 <- function() {
        return({ jvalue <- FinalPositionRaceTrackFactory.jstatic_index(); FinalPositionRaceTrackFactory.jsetstatic_index(JR.i32(jvalue + 1)); jvalue })
}

FinalPositionRaceTrackFactory.jm_reset_0 <- function() {
        FinalPositionRaceTrackFactory.jsetstatic_index(FinalPositionRaceTrackFactory.jstatic_FIRST_POSITION())
}



