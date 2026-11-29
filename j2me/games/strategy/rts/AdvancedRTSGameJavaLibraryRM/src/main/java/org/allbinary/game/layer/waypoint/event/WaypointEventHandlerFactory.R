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
# package org.allbinary.game.layer.waypoint.event

WaypointEventHandlerFactory.jclass <- JR.newClass("WaypointEventHandlerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
WaypointEventHandlerFactory.jcell_eventHandlerArray <- NULL
WaypointEventHandlerFactory.jclinitDone <- FALSE
WaypointEventHandlerFactory.jclinit <- function() {
    if (!WaypointEventHandlerFactory.jclinitDone) {
        WaypointEventHandlerFactory.jclinitDone <<- TRUE
        WaypointEventHandlerFactory.jcell_eventHandlerArray <<- JR.arrayOf(list(), WaypointEventHandler.jnew_0(), WaypointEventHandler.jnew_0(), WaypointEventHandler.jnew_0(), WaypointEventHandler.jnew_0(), WaypointEventHandler.jnew_0(), WaypointEventHandler.jnew_0(), WaypointEventHandler.jnew_0(), WaypointEventHandler.jnew_0(), WaypointEventHandler.jnew_0(), WaypointEventHandler.jnew_0())
    }
    invisible(NULL)
}
WaypointEventHandlerFactory.jstatic_eventHandlerArray <- function() { WaypointEventHandlerFactory.jclinit(); WaypointEventHandlerFactory.jcell_eventHandlerArray }
WaypointEventHandlerFactory.jsetstatic_eventHandlerArray <- function(jvalue) { WaypointEventHandlerFactory.jclinit(); WaypointEventHandlerFactory.jcell_eventHandlerArray <<- jvalue; invisible(jvalue) }

WaypointEventHandlerFactory.jfields <- function(this) {
    invisible(NULL)
}
WaypointEventHandlerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WaypointEventHandlerFactory.jfields(this)
    invisible(this)
}
WaypointEventHandlerFactory.jnew_0 <- function() { this <- JR.newObject(WaypointEventHandlerFactory.jclass); WaypointEventHandlerFactory.jinit_0(this); this }

WaypointEventHandlerFactory.jm_getInstance_1 <- function(groupInterface) {
        groupId <- JR.send(groupInterface, "jm_getGroupId_0")
        return(JR.aget(WaypointEventHandlerFactory.jstatic_eventHandlerArray(), groupId))
}

WaypointEventHandlerFactory.jm_removeAll_0 <- function() {
        {
            index <- JR.i32(JR.alength(WaypointEventHandlerFactory.jstatic_eventHandlerArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(WaypointEventHandlerFactory.jstatic_eventHandlerArray(), index), "jm_removeAllListeners_0")
                index <- JR.i32(index - 1)
            }
        }
}



