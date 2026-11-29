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

MultipassWaypointPathRunnable.jclass <- JR.newClass("MultipassWaypointPathRunnable", function() WaypointPathRunnableBase.jclass, function() list(),
    list(logUtil = NULL, basicArrayListUtil = NULL, multipassState = NULL, done = FALSE, list = NULL, pathFindingInfo = NULL, FIRST_RUNNABLE = NULL, SECOND_RUNNABLE = NULL, END_RUNNABLE = NULL, ALREADY_ENDED_RUNNABLE = NULL, currentPassRunnable = NULL), FALSE)
MultipassWaypointPathRunnable.jclinitDone <- FALSE
MultipassWaypointPathRunnable.jclinit <- function() {
    if (!MultipassWaypointPathRunnable.jclinitDone) {
        MultipassWaypointPathRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipassWaypointPathRunnable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    this$multipassState <- MultipassState.jnew_0()
    this$done <- FALSE
    this$list <- JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0")
    this$pathFindingInfo <- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    this$FIRST_RUNNABLE <- MultipassWaypointPathRunnable_FirstRunnable.jnew_1(this)
    this$SECOND_RUNNABLE <- MultipassWaypointPathRunnable_SecondRunnable.jnew_1(this)
    this$END_RUNNABLE <- MultipassWaypointPathRunnable_EndRunnable.jnew_1(this)
    this$ALREADY_ENDED_RUNNABLE <- local({
        jaclass <- JR.newClass("MultipassWaypointPathRunnable$Anonymous", function() ARunnable.jclass, function() list(), list(), FALSE)
        JR.defineMethod(jaclass, "jm_run_0", function(this) {
            JR.throw(RuntimeException.jnew_0())
})
        jself <- JR.newObject(jaclass)
        jself$.jouter <- this
        ARunnable.jinit_0(jself)
        jself
    })
    this$currentPassRunnable <- this$FIRST_RUNNABLE
    invisible(NULL)
}

MultipassWaypointPathRunnable.jinit_0 <- function(this) {
    WaypointPathRunnableBase.jinit_0(this)
    MultipassWaypointPathRunnable.jfields(this)
    invisible(this)
}
MultipassWaypointPathRunnable.jnew_0 <- function() { this <- JR.newObject(MultipassWaypointPathRunnable.jclass); MultipassWaypointPathRunnable.jinit_0(this); this }

MultipassWaypointPathRunnable.jvm_setRunning_1 <- function(this, isRunning) {
        this$runningP <- isRunning
        if (this$runningP) {
            JR.send(this, "jm_reset_0")
            this$done <- FALSE
        }
}
JR.defineMethod(MultipassWaypointPathRunnable.jclass, "jm_setRunning_1", MultipassWaypointPathRunnable.jvm_setRunning_1)

MultipassWaypointPathRunnable.jvm_run_0 <- function(this) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            JR.send(this$currentPassRunnable, "jm_run_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
            JR.send(this, "jm_setRunning_1", FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MultipassWaypointPathRunnable.jclass, "jm_run_0", MultipassWaypointPathRunnable.jvm_run_0)

MultipassWaypointPathRunnable.jvm_reset2_0 <- function(this) {
        JR.set(this$multipassState, "step", 0)
        JR.set(this$multipassState, "iteration", 0)
        JR.set(this$multipassState, "iteration2", 0)
        this$pathFindingInfo <- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
}
JR.defineMethod(MultipassWaypointPathRunnable.jclass, "jm_reset2_0", MultipassWaypointPathRunnable.jvm_reset2_0)

MultipassWaypointPathRunnable.jvm_finish_0 <- function(this) {
        JR.send(this, "jm_reset2_0")
        this$currentPassRunnable <- this$ALREADY_ENDED_RUNNABLE
        this$done <- TRUE
}
JR.defineMethod(MultipassWaypointPathRunnable.jclass, "jm_finish_0", MultipassWaypointPathRunnable.jvm_finish_0)

MultipassWaypointPathRunnable.jvm_isDone_0 <- function(this) {
        return(this$done)
}
JR.defineMethod(MultipassWaypointPathRunnable.jclass, "jm_isDone_0", MultipassWaypointPathRunnable.jvm_isDone_0)

MultipassWaypointPathRunnable.jvm_reset_0 <- function(this) {
        JR.send(this, "jm_reset2_0")
        this$currentPassRunnable <- this$FIRST_RUNNABLE
        this$done <- FALSE
}
JR.defineMethod(MultipassWaypointPathRunnable.jclass, "jm_reset_0", MultipassWaypointPathRunnable.jvm_reset_0)

MultipassWaypointPathRunnable.jvm_processFirstRunnable_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(JR.send(this$pathFindingLayer, "jm_getWaypointRunnableLogHelper_0"), "jm_start_1", this$pathFindingLayer)
            JR.send(this, "jm_reset2_0")
            geographicMapCellPosition <- JR.send(this$pathFindingLayer, "jm_getCurrentGeographicMapCellPosition_0")
            if (is.null(geographicMapCellPosition)) {
                JR.throw(Exception.jnew_1("Should never be running here"))
            }
            this$pathFindingInfo <- JR.send(JR.send(JR.send(this$targetPathFindingLayer, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0"), "jm_getPathFindingInfo_1", geographicMapCellPosition)
            localPathFindingInfo <- this$pathFindingInfo
            this$list <- JR.send(JR.send(JR.send(this$targetPathFindingLayer, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0"), "jm_getPathsList_3", geographicMapCellPosition, localPathFindingInfo, this$multipassState)
            if (!JR.same(this$list, JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))) {
                JR.send(this$END_RUNNABLE, "jm_run_0")
            } else {
                this$currentPassRunnable <- this$SECOND_RUNNABLE
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
            JR.send(this, "jm_setRunning_1", FALSE)
            JR.send(this, "jm_finish_0")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MultipassWaypointPathRunnable.jclass, "jm_processFirstRunnable_0", MultipassWaypointPathRunnable.jvm_processFirstRunnable_0)

MultipassWaypointPathRunnable.jvm_processSecondRunnable_0 <- function(this) {
        jcaught1 <- tryCatch({
            geographicMapCellPosition <- JR.send(this$pathFindingLayer, "jm_getCurrentGeographicMapCellPosition_0")
            localPathFindingInfo <- this$pathFindingInfo
            this$list <- JR.send(JR.send(JR.send(this$targetPathFindingLayer, "jm_getWaypointBehavior_0"), "jm_getWaypoint_0"), "jm_getPathsList_3", geographicMapCellPosition, localPathFindingInfo, this$multipassState)
            if (!JR.same(this$list, JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))) {
                JR.send(this$END_RUNNABLE, "jm_run_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "RUN"), e)
            JR.send(this, "jm_setRunning_1", FALSE)
            JR.send(this, "jm_finish_0")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MultipassWaypointPathRunnable.jclass, "jm_processSecondRunnable_0", MultipassWaypointPathRunnable.jvm_processSecondRunnable_0)

MultipassWaypointPathRunnable.jvm_processEndRunnable_0 <- function(this) {
        jcaught1 <- tryCatch({
            waypointBehavior <- JR.send(this$pathFindingLayer, "jm_getWaypointBehavior_0")
            JR.send(waypointBehavior, "jm_setWaypointPathsList_1", this$list)
            JR.send(JR.send(this$pathFindingLayer, "jm_getWaypointRunnableLogHelper_0"), "jm_end_1", this$pathFindingLayer)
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
        JR.send(this, "jm_finish_0")
}
JR.defineMethod(MultipassWaypointPathRunnable.jclass, "jm_processEndRunnable_0", MultipassWaypointPathRunnable.jvm_processEndRunnable_0)

MultipassWaypointPathRunnable_FirstRunnable.jclass <- JR.newClass("MultipassWaypointPathRunnable_FirstRunnable", function() ARunnable.jclass, function() list(),
    list(multipassWaypointPathRunnable = NULL), FALSE)
MultipassWaypointPathRunnable_FirstRunnable.jclinitDone <- FALSE
MultipassWaypointPathRunnable_FirstRunnable.jclinit <- function() {
    if (!MultipassWaypointPathRunnable_FirstRunnable.jclinitDone) {
        MultipassWaypointPathRunnable_FirstRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipassWaypointPathRunnable_FirstRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

MultipassWaypointPathRunnable_FirstRunnable.jinit_1 <- function(this, multipassWaypointPathRunnable) {
        ARunnable.jinit_0(this)
        MultipassWaypointPathRunnable_FirstRunnable.jfields(this)
            this$multipassWaypointPathRunnable <- multipassWaypointPathRunnable
        invisible(this)
}
MultipassWaypointPathRunnable_FirstRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(MultipassWaypointPathRunnable_FirstRunnable.jclass); MultipassWaypointPathRunnable_FirstRunnable.jinit_1(this, jp1); this }

MultipassWaypointPathRunnable_FirstRunnable.jvm_run_0 <- function(this) {
            JR.send(this$multipassWaypointPathRunnable, "jm_processFirstRunnable_0")
}
JR.defineMethod(MultipassWaypointPathRunnable_FirstRunnable.jclass, "jm_run_0", MultipassWaypointPathRunnable_FirstRunnable.jvm_run_0)


#    private boolean first = true;
MultipassWaypointPathRunnable_SecondRunnable.jclass <- JR.newClass("MultipassWaypointPathRunnable_SecondRunnable", function() ARunnable.jclass, function() list(),
    list(multipassWaypointPathRunnable = NULL), FALSE)
MultipassWaypointPathRunnable_SecondRunnable.jclinitDone <- FALSE
MultipassWaypointPathRunnable_SecondRunnable.jclinit <- function() {
    if (!MultipassWaypointPathRunnable_SecondRunnable.jclinitDone) {
        MultipassWaypointPathRunnable_SecondRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipassWaypointPathRunnable_SecondRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

MultipassWaypointPathRunnable_SecondRunnable.jinit_1 <- function(this, multipassWaypointPathRunnable) {
        ARunnable.jinit_0(this)
        MultipassWaypointPathRunnable_SecondRunnable.jfields(this)
            this$multipassWaypointPathRunnable <- multipassWaypointPathRunnable
        invisible(this)
}
MultipassWaypointPathRunnable_SecondRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(MultipassWaypointPathRunnable_SecondRunnable.jclass); MultipassWaypointPathRunnable_SecondRunnable.jinit_1(this, jp1); this }

MultipassWaypointPathRunnable_SecondRunnable.jvm_run_0 <- function(this) {
            JR.send(this$multipassWaypointPathRunnable, "jm_processSecondRunnable_0")
}
JR.defineMethod(MultipassWaypointPathRunnable_SecondRunnable.jclass, "jm_run_0", MultipassWaypointPathRunnable_SecondRunnable.jvm_run_0)


MultipassWaypointPathRunnable_EndRunnable.jclass <- JR.newClass("MultipassWaypointPathRunnable_EndRunnable", function() ARunnable.jclass, function() list(),
    list(multipassWaypointPathRunnable = NULL), FALSE)
MultipassWaypointPathRunnable_EndRunnable.jclinitDone <- FALSE
MultipassWaypointPathRunnable_EndRunnable.jclinit <- function() {
    if (!MultipassWaypointPathRunnable_EndRunnable.jclinitDone) {
        MultipassWaypointPathRunnable_EndRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipassWaypointPathRunnable_EndRunnable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

MultipassWaypointPathRunnable_EndRunnable.jinit_1 <- function(this, multipassWaypointPathRunnable) {
        ARunnable.jinit_0(this)
        MultipassWaypointPathRunnable_EndRunnable.jfields(this)
            this$multipassWaypointPathRunnable <- multipassWaypointPathRunnable
        invisible(this)
}
MultipassWaypointPathRunnable_EndRunnable.jnew_1 <- function(jp1) { this <- JR.newObject(MultipassWaypointPathRunnable_EndRunnable.jclass); MultipassWaypointPathRunnable_EndRunnable.jinit_1(this, jp1); this }

MultipassWaypointPathRunnable_EndRunnable.jvm_run_0 <- function(this) {
            JR.send(this$multipassWaypointPathRunnable, "jm_processEndRunnable_0")
}
JR.defineMethod(MultipassWaypointPathRunnable_EndRunnable.jclass, "jm_run_0", MultipassWaypointPathRunnable_EndRunnable.jvm_run_0)




