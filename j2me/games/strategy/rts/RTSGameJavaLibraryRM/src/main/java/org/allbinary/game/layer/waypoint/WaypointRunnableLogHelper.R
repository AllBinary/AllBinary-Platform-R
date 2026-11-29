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

WaypointRunnableLogHelper.jclass <- JR.newClass("WaypointRunnableLogHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
WaypointRunnableLogHelper.jcell_instance <- NULL
WaypointRunnableLogHelper.jclinitDone <- FALSE
WaypointRunnableLogHelper.jclinit <- function() {
    if (!WaypointRunnableLogHelper.jclinitDone) {
        WaypointRunnableLogHelper.jclinitDone <<- TRUE
        WaypointRunnableLogHelper.jcell_instance <<- WaypointRunnableLogHelper.jnew_0()
    }
    invisible(NULL)
}
WaypointRunnableLogHelper.jstatic_instance <- function() { WaypointRunnableLogHelper.jclinit(); WaypointRunnableLogHelper.jcell_instance }
WaypointRunnableLogHelper.jsetstatic_instance <- function(jvalue) { WaypointRunnableLogHelper.jclinit(); WaypointRunnableLogHelper.jcell_instance <<- jvalue; invisible(jvalue) }

WaypointRunnableLogHelper.jfields <- function(this) {
    invisible(NULL)
}
WaypointRunnableLogHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WaypointRunnableLogHelper.jfields(this)
    invisible(this)
}
WaypointRunnableLogHelper.jnew_0 <- function() { this <- JR.newObject(WaypointRunnableLogHelper.jclass); WaypointRunnableLogHelper.jinit_0(this); this }

WaypointRunnableLogHelper.jm_getInstance_0 <- function() {
        return(WaypointRunnableLogHelper.jstatic_instance())
}

WaypointRunnableLogHelper.jvm_start_1 <- function(this, pathFindingLayerInterface) {
}
JR.defineMethod(WaypointRunnableLogHelper.jclass, "jm_start_1", WaypointRunnableLogHelper.jvm_start_1)

WaypointRunnableLogHelper.jvm_end_1 <- function(this, pathFindingLayerInterface) {
}
JR.defineMethod(WaypointRunnableLogHelper.jclass, "jm_end_1", WaypointRunnableLogHelper.jvm_end_1)



