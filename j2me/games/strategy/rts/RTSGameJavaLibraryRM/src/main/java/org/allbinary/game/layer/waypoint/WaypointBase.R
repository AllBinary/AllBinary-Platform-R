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

WaypointBase.jclass <- JR.newClass("WaypointBase", function() JObject.jclass, function() list(EventListenerInterface.jclass),
    list(connectedWaypointList = NULL, sound = NULL, allBinaryGameLayerManagerP = NULL), FALSE)
WaypointBase.jcell_NULL_WAYPOINT_BASE <- NULL
WaypointBase.jclinitDone <- FALSE
WaypointBase.jclinit <- function() {
    if (!WaypointBase.jclinitDone) {
        WaypointBase.jclinitDone <<- TRUE
        WaypointBase.jcell_NULL_WAYPOINT_BASE <<- WaypointBase.jnew_1(NoSound.jm_getInstance_0())
    }
    invisible(NULL)
}
WaypointBase.jstatic_NULL_WAYPOINT_BASE <- function() { WaypointBase.jclinit(); WaypointBase.jcell_NULL_WAYPOINT_BASE }
WaypointBase.jsetstatic_NULL_WAYPOINT_BASE <- function(jvalue) { WaypointBase.jclinit(); WaypointBase.jcell_NULL_WAYPOINT_BASE <<- jvalue; invisible(jvalue) }

WaypointBase.jfields <- function(this) {
    this$connectedWaypointList <- BasicArrayListD.jnew_0()
    invisible(NULL)
    this$allBinaryGameLayerManagerP <- AllBinaryGameLayerManager.jm_getNullInstance_0()
    invisible(NULL)
}

WaypointBase.jinit_1 <- function(this, sound) {
    JObject.jinit_0(this)
    WaypointBase.jfields(this)
        this$sound <- sound
    invisible(this)
}
WaypointBase.jnew_1 <- function(jp1) { this <- JR.newObject(WaypointBase.jclass); WaypointBase.jinit_1(this, jp1); this }

WaypointBase.jvm_getSound_0 <- function(this) {
        return(this$sound)
}
JR.defineMethod(WaypointBase.jclass, "jm_getSound_0", WaypointBase.jvm_getSound_0)

WaypointBase.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        this$allBinaryGameLayerManagerP <- allBinaryGameLayerManager
}
JR.defineMethod(WaypointBase.jclass, "jm_setAllBinaryGameLayerManager_1", WaypointBase.jvm_setAllBinaryGameLayerManager_1)

WaypointBase.jvm_getConnectedWaypointList_0 <- function(this) {
        return(this$connectedWaypointList)
}
JR.defineMethod(WaypointBase.jclass, "jm_getConnectedWaypointList_0", WaypointBase.jvm_getConnectedWaypointList_0)

WaypointBase.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(WaypointBase.jclass, "jm_onEvent_1", WaypointBase.jvm_onEvent_1)

WaypointBase.jvm_getPathFindingInfo_1 <- function(this, geographicMapCellPosition) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBase.jclass, "jm_getPathFindingInfo_1", WaypointBase.jvm_getPathFindingInfo_1)

WaypointBase.jvm_getPathsList_3 <- function(this, geographicMapCellPosition, pathFindingInfo, multipassState) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBase.jclass, "jm_getPathsList_3", WaypointBase.jvm_getPathsList_3)

WaypointBase.jvm_getPathsListRunnable_1 <- function(this, geographicMapCellPosition) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBase.jclass, "jm_getPathsListRunnable_1", WaypointBase.jvm_getPathsListRunnable_1)

WaypointBase.jvm_getPathsListFromCacheOnly_1 <- function(this, geographicMapCellPosition) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WaypointBase.jclass, "jm_getPathsListFromCacheOnly_1", WaypointBase.jvm_getPathsListFromCacheOnly_1)

WaypointBase.jvm_visit_1 <- function(this, unitLayer) {
}
JR.defineMethod(WaypointBase.jclass, "jm_visit_1", WaypointBase.jvm_visit_1)

WaypointBase.jvm_reset_0 <- function(this) {
}
JR.defineMethod(WaypointBase.jclass, "jm_reset_0", WaypointBase.jvm_reset_0)

WaypointBase.jvm_getType_0 <- function(this) {
        return(0)
}
JR.defineMethod(WaypointBase.jclass, "jm_getType_0", WaypointBase.jvm_getType_0)



