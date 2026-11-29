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

WorkWaypoint.jclass <- JR.newClass("WorkWaypoint", function() Waypoint.jclass, function() list(),
    list(), FALSE)
WorkWaypoint.jcell_ID <- NULL
WorkWaypoint.jclinitDone <- FALSE
WorkWaypoint.jclinit <- function() {
    if (!WorkWaypoint.jclinitDone) {
        WorkWaypoint.jclinitDone <<- TRUE
        WorkWaypoint.jcell_ID <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 25)
    }
    invisible(NULL)
}
WorkWaypoint.jstatic_ID <- function() { WorkWaypoint.jclinit(); WorkWaypoint.jcell_ID }
WorkWaypoint.jsetstatic_ID <- function(jvalue) { WorkWaypoint.jclinit(); WorkWaypoint.jcell_ID <<- jvalue; invisible(jvalue) }

WorkWaypoint.jfields <- function(this) {
    invisible(NULL)
}

WorkWaypoint.jinit_1 <- function(this, ownerLayer) {
        Waypoint.jinit_2(this, ownerLayer, WorkSound.jm_getInstance_0())
        WorkWaypoint.jfields(this)
    invisible(this)
}
WorkWaypoint.jnew_1 <- function(jp1) { this <- JR.newObject(WorkWaypoint.jclass); WorkWaypoint.jinit_1(this, jp1); this }

WorkWaypoint.jvm_visit_1 <- function(this, unitLayer) {
        if (!JR.same(JR.aget(JR.send(unitLayer, "jm_getGroupInterface_0"), 0), JR.aget(JR.send(this$ownerLayer, "jm_getGroupInterface_0"), 0))) {
            return(invisible(NULL))
        }
        size <- JR.send(JR.send(this, "jm_getConnectedWaypointList_0"), "jm_size_0")
        if (size > 0) {
            occupyList <- JR.send(JR.send(this$ownerLayer, "jm_getGeographicMapCellPositionArea_0"), "jm_getOccupyingGeographicMapCellPositionList_0")
            outOfResources <- TRUE
            geologicalGeographicMapCellPosition <- NULL
            geologicalResource <- NULL
            {
                index <- JR.send(occupyList, "jm_size_0")
                while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
                geologicalGeographicMapCellPosition <- JR.send(occupyList, "jm_get_1", index)
                geologicalResource <- JR.send(geologicalGeographicMapCellPosition, "jm_getGeologicalResource_0")
                if (JR.send(geologicalResource, "jm_getTotal_0") >= 1) {
                    outOfResources <- FALSE
                    maxResourceLoad <- JR.send(unitLayer, "jm_getMaxResourceLoad_0")
                    JR.send(geologicalResource, "jm_remove_1", maxResourceLoad)
                    JR.send(unitLayer, "jm_setLoad_1", maxResourceLoad)
                }
                }
            }
            waypointInfoHudPaintable <- JR.send(this$ownerLayer, "jm_getHudPaintable_0")
            if (JR.same(this$ownerLayer, JR.send(waypointInfoHudPaintable, "jm_getRtsLayer_0"))) {
                JR.send(waypointInfoHudPaintable, "jm_updateSelectionInfo_0")
            }
            if (!outOfResources) {
                unitWaypointBehavior <- JR.send(unitLayer, "jm_getWaypointBehavior_0")
                rtsLayer <- NULL
                while (JR.send(JR.send(this, "jm_getConnectedWaypointList_0"), "jm_size_0") > 0) {
                    rtsLayer <- JR.send(JR.send(this, "jm_getConnectedWaypointList_0"), "jm_get_1", 0)
                    if (JR.send(rtsLayer, "jm_isDestroyed_0")) {
                        JR.send(JR.send(this, "jm_getConnectedWaypointList_0"), "jm_remove_1", rtsLayer)
                    } else {
                        JR.send(unitWaypointBehavior, "jm_insertWaypoint_2", 0, rtsLayer)
                        break
                    }
                }
            }
        }
}
JR.defineMethod(WorkWaypoint.jclass, "jm_visit_1", WorkWaypoint.jvm_visit_1)

WorkWaypoint.jvm_getType_0 <- function(this) {
        return(2)
}
JR.defineMethod(WorkWaypoint.jclass, "jm_getType_0", WorkWaypoint.jvm_getType_0)



