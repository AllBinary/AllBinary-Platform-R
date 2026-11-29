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

WaypointPathRunnable.jclass <- JR.newClass("WaypointPathRunnable", function() WaypointPathRunnableBase.jclass, function() list(),
    list(logUtil = NULL), FALSE)
WaypointPathRunnable.jclinitDone <- FALSE
WaypointPathRunnable.jclinit <- function() {
    if (!WaypointPathRunnable.jclinitDone) {
        WaypointPathRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WaypointPathRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

WaypointPathRunnable.jinit_0 <- function(this) {
    WaypointPathRunnableBase.jinit_0(this)
    WaypointPathRunnable.jfields(this)
    invisible(this)
}
WaypointPathRunnable.jnew_0 <- function() { this <- JR.newObject(WaypointPathRunnable.jclass); WaypointPathRunnable.jinit_0(this); this }

WaypointPathRunnable.jvm_run_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(JR.send(this$pathFindingLayer, "jm_getWaypointRunnableLogHelper_0"), "jm_start_1", this$pathFindingLayer)
            waypointBehavior <- JR.send(this$pathFindingLayer, "jm_getWaypointBehavior_0")
            geographicMapCellPosition <- JR.send(this$pathFindingLayer, "jm_getCurrentGeographicMapCellPosition_0")
            if (is.null(geographicMapCellPosition)) {
                JR.throw(Exception.jnew_1("Should never be running here"))
            }
            JR.send(waypointBehavior, "jm_setWaypointPathsList_1", JR.send(JR.send(JR.send(this$targetPathFindingLayer, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0"), "jm_getPathsListRunnable_1", geographicMapCellPosition))
            JR.send(JR.send(this$pathFindingLayer, "jm_getWaypointRunnableLogHelper_0"), "jm_end_1", this$pathFindingLayer)
            Thread.jm_sleep_1(JR.i64(15 + (JR.imul(this$priorityP, 2))))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
            JR.send(this, "jm_setRunning_1", FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WaypointPathRunnable.jclass, "jm_run_0", WaypointPathRunnable.jvm_run_0)

WaypointPathRunnable.jvm_isDone_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(WaypointPathRunnable.jclass, "jm_isDone_0", WaypointPathRunnable.jvm_isDone_0)



