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
# package org.allbinary.game.layer

WaypointPathRunnableBase.jclass <- JR.newClass("WaypointPathRunnableBase", function() JObject.jclass, function() list(RunnableInterface.jclass, PriorityRunnable.jclass),
    list(layerDistanceUtil = NULL, pathFindingLayer = NULL, targetPathFindingLayer = NULL, priorityP = 0, runningP = FALSE), FALSE)
WaypointPathRunnableBase.jclinitDone <- FALSE
WaypointPathRunnableBase.jclinit <- function() {
    if (!WaypointPathRunnableBase.jclinitDone) {
        WaypointPathRunnableBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WaypointPathRunnableBase.jfields <- function(this) {
    this$layerDistanceUtil <- LayerDistanceUtil.jm_getInstance_0()
    this$pathFindingLayer <- NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()
    this$targetPathFindingLayer <- NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()
    this$priorityP <- Integer.jstatic_MAX_VALUE()
    invisible(NULL)
    invisible(NULL)
}
WaypointPathRunnableBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WaypointPathRunnableBase.jfields(this)
    invisible(this)
}
WaypointPathRunnableBase.jnew_0 <- function() { this <- JR.newObject(WaypointPathRunnableBase.jclass); WaypointPathRunnableBase.jinit_0(this); this }

WaypointPathRunnableBase.jvm_isRunning_0 <- function(this) {
        return(this$runningP)
}
JR.defineMethod(WaypointPathRunnableBase.jclass, "jm_isRunning_0", WaypointPathRunnableBase.jvm_isRunning_0)

WaypointPathRunnableBase.jvm_setRunning_1 <- function(this, isRunning) {
        this$runningP <- isRunning
}
JR.defineMethod(WaypointPathRunnableBase.jclass, "jm_setRunning_1", WaypointPathRunnableBase.jvm_setRunning_1)

WaypointPathRunnableBase.jvm_setThread_1 <- function(this, thread) {
}
JR.defineMethod(WaypointPathRunnableBase.jclass, "jm_setThread_1", WaypointPathRunnableBase.jvm_setThread_1)

WaypointPathRunnableBase.jvm_setTargetLayer_1 <- function(this, waypointLayer) {
        this$targetPathFindingLayer <- waypointLayer
        JR.send(this, "jm_setPriority_0")
}
JR.defineMethod(WaypointPathRunnableBase.jclass, "jm_setTargetLayer_1", WaypointPathRunnableBase.jvm_setTargetLayer_1)

WaypointPathRunnableBase.jvm_setPriority_0 <- function(this) {
        pathFindingLayer <- this$pathFindingLayer
        targetLayer <- this$targetPathFindingLayer
        if (!is.null(targetLayer)) {
            distance <- JR.send(this$layerDistanceUtil, "jm_getDistance_2", targetLayer, pathFindingLayer)
            distanceCategory <- JR.idiv(distance, 70)
            this$priorityP <- distanceCategory
        }
}
JR.defineMethod(WaypointPathRunnableBase.jclass, "jm_setPriority_0", WaypointPathRunnableBase.jvm_setPriority_0)

WaypointPathRunnableBase.jvm_getTargetLayer_0 <- function(this) {
        return(this$targetPathFindingLayer)
}
JR.defineMethod(WaypointPathRunnableBase.jclass, "jm_getTargetLayer_0", WaypointPathRunnableBase.jvm_getTargetLayer_0)

WaypointPathRunnableBase.jvm_setUnitLayer_1 <- function(this, unitLayer) {
        this$pathFindingLayer <- unitLayer
}
JR.defineMethod(WaypointPathRunnableBase.jclass, "jm_setUnitLayer_1", WaypointPathRunnableBase.jvm_setUnitLayer_1)

WaypointPathRunnableBase.jvm_getPriority_0 <- function(this) {
        return(this$priorityP)
}
JR.defineMethod(WaypointPathRunnableBase.jclass, "jm_getPriority_0", WaypointPathRunnableBase.jvm_getPriority_0)

WaypointPathRunnableBase.jvm_isDone_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(WaypointPathRunnableBase.jclass, "jm_isDone_0", WaypointPathRunnableBase.jvm_isDone_0)

WaypointPathRunnableBase.jvm_run_0 <- function(this) {
}
JR.defineMethod(WaypointPathRunnableBase.jclass, "jm_run_0", WaypointPathRunnableBase.jvm_run_0)

WaypointPathRunnableBase.jvm_reset_0 <- function(this) {
}
JR.defineMethod(WaypointPathRunnableBase.jclass, "jm_reset_0", WaypointPathRunnableBase.jvm_reset_0)



