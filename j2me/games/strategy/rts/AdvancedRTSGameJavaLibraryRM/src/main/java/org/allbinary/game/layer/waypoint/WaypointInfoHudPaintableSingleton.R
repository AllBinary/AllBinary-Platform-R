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
# package org.allbinary.game.layer.waypoint

WaypointInfoHudPaintableSingleton.jclass <- JR.newClass("WaypointInfoHudPaintableSingleton", function() JObject.jclass, function() list(),
    list(), FALSE)
WaypointInfoHudPaintableSingleton.jcell_instance <- NULL
WaypointInfoHudPaintableSingleton.jclinitDone <- FALSE
WaypointInfoHudPaintableSingleton.jclinit <- function() {
    if (!WaypointInfoHudPaintableSingleton.jclinitDone) {
        WaypointInfoHudPaintableSingleton.jclinitDone <<- TRUE
        WaypointInfoHudPaintableSingleton.jcell_instance <<- WaypointInfoHudPaintable.jnew_0()
    }
    invisible(NULL)
}
WaypointInfoHudPaintableSingleton.jstatic_instance <- function() { WaypointInfoHudPaintableSingleton.jclinit(); WaypointInfoHudPaintableSingleton.jcell_instance }
WaypointInfoHudPaintableSingleton.jsetstatic_instance <- function(jvalue) { WaypointInfoHudPaintableSingleton.jclinit(); WaypointInfoHudPaintableSingleton.jcell_instance <<- jvalue; invisible(jvalue) }

WaypointInfoHudPaintableSingleton.jfields <- function(this) {
    invisible(NULL)
}
WaypointInfoHudPaintableSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WaypointInfoHudPaintableSingleton.jfields(this)
    invisible(this)
}
WaypointInfoHudPaintableSingleton.jnew_0 <- function() { this <- JR.newObject(WaypointInfoHudPaintableSingleton.jclass); WaypointInfoHudPaintableSingleton.jinit_0(this); this }

WaypointInfoHudPaintableSingleton.jm_getInstance_0 <- function() {
        return(WaypointInfoHudPaintableSingleton.jstatic_instance())
}



