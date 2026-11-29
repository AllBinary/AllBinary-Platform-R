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

Waypoint2LogHelper.jclass <- JR.newClass("Waypoint2LogHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
Waypoint2LogHelper.jcell_instance <- NULL
Waypoint2LogHelper.jclinitDone <- FALSE
Waypoint2LogHelper.jclinit <- function() {
    if (!Waypoint2LogHelper.jclinitDone) {
        Waypoint2LogHelper.jclinitDone <<- TRUE
        Waypoint2LogHelper.jcell_instance <<- Waypoint2LogHelper.jnew_0()
    }
    invisible(NULL)
}
Waypoint2LogHelper.jstatic_instance <- function() { Waypoint2LogHelper.jclinit(); Waypoint2LogHelper.jcell_instance }
Waypoint2LogHelper.jsetstatic_instance <- function(jvalue) { Waypoint2LogHelper.jclinit(); Waypoint2LogHelper.jcell_instance <<- jvalue; invisible(jvalue) }

Waypoint2LogHelper.jfields <- function(this) {
    invisible(NULL)
}
Waypoint2LogHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Waypoint2LogHelper.jfields(this)
    invisible(this)
}
Waypoint2LogHelper.jnew_0 <- function() { this <- JR.newObject(Waypoint2LogHelper.jclass); Waypoint2LogHelper.jinit_0(this); this }

Waypoint2LogHelper.jm_getInstance_0 <- function() {
        return(Waypoint2LogHelper.jstatic_instance())
}

Waypoint2LogHelper.jvm_initRange_3 <- function(this, associatedAdvancedRTSGameLayer, closeRange, sensorRange) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_initRange_3", Waypoint2LogHelper.jvm_initRange_3)

Waypoint2LogHelper.jvm_processPossibleTarget_6 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_processPossibleTarget_6", Waypoint2LogHelper.jvm_processPossibleTarget_6)

Waypoint2LogHelper.jvm_processSetTarget_4 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_processSetTarget_4", Waypoint2LogHelper.jvm_processSetTarget_4)

Waypoint2LogHelper.jvm_processPossibleTargetCloser_4 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_processPossibleTargetCloser_4", Waypoint2LogHelper.jvm_processPossibleTargetCloser_4)

Waypoint2LogHelper.jvm_setTarget_4 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_setTarget_4", Waypoint2LogHelper.jvm_setTarget_4)

Waypoint2LogHelper.jvm_setTargetPath_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_setTargetPath_1", Waypoint2LogHelper.jvm_setTargetPath_1)

Waypoint2LogHelper.jvm_setTargetPathIgnoreNewPath_2 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior2) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_setTargetPathIgnoreNewPath_2", Waypoint2LogHelper.jvm_setTargetPathIgnoreNewPath_2)

Waypoint2LogHelper.jvm_processWaypoint_4 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, targetLayer, size) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_processWaypoint_4", Waypoint2LogHelper.jvm_processWaypoint_4)

Waypoint2LogHelper.jvm_processWaypointTracked_2 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior2) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_processWaypointTracked_2", Waypoint2LogHelper.jvm_processWaypointTracked_2)

Waypoint2LogHelper.jvm_processWaypointTrackedVisit_2 <- function(this, associatedAdvancedRTSGameLayer, geographicMapCellPosition) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_processWaypointTrackedVisit_2", Waypoint2LogHelper.jvm_processWaypointTrackedVisit_2)

Waypoint2LogHelper.jvm_processWaypointTrackedWithoutProgress_2 <- function(this, associatedAdvancedRTSGameLayer, reason) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_processWaypointTrackedWithoutProgress_2", Waypoint2LogHelper.jvm_processWaypointTrackedWithoutProgress_2)

Waypoint2LogHelper.jvm_wander_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_wander_1", Waypoint2LogHelper.jvm_wander_1)

Waypoint2LogHelper.jvm_targetDestroyed_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_targetDestroyed_1", Waypoint2LogHelper.jvm_targetDestroyed_1)

Waypoint2LogHelper.jvm_processTargeting_3 <- function(this, associatedAdvancedRTSGameLayer, dx, dy) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_processTargeting_3", Waypoint2LogHelper.jvm_processTargeting_3)

Waypoint2LogHelper.jvm_processTargetingNonWayPoint_3 <- function(this, associatedAdvancedRTSGameLayer, dx, dy) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_processTargetingNonWayPoint_3", Waypoint2LogHelper.jvm_processTargetingNonWayPoint_3)

Waypoint2LogHelper.jvm_removeWaypoint_4 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_removeWaypoint_4", Waypoint2LogHelper.jvm_removeWaypoint_4)

Waypoint2LogHelper.jvm_removeWaypointList_3 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_removeWaypointList_3", Waypoint2LogHelper.jvm_removeWaypointList_3)

Waypoint2LogHelper.jvm_removeWaypointClear_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_removeWaypointClear_1", Waypoint2LogHelper.jvm_removeWaypointClear_1)

Waypoint2LogHelper.jvm_clearTarget_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_clearTarget_1", Waypoint2LogHelper.jvm_clearTarget_1)

Waypoint2LogHelper.jvm_addWaypointFromUser_2 <- function(this, associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_addWaypointFromUser_2", Waypoint2LogHelper.jvm_addWaypointFromUser_2)

Waypoint2LogHelper.jvm_targetMovedSoRetarget_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(Waypoint2LogHelper.jclass, "jm_targetMovedSoRetarget_1", Waypoint2LogHelper.jvm_targetMovedSoRetarget_1)



