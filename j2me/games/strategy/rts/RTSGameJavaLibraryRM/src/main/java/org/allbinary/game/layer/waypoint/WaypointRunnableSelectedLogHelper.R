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

WaypointRunnableSelectedLogHelper.jclass <- JR.newClass("WaypointRunnableSelectedLogHelper", function() WaypointRunnableLogHelper.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
WaypointRunnableSelectedLogHelper.jcell_instanceC <- NULL
WaypointRunnableSelectedLogHelper.jclinitDone <- FALSE
WaypointRunnableSelectedLogHelper.jclinit <- function() {
    if (!WaypointRunnableSelectedLogHelper.jclinitDone) {
        WaypointRunnableSelectedLogHelper.jclinitDone <<- TRUE
        WaypointRunnableSelectedLogHelper.jcell_instanceC <<- WaypointRunnableSelectedLogHelper.jnew_0()
    }
    invisible(NULL)
}
WaypointRunnableSelectedLogHelper.jstatic_instanceC <- function() { WaypointRunnableSelectedLogHelper.jclinit(); WaypointRunnableSelectedLogHelper.jcell_instanceC }
WaypointRunnableSelectedLogHelper.jsetstatic_instanceC <- function(jvalue) { WaypointRunnableSelectedLogHelper.jclinit(); WaypointRunnableSelectedLogHelper.jcell_instanceC <<- jvalue; invisible(jvalue) }

WaypointRunnableSelectedLogHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
WaypointRunnableSelectedLogHelper.jinit_0 <- function(this) {
    WaypointRunnableLogHelper.jinit_0(this)
    WaypointRunnableSelectedLogHelper.jfields(this)
    invisible(this)
}
WaypointRunnableSelectedLogHelper.jnew_0 <- function() { this <- JR.newObject(WaypointRunnableSelectedLogHelper.jclass); WaypointRunnableSelectedLogHelper.jinit_0(this); this }

WaypointRunnableSelectedLogHelper.jm_getInstance_0 <- function() {
        return(WaypointRunnableSelectedLogHelper.jstatic_instanceC())
}

WaypointRunnableSelectedLogHelper.jvm_start_1 <- function(this, pathFindingLayerInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", JR.get(this$commonStrings, "START_RUNNABLE"))), this, JR.get(this$commonStrings, "RUN"))
}
JR.defineMethod(WaypointRunnableSelectedLogHelper.jclass, "jm_start_1", WaypointRunnableSelectedLogHelper.jvm_start_1)

WaypointRunnableSelectedLogHelper.jvm_end_1 <- function(this, pathFindingLayerInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", JR.get(this$commonStrings, "END_RUNNABLE"))), this, JR.get(this$commonStrings, "RUN"))
}
JR.defineMethod(WaypointRunnableSelectedLogHelper.jclass, "jm_end_1", WaypointRunnableSelectedLogHelper.jvm_end_1)



