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
# package org.allbinary.media.graphics.geography.pathfinding

GeographicMapCellPathHistoryInfo.jclass <- JR.newClass("GeographicMapCellPathHistoryInfo", function() JObject.jclass, function() list(),
    list(previousGeographicMapCellPosition = NULL, previousOnPathGeographicMapCellPosition = NULL, nextUnvisitedOnPathGeographicMapCellPosition = NULL, nextOnPathGeographicMapCellPosition = NULL, nextChosenOnPathGeographicMapCellPosition = NULL), FALSE)
GeographicMapCellPathHistoryInfo.jclinitDone <- FALSE
GeographicMapCellPathHistoryInfo.jclinit <- function() {
    if (!GeographicMapCellPathHistoryInfo.jclinitDone) {
        GeographicMapCellPathHistoryInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeographicMapCellPathHistoryInfo.jfields <- function(this) {
    this$previousGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    this$previousOnPathGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    this$nextUnvisitedOnPathGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    this$nextOnPathGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    this$nextChosenOnPathGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    invisible(NULL)
}
GeographicMapCellPathHistoryInfo.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeographicMapCellPathHistoryInfo.jfields(this)
    invisible(this)
}
GeographicMapCellPathHistoryInfo.jnew_0 <- function() { this <- JR.newObject(GeographicMapCellPathHistoryInfo.jclass); GeographicMapCellPathHistoryInfo.jinit_0(this); this }

GeographicMapCellPathHistoryInfo.jvm_getPreviousGeographicMapCellPosition_0 <- function(this) {
        return(this$previousGeographicMapCellPosition)
}
JR.defineMethod(GeographicMapCellPathHistoryInfo.jclass, "jm_getPreviousGeographicMapCellPosition_0", GeographicMapCellPathHistoryInfo.jvm_getPreviousGeographicMapCellPosition_0)

GeographicMapCellPathHistoryInfo.jvm_setPreviousGeographicMapCellPosition_1 <- function(this, previousGeographicMapCellPosition) {
        this$previousGeographicMapCellPosition <- previousGeographicMapCellPosition
}
JR.defineMethod(GeographicMapCellPathHistoryInfo.jclass, "jm_setPreviousGeographicMapCellPosition_1", GeographicMapCellPathHistoryInfo.jvm_setPreviousGeographicMapCellPosition_1)

GeographicMapCellPathHistoryInfo.jvm_getPreviousOnPathGeographicMapCellPosition_0 <- function(this) {
        return(this$previousOnPathGeographicMapCellPosition)
}
JR.defineMethod(GeographicMapCellPathHistoryInfo.jclass, "jm_getPreviousOnPathGeographicMapCellPosition_0", GeographicMapCellPathHistoryInfo.jvm_getPreviousOnPathGeographicMapCellPosition_0)

GeographicMapCellPathHistoryInfo.jvm_setPreviousOnPathGeographicMapCellPosition_1 <- function(this, previousOnPathGeographicMapCellPosition) {
        this$previousOnPathGeographicMapCellPosition <- previousOnPathGeographicMapCellPosition
}
JR.defineMethod(GeographicMapCellPathHistoryInfo.jclass, "jm_setPreviousOnPathGeographicMapCellPosition_1", GeographicMapCellPathHistoryInfo.jvm_setPreviousOnPathGeographicMapCellPosition_1)

GeographicMapCellPathHistoryInfo.jvm_getNextUnvisitedOnPathGeographicMapCellPosition_0 <- function(this) {
        return(this$nextUnvisitedOnPathGeographicMapCellPosition)
}
JR.defineMethod(GeographicMapCellPathHistoryInfo.jclass, "jm_getNextUnvisitedOnPathGeographicMapCellPosition_0", GeographicMapCellPathHistoryInfo.jvm_getNextUnvisitedOnPathGeographicMapCellPosition_0)

GeographicMapCellPathHistoryInfo.jvm_setNextUnvisitedOnPathGeographicMapCellPosition_1 <- function(this, nextUnvisitedOnPathGeographicMapCellPosition) {
        this$nextUnvisitedOnPathGeographicMapCellPosition <- nextUnvisitedOnPathGeographicMapCellPosition
}
JR.defineMethod(GeographicMapCellPathHistoryInfo.jclass, "jm_setNextUnvisitedOnPathGeographicMapCellPosition_1", GeographicMapCellPathHistoryInfo.jvm_setNextUnvisitedOnPathGeographicMapCellPosition_1)

GeographicMapCellPathHistoryInfo.jvm_getNextOnPathGeographicMapCellPosition_0 <- function(this) {
        return(this$nextOnPathGeographicMapCellPosition)
}
JR.defineMethod(GeographicMapCellPathHistoryInfo.jclass, "jm_getNextOnPathGeographicMapCellPosition_0", GeographicMapCellPathHistoryInfo.jvm_getNextOnPathGeographicMapCellPosition_0)

GeographicMapCellPathHistoryInfo.jvm_setNextOnPathGeographicMapCellPosition_1 <- function(this, nextOnPathGeographicMapCellPosition) {
        this$nextOnPathGeographicMapCellPosition <- nextOnPathGeographicMapCellPosition
}
JR.defineMethod(GeographicMapCellPathHistoryInfo.jclass, "jm_setNextOnPathGeographicMapCellPosition_1", GeographicMapCellPathHistoryInfo.jvm_setNextOnPathGeographicMapCellPosition_1)

GeographicMapCellPathHistoryInfo.jvm_getNextChosenOnPathGeographicMapCellPosition_0 <- function(this) {
        return(this$nextChosenOnPathGeographicMapCellPosition)
}
JR.defineMethod(GeographicMapCellPathHistoryInfo.jclass, "jm_getNextChosenOnPathGeographicMapCellPosition_0", GeographicMapCellPathHistoryInfo.jvm_getNextChosenOnPathGeographicMapCellPosition_0)

GeographicMapCellPathHistoryInfo.jvm_setNextChosenOnPathGeographicMapCellPosition_1 <- function(this, nextChosenOnPathGeographicMapCellPosition) {
        this$nextChosenOnPathGeographicMapCellPosition <- nextChosenOnPathGeographicMapCellPosition
}
JR.defineMethod(GeographicMapCellPathHistoryInfo.jclass, "jm_setNextChosenOnPathGeographicMapCellPosition_1", GeographicMapCellPathHistoryInfo.jvm_setNextChosenOnPathGeographicMapCellPosition_1)



