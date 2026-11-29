# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer.waypoint

WaypointLogHelper.jclass <- JR.newClass("WaypointLogHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
WaypointLogHelper.jcell_instance <- NULL
WaypointLogHelper.jclinitDone <- FALSE
WaypointLogHelper.jclinit <- function() {
    if (!WaypointLogHelper.jclinitDone) {
        WaypointLogHelper.jclinitDone <<- TRUE
        WaypointLogHelper.jcell_instance <<- WaypointLogHelper.jnew_0()
    }
    invisible(NULL)
}
WaypointLogHelper.jstatic_instance <- function() { WaypointLogHelper.jclinit(); WaypointLogHelper.jcell_instance }
WaypointLogHelper.jsetstatic_instance <- function(jvalue) { WaypointLogHelper.jclinit(); WaypointLogHelper.jcell_instance <<- jvalue; invisible(jvalue) }

WaypointLogHelper.jfields <- function(this) {
    invisible(NULL)
}
WaypointLogHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WaypointLogHelper.jfields(this)
    invisible(this)
}
WaypointLogHelper.jnew_0 <- function() { this <- JR.newObject(WaypointLogHelper.jclass); WaypointLogHelper.jinit_0(this); this }

WaypointLogHelper.jm_getInstance_0 <- function() {
        return(WaypointLogHelper.jstatic_instance())
}

WaypointLogHelper.jvm_onWaypointEvent_2 <- function(this, associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
}
JR.defineMethod(WaypointLogHelper.jclass, "jm_onWaypointEvent_2", WaypointLogHelper.jvm_onWaypointEvent_2)

WaypointLogHelper.jvm_addWaypointFromBuilding_2 <- function(this, associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
}
JR.defineMethod(WaypointLogHelper.jclass, "jm_addWaypointFromBuilding_2", WaypointLogHelper.jvm_addWaypointFromBuilding_2)

WaypointLogHelper.jvm_addWaypointFromBuildingList_3 <- function(this, associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list) {
}
JR.defineMethod(WaypointLogHelper.jclass, "jm_addWaypointFromBuildingList_3", WaypointLogHelper.jvm_addWaypointFromBuildingList_3)

WaypointLogHelper.jvm_insertWaypoint_4 <- function(this, associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName) {
}
JR.defineMethod(WaypointLogHelper.jclass, "jm_insertWaypoint_4", WaypointLogHelper.jvm_insertWaypoint_4)

WaypointLogHelper.jvm_insertWaypointList_5 <- function(this, associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list) {
}
JR.defineMethod(WaypointLogHelper.jclass, "jm_insertWaypointList_5", WaypointLogHelper.jvm_insertWaypointList_5)

WaypointLogHelper.jvm_setRandomGeographicMapCellHistoryList_2 <- function(this, associatedAdvancedRTSGameLayer, pathsList) {
}
JR.defineMethod(WaypointLogHelper.jclass, "jm_setRandomGeographicMapCellHistoryList_2", WaypointLogHelper.jvm_setRandomGeographicMapCellHistoryList_2)

WaypointLogHelper.jvm_moveAwayFromBuilding_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(WaypointLogHelper.jclass, "jm_moveAwayFromBuilding_1", WaypointLogHelper.jvm_moveAwayFromBuilding_1)

WaypointLogHelper.jvm_needToMove_2 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior) {
}
JR.defineMethod(WaypointLogHelper.jclass, "jm_needToMove_2", WaypointLogHelper.jvm_needToMove_2)

WaypointLogHelper.jvm_setRandomGeographicMapCellHistory_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(WaypointLogHelper.jclass, "jm_setRandomGeographicMapCellHistory_1", WaypointLogHelper.jvm_setRandomGeographicMapCellHistory_1)

WaypointLogHelper.jvm_setCurrentPathGeographicMapCellPosition_3 <- function(this, associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition) {
}
JR.defineMethod(WaypointLogHelper.jclass, "jm_setCurrentPathGeographicMapCellPosition_3", WaypointLogHelper.jvm_setCurrentPathGeographicMapCellPosition_3)

WaypointLogHelper.jvm_setNextUnvisitedPathGeographicMapCellPosition_3 <- function(this, associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition) {
}
JR.defineMethod(WaypointLogHelper.jclass, "jm_setNextUnvisitedPathGeographicMapCellPosition_3", WaypointLogHelper.jvm_setNextUnvisitedPathGeographicMapCellPosition_3)



