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

RaceTrackFrictionProperties.jclass <- JR.newClass("RaceTrackFrictionProperties", function() JObject.jclass, function() list(),
    list(ROAD_FRICTION_NOMINATOR = 0, GROUND_FRICTION_NOMINATOR = 0), FALSE)
RaceTrackFrictionProperties.jclinitDone <- FALSE
RaceTrackFrictionProperties.jclinit <- function() {
    if (!RaceTrackFrictionProperties.jclinitDone) {
        RaceTrackFrictionProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RaceTrackFrictionProperties.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RaceTrackFrictionProperties.jinit_2 <- function(this, roadFriction, groundFriction) {
    JObject.jinit_0(this)
    RaceTrackFrictionProperties.jfields(this)
        this$ROAD_FRICTION_NOMINATOR <- JR.i32(FrictionData.jm_getFrictionDenominator_0() - roadFriction)
        this$GROUND_FRICTION_NOMINATOR <- JR.i32(FrictionData.jm_getFrictionDenominator_0() - groundFriction)
    invisible(this)
}
RaceTrackFrictionProperties.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RaceTrackFrictionProperties.jclass); RaceTrackFrictionProperties.jinit_2(this, jp1, jp2); this }

RaceTrackFrictionProperties.jvm_getRoadFrictionNominator_0 <- function(this) {
        return(this$ROAD_FRICTION_NOMINATOR)
}
JR.defineMethod(RaceTrackFrictionProperties.jclass, "jm_getRoadFrictionNominator_0", RaceTrackFrictionProperties.jvm_getRoadFrictionNominator_0)

RaceTrackFrictionProperties.jvm_getGroundFrictionNominator_0 <- function(this) {
        return(this$GROUND_FRICTION_NOMINATOR)
}
JR.defineMethod(RaceTrackFrictionProperties.jclass, "jm_getGroundFrictionNominator_0", RaceTrackFrictionProperties.jvm_getGroundFrictionNominator_0)



