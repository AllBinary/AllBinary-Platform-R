# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

WaypointBehaviorBase.jclass <- JR.newClass("WaypointBehaviorBase", function() JObject.jclass, function() list(TickableInterface.jclass),
    list(ownedWaypointList = NULL, waypointOverridesAttacking = FALSE, waypoint = NULL, steeringVisitorList = NULL), FALSE)
WaypointBehaviorBase.jclinitDone <- FALSE
WaypointBehaviorBase.jclinit <- function() {
    if (!WaypointBehaviorBase.jclinitDone) {
        WaypointBehaviorBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WaypointBehaviorBase.jfields <- function(this) {
    invisible(NULL)
    this$waypointOverridesAttacking <- TRUE
    this$waypoint <- WaypointBase.jstatic_NULL_WAYPOINT_BASE()
    this$steeringVisitorList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

WaypointBehaviorBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WaypointBehaviorBase.jfields(this)
        this$ownedWaypointList <- BasicArrayListS.jnew_1(1)
    invisible(this)
}
WaypointBehaviorBase.jnew_0 <- function() { this <- JR.newObject(WaypointBehaviorBase.jclass); WaypointBehaviorBase.jinit_0(this); this }

WaypointBehaviorBase.jvm_getName_0 <- function(this) {
        return(JR.className(this))
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_getName_0", WaypointBehaviorBase.jvm_getName_0)

WaypointBehaviorBase.jvm_isRunning_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_isRunning_0", WaypointBehaviorBase.jvm_isRunning_0)

WaypointBehaviorBase.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_processTick_1", WaypointBehaviorBase.jvm_processTick_1)

WaypointBehaviorBase.jvm_getOwnedWaypointList_0 <- function(this) {
        return(this$ownedWaypointList)
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_getOwnedWaypointList_0", WaypointBehaviorBase.jvm_getOwnedWaypointList_0)

WaypointBehaviorBase.jvm_getWaypoint_0 <- function(this) {
        return(this$waypoint)
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_getWaypoint_0", WaypointBehaviorBase.jvm_getWaypoint_0)

WaypointBehaviorBase.jvm_setWaypoint_1 <- function(this, waypoint) {
        this$waypoint <- waypoint
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_setWaypoint_1", WaypointBehaviorBase.jvm_setWaypoint_1)

WaypointBehaviorBase.jvm_getSteeringVisitorList_0 <- function(this) {
        return(this$steeringVisitorList)
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_getSteeringVisitorList_0", WaypointBehaviorBase.jvm_getSteeringVisitorList_0)

WaypointBehaviorBase.jvm_getMovementLogicAsString_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_getMovementLogicAsString_0", WaypointBehaviorBase.jvm_getMovementLogicAsString_0)

WaypointBehaviorBase.jvm_isWaypointListEmptyOrOnlyTargets_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_isWaypointListEmptyOrOnlyTargets_0", WaypointBehaviorBase.jvm_isWaypointListEmptyOrOnlyTargets_0)

WaypointBehaviorBase.jvm_isInSensorRange_2 <- function(this, layerInterface, targetDistance) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_isInSensorRange_2", WaypointBehaviorBase.jvm_isInSensorRange_2)

WaypointBehaviorBase.jvm_getCurrentTargetLayerInterface_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_getCurrentTargetLayerInterface_0", WaypointBehaviorBase.jvm_getCurrentTargetLayerInterface_0)

WaypointBehaviorBase.jvm_getCurrentTargetingStateString_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_getCurrentTargetingStateString_0", WaypointBehaviorBase.jvm_getCurrentTargetingStateString_0)

WaypointBehaviorBase.jvm_isTrackingWaypoint_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_isTrackingWaypoint_0", WaypointBehaviorBase.jvm_isTrackingWaypoint_0)

WaypointBehaviorBase.jvm_getCurrentPathGeographicMapCellPosition_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_getCurrentPathGeographicMapCellPosition_0", WaypointBehaviorBase.jvm_getCurrentPathGeographicMapCellPosition_0)

WaypointBehaviorBase.jvm_getCurrentGeographicMapCellHistory_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_getCurrentGeographicMapCellHistory_0", WaypointBehaviorBase.jvm_getCurrentGeographicMapCellHistory_0)

WaypointBehaviorBase.jvm_isWaypointOverridesAttacking_0 <- function(this) {
        return(this$waypointOverridesAttacking)
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_isWaypointOverridesAttacking_0", WaypointBehaviorBase.jvm_isWaypointOverridesAttacking_0)

WaypointBehaviorBase.jvm_getNextUnvisitedPathGeographicMapCellPosition_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_getNextUnvisitedPathGeographicMapCellPosition_0", WaypointBehaviorBase.jvm_getNextUnvisitedPathGeographicMapCellPosition_0)

WaypointBehaviorBase.jvm_needToMove_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_needToMove_0", WaypointBehaviorBase.jvm_needToMove_0)

WaypointBehaviorBase.jvm_setWaypointPathsList_1 <- function(this, waypointPathsList) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_setWaypointPathsList_1", WaypointBehaviorBase.jvm_setWaypointPathsList_1)

WaypointBehaviorBase.jvm_getWaypointPathsList_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_getWaypointPathsList_0", WaypointBehaviorBase.jvm_getWaypointPathsList_0)

WaypointBehaviorBase.jvm_setTarget_1 <- function(this, layerInterface) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_setTarget_1", WaypointBehaviorBase.jvm_setTarget_1)

WaypointBehaviorBase.jvm_setTargetWithDistance_2 <- function(this, layerInterface, anotherTargetDistance) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_setTargetWithDistance_2", WaypointBehaviorBase.jvm_setTargetWithDistance_2)

WaypointBehaviorBase.jvm_clearTarget_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_clearTarget_0", WaypointBehaviorBase.jvm_clearTarget_0)

WaypointBehaviorBase.jvm_updatePathOnTargetMove_1 <- function(this, reason) {
}
JR.defineMethod(WaypointBehaviorBase.jclass, "jm_updatePathOnTargetMove_1", WaypointBehaviorBase.jvm_updatePathOnTargetMove_1)



