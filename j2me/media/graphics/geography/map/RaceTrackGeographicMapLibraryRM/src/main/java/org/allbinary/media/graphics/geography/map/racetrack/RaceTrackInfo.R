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

RaceTrackInfo.jclass <- JR.newClass("RaceTrackInfo", function() JObject.jclass, function() list(),
    list(id = NULL, name = NULL, raceTrackFrictionProperties = NULL, foregroundBasicColor = NULL, backgroundBasicColor = NULL, qualifyTime = 0, worstContinuePosition = 0, totalLaps = 0), FALSE)
RaceTrackInfo.jclinitDone <- FALSE
RaceTrackInfo.jclinit <- function() {
    if (!RaceTrackInfo.jclinitDone) {
        RaceTrackInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RaceTrackInfo.jfields <- function(this) {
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

RaceTrackInfo.jinit_8 <- function(this, id, name, raceTrackFrictionProperties, foregroundBasicColor, backgroundBasicColor, qualifyTime, worstContinuePosition, totalLaps) {
    JObject.jinit_0(this)
    RaceTrackInfo.jfields(this)
        this$id <- id
        this$name <- name
        this$raceTrackFrictionProperties <- raceTrackFrictionProperties
        this$backgroundBasicColor <- backgroundBasicColor
        this$foregroundBasicColor <- foregroundBasicColor
        this$qualifyTime <- qualifyTime
        this$worstContinuePosition <- worstContinuePosition
        this$totalLaps <- totalLaps
    invisible(this)
}
RaceTrackInfo.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(RaceTrackInfo.jclass); RaceTrackInfo.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }

RaceTrackInfo.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_getId_0", RaceTrackInfo.jvm_getId_0)

RaceTrackInfo.jvm_setId_1 <- function(this, id) {
        this$id <- id
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_setId_1", RaceTrackInfo.jvm_setId_1)

RaceTrackInfo.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_getName_0", RaceTrackInfo.jvm_getName_0)

RaceTrackInfo.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_setName_1", RaceTrackInfo.jvm_setName_1)

RaceTrackInfo.jvm_getQualifyTime_0 <- function(this) {
        return(this$qualifyTime)
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_getQualifyTime_0", RaceTrackInfo.jvm_getQualifyTime_0)

RaceTrackInfo.jvm_setQualifyTime_1 <- function(this, qualifyTime) {
        this$qualifyTime <- qualifyTime
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_setQualifyTime_1", RaceTrackInfo.jvm_setQualifyTime_1)

RaceTrackInfo.jvm_getWorstContinuePosition_0 <- function(this) {
        return(this$worstContinuePosition)
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_getWorstContinuePosition_0", RaceTrackInfo.jvm_getWorstContinuePosition_0)

RaceTrackInfo.jvm_setWorstContinuePosition_1 <- function(this, worstContinuePosition) {
        this$worstContinuePosition <- worstContinuePosition
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_setWorstContinuePosition_1", RaceTrackInfo.jvm_setWorstContinuePosition_1)

RaceTrackInfo.jvm_getTotalLaps_0 <- function(this) {
        return(this$totalLaps)
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_getTotalLaps_0", RaceTrackInfo.jvm_getTotalLaps_0)

RaceTrackInfo.jvm_setTotalLaps_1 <- function(this, totalLaps) {
        this$totalLaps <- totalLaps
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_setTotalLaps_1", RaceTrackInfo.jvm_setTotalLaps_1)

RaceTrackInfo.jvm_getForegroundBasicColor_0 <- function(this) {
        return(this$foregroundBasicColor)
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_getForegroundBasicColor_0", RaceTrackInfo.jvm_getForegroundBasicColor_0)

RaceTrackInfo.jvm_setForegroundBasicColor_1 <- function(this, foregroundBasicColor) {
        this$foregroundBasicColor <- foregroundBasicColor
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_setForegroundBasicColor_1", RaceTrackInfo.jvm_setForegroundBasicColor_1)

RaceTrackInfo.jvm_getBackgroundBasicColor_0 <- function(this) {
        return(this$backgroundBasicColor)
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_getBackgroundBasicColor_0", RaceTrackInfo.jvm_getBackgroundBasicColor_0)

RaceTrackInfo.jvm_setBackgroundBasicColor_1 <- function(this, backgroundBasicColor) {
        this$backgroundBasicColor <- backgroundBasicColor
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_setBackgroundBasicColor_1", RaceTrackInfo.jvm_setBackgroundBasicColor_1)

RaceTrackInfo.jvm_getRaceTrackFrictionProperties_0 <- function(this) {
        return(this$raceTrackFrictionProperties)
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_getRaceTrackFrictionProperties_0", RaceTrackInfo.jvm_getRaceTrackFrictionProperties_0)

RaceTrackInfo.jvm_setRaceTrackFrictionProperties_1 <- function(this, raceTrackFrictionProperties) {
        this$raceTrackFrictionProperties <- raceTrackFrictionProperties
}
JR.defineMethod(RaceTrackInfo.jclass, "jm_setRaceTrackFrictionProperties_1", RaceTrackInfo.jvm_setRaceTrackFrictionProperties_1)



