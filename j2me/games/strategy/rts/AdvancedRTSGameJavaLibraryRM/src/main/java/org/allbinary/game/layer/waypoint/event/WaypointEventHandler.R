# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint.event

WaypointEventHandler.jclass <- JR.newClass("WaypointEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
WaypointEventHandler.jclinitDone <- FALSE
WaypointEventHandler.jclinit <- function() {
    if (!WaypointEventHandler.jclinitDone) {
        WaypointEventHandler.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WaypointEventHandler.jfields <- function(this) {
    invisible(NULL)
}

WaypointEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    WaypointEventHandler.jfields(this)
    invisible(this)
}
WaypointEventHandler.jnew_0 <- function() { this <- JR.newObject(WaypointEventHandler.jclass); WaypointEventHandler.jinit_0(this); this }

WaypointEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        waypointEventListenerInterface <- (eventListenerInterface)
        JR.send(waypointEventListenerInterface, "jm_onWaypointEvent_1", eventObject)
}
JR.defineMethod(WaypointEventHandler.jclass, "jm_process_2", WaypointEventHandler.jvm_process_2)



