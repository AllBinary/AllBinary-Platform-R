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

Waypoint2SelectedLogHelper.jclass <- JR.newClass("Waypoint2SelectedLogHelper", function() Waypoint2LogHelper.jclass, function() list(),
    list(logUtil = NULL, commonSeps = NULL, positionStrings = NULL, stringUtil = NULL, ENEMY_POSSIBLE_TARGET = NULL, CLOSE_RANGE = NULL, SENSOR_RANGE = NULL, ONLY_TARGETS = NULL, SHORTER_THAN_CURRENT_TARGET_DISTANCE = NULL, CURRENT_TARGET_DESTROYED = NULL, CURRENT_TARGET_NOT_AVAILABLE = NULL, PROCESS_POSSIBLE_TARGET = NULL), FALSE)
Waypoint2SelectedLogHelper.jcell_instanceC <- NULL
Waypoint2SelectedLogHelper.jclinitDone <- FALSE
Waypoint2SelectedLogHelper.jclinit <- function() {
    if (!Waypoint2SelectedLogHelper.jclinitDone) {
        Waypoint2SelectedLogHelper.jclinitDone <<- TRUE
        Waypoint2SelectedLogHelper.jcell_instanceC <<- Waypoint2SelectedLogHelper.jnew_0()
    }
    invisible(NULL)
}
Waypoint2SelectedLogHelper.jstatic_instanceC <- function() { Waypoint2SelectedLogHelper.jclinit(); Waypoint2SelectedLogHelper.jcell_instanceC }
Waypoint2SelectedLogHelper.jsetstatic_instanceC <- function(jvalue) { Waypoint2SelectedLogHelper.jclinit(); Waypoint2SelectedLogHelper.jcell_instanceC <<- jvalue; invisible(jvalue) }

Waypoint2SelectedLogHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$positionStrings <- PositionStrings.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$ENEMY_POSSIBLE_TARGET <- " Enemy Possible Target: "
    this$CLOSE_RANGE <- "closeRange: "
    this$SENSOR_RANGE <- " sensorRange: "
    this$ONLY_TARGETS <- " Only Targets: "
    this$SHORTER_THAN_CURRENT_TARGET_DISTANCE <- " isShorterThanCurrentTargetDistance: "
    this$CURRENT_TARGET_DESTROYED <- " isCurrentTargetDestroyed: "
    this$CURRENT_TARGET_NOT_AVAILABLE <- " isCurrentTargetNotAvailable: "
    this$PROCESS_POSSIBLE_TARGET <- "selected: processPossibleTarget1"
    invisible(NULL)
}
Waypoint2SelectedLogHelper.jinit_0 <- function(this) {
    Waypoint2LogHelper.jinit_0(this)
    Waypoint2SelectedLogHelper.jfields(this)
    invisible(this)
}
Waypoint2SelectedLogHelper.jnew_0 <- function() { this <- JR.newObject(Waypoint2SelectedLogHelper.jclass); Waypoint2SelectedLogHelper.jinit_0(this); this }

Waypoint2SelectedLogHelper.jm_getInstance_0 <- function() {
        return(Waypoint2SelectedLogHelper.jstatic_instanceC())
}

Waypoint2SelectedLogHelper.jvm_initRange_3 <- function(this, associatedAdvancedRTSGameLayer, closeRange, sensorRange) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", this$CLOSE_RANGE)
        JR.send(stringBuffer, "jm_appendint_1", closeRange)
        JR.send(stringBuffer, "jm_append_1", this$SENSOR_RANGE)
        JR.send(stringBuffer, "jm_appendint_1", sensorRange)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: initRange")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_initRange_3", Waypoint2SelectedLogHelper.jvm_initRange_3)

Waypoint2SelectedLogHelper.jvm_processPossibleTarget_6 <- function(this, associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed) {
        if (JR.send(waypointBehaviorBase, "jm_isWaypointListEmptyOrOnlyTargets_0") && JR.send(waypointBehaviorBase, "jm_isInSensorRange_2", layerInterface, anotherTargetDistance)) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
            JR.send(stringBuffer, "jm_append_1", this$ONLY_TARGETS)
            JR.send(stringBuffer, "jm_appendboolean_1", JR.send(waypointBehaviorBase, "jm_isWaypointListEmptyOrOnlyTargets_0"))
            JR.send(stringBuffer, "jm_append_1", this$SHORTER_THAN_CURRENT_TARGET_DISTANCE)
            JR.send(stringBuffer, "jm_appendboolean_1", isShorterThanCurrentTargetDistance)
            JR.send(stringBuffer, "jm_append_1", this$CURRENT_TARGET_DESTROYED)
            JR.send(stringBuffer, "jm_appendboolean_1", isCurrentTargetDestroyed)
            JR.send(stringBuffer, "jm_append_1", this$CURRENT_TARGET_NOT_AVAILABLE)
            JR.send(stringBuffer, "jm_appendboolean_1", (is.null(JR.send(waypointBehaviorBase, "jm_getCurrentTargetLayerInterface_0"))))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$PROCESS_POSSIBLE_TARGET)
        }
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_processPossibleTarget_6", Waypoint2SelectedLogHelper.jvm_processPossibleTarget_6)

Waypoint2SelectedLogHelper.jvm_processSetTarget_4 <- function(this, associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(waypointBehaviorBase, "jm_getCurrentTargetingStateString_0"))
        JR.send(stringBuffer, "jm_append_1", this$ENEMY_POSSIBLE_TARGET)
        JR.send(stringBuffer, "jm_append_1", JR.send(layerInterface, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " anotherTargetDistance: ")
        JR.send(stringBuffer, "jm_appendint_1", anotherTargetDistance)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: processPossibleTarget2")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_processSetTarget_4", Waypoint2SelectedLogHelper.jvm_processSetTarget_4)

Waypoint2SelectedLogHelper.jvm_processPossibleTargetCloser_4 <- function(this, associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(waypointBehaviorBase, "jm_getCurrentTargetingStateString_0"))
        JR.send(stringBuffer, "jm_append_1", this$ENEMY_POSSIBLE_TARGET)
        JR.send(stringBuffer, "jm_append_1", JR.send(layerInterface, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " anotherTargetDistance: ")
        JR.send(stringBuffer, "jm_appendint_1", anotherTargetDistance)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: processPossibleTarget3")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_processPossibleTargetCloser_4", Waypoint2SelectedLogHelper.jvm_processPossibleTargetCloser_4)

Waypoint2SelectedLogHelper.jvm_setTarget_4 <- function(this, associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(waypointBehaviorBase, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " targeting: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(layerInterface, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " at: ")
        JR.send(stringBuffer, "jm_appendint_1", anotherTargetDistance)
        JR.send(stringBuffer, "jm_append_1", " instead of: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(waypointBehaviorBase, "jm_getCurrentTargetingStateString_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: setTarget")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_setTarget_4", Waypoint2SelectedLogHelper.jvm_setTarget_4)

Waypoint2SelectedLogHelper.jvm_setTargetPath_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", "Target Destroyed", this, "selected: setTargetPath")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_setTargetPath_1", Waypoint2SelectedLogHelper.jvm_setTargetPath_1)

Waypoint2SelectedLogHelper.jvm_setTargetPathIgnoreNewPath_2 <- function(this, associatedAdvancedRTSGameLayer, waypointBehaviorBase) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Set Path To Target: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(waypointBehaviorBase, "jm_getCurrentTargetLayerInterface_0"), "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", JR.send(waypointBehaviorBase, "jm_getCurrentTargetLayerInterface_0")))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: setTargetPath")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_setTargetPathIgnoreNewPath_2", Waypoint2SelectedLogHelper.jvm_setTargetPathIgnoreNewPath_2)

Waypoint2SelectedLogHelper.jvm_processWaypoint_4 <- function(this, associatedAdvancedRTSGameLayer, waypointBehaviorBase, targetLayer, size) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Size: ")
        JR.send(stringBuffer, "jm_appendint_1", size)
        JR.send(stringBuffer, "jm_append_1", " Waypoint: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(targetLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Target: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", JR.send(waypointBehaviorBase, "jm_getCurrentTargetLayerInterface_0")))
        JR.send(stringBuffer, "jm_append_1", " isTrackingWaypoint: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(waypointBehaviorBase, "jm_isTrackingWaypoint_0"))
        JR.send(stringBuffer, "jm_append_1", " WaypointOverridesAttacking: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(waypointBehaviorBase, "jm_isWaypointOverridesAttacking_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: processWaypoint")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_processWaypoint_4", Waypoint2SelectedLogHelper.jvm_processWaypoint_4)

Waypoint2SelectedLogHelper.jvm_processWaypointTracked_2 <- function(this, associatedAdvancedRTSGameLayer, waypointBehaviorBase) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " currentPathGeographicMapCellPosition: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", JR.send(waypointBehaviorBase, "jm_getCurrentPathGeographicMapCellPosition_0")))
        JR.send(stringBuffer, "jm_append_1", " nextUnvisitedPathGeographicMapCellPosition: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", JR.send(waypointBehaviorBase, "jm_getNextUnvisitedPathGeographicMapCellPosition_0")))
        JR.send(stringBuffer, "jm_append_1", " Tracked: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", JR.send(JR.send(waypointBehaviorBase, "jm_getCurrentGeographicMapCellHistory_0"), "jm_getTracked_0")))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: processWaypoint")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_processWaypointTracked_2", Waypoint2SelectedLogHelper.jvm_processWaypointTracked_2)

Waypoint2SelectedLogHelper.jvm_processWaypointTrackedVisit_2 <- function(this, associatedAdvancedRTSGameLayer, geographicMapCellPosition) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Visited: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", geographicMapCellPosition))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: processWaypoint")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_processWaypointTrackedVisit_2", Waypoint2SelectedLogHelper.jvm_processWaypointTrackedVisit_2)

Waypoint2SelectedLogHelper.jvm_processWaypointTrackedWithoutProgress_2 <- function(this, associatedAdvancedRTSGameLayer, reason) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", reason)), this, "turnTo")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_processWaypointTrackedWithoutProgress_2", Waypoint2SelectedLogHelper.jvm_processWaypointTrackedWithoutProgress_2)

Waypoint2SelectedLogHelper.jvm_wander_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"), this, "wander")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_wander_1", Waypoint2SelectedLogHelper.jvm_wander_1)

Waypoint2SelectedLogHelper.jvm_targetDestroyed_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " Target Destroyed")), this, "selected: processTargeting")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_targetDestroyed_1", Waypoint2SelectedLogHelper.jvm_targetDestroyed_1)

Waypoint2SelectedLogHelper.jvm_processTargeting_3 <- function(this, associatedAdvancedRTSGameLayer, dx, dy) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$positionStrings, "DX_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", dx)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$positionStrings, "DY_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", dy)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: processTargeting")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_processTargeting_3", Waypoint2SelectedLogHelper.jvm_processTargeting_3)

Waypoint2SelectedLogHelper.jvm_processTargetingNonWayPoint_3 <- function(this, associatedAdvancedRTSGameLayer, dx, dy) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Targeting Non Waypoint ")
        JR.send(stringBuffer, "jm_append_1", JR.get(this$positionStrings, "DX_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", dx)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$positionStrings, "DY_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", dy)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: processTargeting")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_processTargetingNonWayPoint_3", Waypoint2SelectedLogHelper.jvm_processTargetingNonWayPoint_3)

Waypoint2SelectedLogHelper.jvm_removeWaypoint_4 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(unitWaypointBehavior2, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " remove: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(waypointLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " because: ")
        JR.send(stringBuffer, "jm_append_1", reason)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: removeWaypoint")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_removeWaypoint_4", Waypoint2SelectedLogHelper.jvm_removeWaypoint_4)

Waypoint2SelectedLogHelper.jvm_removeWaypointList_3 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(unitWaypointBehavior2, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Waypoints: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", list))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: removeWaypoint")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_removeWaypointList_3", Waypoint2SelectedLogHelper.jvm_removeWaypointList_3)

Waypoint2SelectedLogHelper.jvm_removeWaypointClear_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " Clearing removed waypoint")), this, "selected: removeWaypoint")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_removeWaypointClear_1", Waypoint2SelectedLogHelper.jvm_removeWaypointClear_1)

Waypoint2SelectedLogHelper.jvm_clearTarget_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " Cleared Target")), this, "selected: clearTarget")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_clearTarget_1", Waypoint2SelectedLogHelper.jvm_clearTarget_1)

Waypoint2SelectedLogHelper.jvm_addWaypointFromUser_2 <- function(this, associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Adding Waypoint to Selected: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(advancedRTSGameLayer, "jm_getName_0"))
        if (!is.null(JR.send(advancedRTSGameLayer, "jm_getParentLayer_0"))) {
            JR.send(stringBuffer, "jm_append_1", " With Parent: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(advancedRTSGameLayer, "jm_getParentLayer_0"), "jm_getName_0"))
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: onWaypointEvent")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_addWaypointFromUser_2", Waypoint2SelectedLogHelper.jvm_addWaypointFromUser_2)

Waypoint2SelectedLogHelper.jvm_targetMovedSoRetarget_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " - target moved so retargeting")), this, "turnTo")
}
JR.defineMethod(Waypoint2SelectedLogHelper.jclass, "jm_targetMovedSoRetarget_1", Waypoint2SelectedLogHelper.jvm_targetMovedSoRetarget_1)



