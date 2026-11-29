# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.input.form

AssignWaypointsUtil.jclass <- JR.newClass("AssignWaypointsUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, WAYPOINT_EVENT = NULL), FALSE)
AssignWaypointsUtil.jcell_instance <- NULL
AssignWaypointsUtil.jclinitDone <- FALSE
AssignWaypointsUtil.jclinit <- function() {
    if (!AssignWaypointsUtil.jclinitDone) {
        AssignWaypointsUtil.jclinitDone <<- TRUE
        AssignWaypointsUtil.jcell_instance <<- AssignWaypointsUtil.jnew_0()
    }
    invisible(NULL)
}
AssignWaypointsUtil.jstatic_instance <- function() { AssignWaypointsUtil.jclinit(); AssignWaypointsUtil.jcell_instance }
AssignWaypointsUtil.jsetstatic_instance <- function(jvalue) { AssignWaypointsUtil.jclinit(); AssignWaypointsUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AssignWaypointsUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$WAYPOINT_EVENT <- RTSLayerEvent.jnew_1(NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())
    invisible(NULL)
}
AssignWaypointsUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AssignWaypointsUtil.jfields(this)
    invisible(this)
}
AssignWaypointsUtil.jnew_0 <- function() { this <- JR.newObject(AssignWaypointsUtil.jclass); AssignWaypointsUtil.jinit_0(this); this }

AssignWaypointsUtil.jm_getInstance_0 <- function() {
        return(AssignWaypointsUtil.jstatic_instance())
}

AssignWaypointsUtil.jvm_set_2 <- function(this, unitLayer, ownerAdvancedRTSGameLayer) {
        jcaught1 <- tryCatch({
            list <- JR.send(JR.send(ownerAdvancedRTSGameLayer, "jm_getWaypointBehavior_0"), "jm_getOwnedWaypointList_0")
            unitWaypointBehavior <- JR.send(unitLayer, "jm_getWaypointBehavior_0")
            {
                index <- JR.i32(JR.send(list, "jm_size_0") - 1)
                while (index >= 0) {
                ownedWaypointLayer <- JR.send(list, "jm_get_1", index)
                JR.send(this$WAYPOINT_EVENT, "jm_setRtsLayer_1", ownedWaypointLayer)
                JR.send(unitWaypointBehavior, "jm_onWaypointEvent_1", this$WAYPOINT_EVENT)
                    index <- JR.i32(index - 1)
                }
            }
            waypointLayer <- JR.send(PrimaryWaypointHelper.jm_getInstance_0(), "jm_getWaypointLayer_0")
            if (!JR.same(waypointLayer, NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER())) {
                JR.send(this$WAYPOINT_EVENT, "jm_setRtsLayer_1", waypointLayer)
                JR.send(unitWaypointBehavior, "jm_onWaypointEvent_1", this$WAYPOINT_EVENT)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "set", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AssignWaypointsUtil.jclass, "jm_set_2", AssignWaypointsUtil.jvm_set_2)



