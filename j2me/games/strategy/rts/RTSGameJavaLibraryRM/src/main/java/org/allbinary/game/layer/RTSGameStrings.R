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

RTSGameStrings.jclass <- JR.newClass("RTSGameStrings", function() JObject.jclass, function() list(),
    list(DRAG_TO_SPOT = NULL, NOT_YOURS = NULL, NEW_UNIT = NULL, NEW_WAYPOINT = NULL, BUILDING = NULL, UPGRADE = NULL, DOWNGRADE = NULL, NO_MONEY = NULL, SPOT_TAKEN = NULL, BUILDING_COLLISION = NULL, STRUCTURE_TO_CLOSE = NULL, MAP_EDGE = NULL, ROAD_COLLISION = NULL, SELECT_BUILD_SPOT = NULL, BUILD_ON_PATH = NULL, DRAGGABLE = NULL), FALSE)
RTSGameStrings.jcell_instance <- NULL
RTSGameStrings.jclinitDone <- FALSE
RTSGameStrings.jclinit <- function() {
    if (!RTSGameStrings.jclinitDone) {
        RTSGameStrings.jclinitDone <<- TRUE
        RTSGameStrings.jcell_instance <<- RTSGameStrings.jnew_0()
    }
    invisible(NULL)
}
RTSGameStrings.jstatic_instance <- function() { RTSGameStrings.jclinit(); RTSGameStrings.jcell_instance }
RTSGameStrings.jsetstatic_instance <- function(jvalue) { RTSGameStrings.jclinit(); RTSGameStrings.jcell_instance <<- jvalue; invisible(jvalue) }

RTSGameStrings.jfields <- function(this) {
    this$DRAG_TO_SPOT <- "Please Drag"
    this$NOT_YOURS <- "Not Yours"
    this$NEW_UNIT <- "New Unit"
    this$NEW_WAYPOINT <- "New Waypoint"
    this$BUILDING <- "Building"
    this$UPGRADE <- "Upgrading"
    this$DOWNGRADE <- "Downgrading"
    this$NO_MONEY <- "Not Enough Money"
    this$SPOT_TAKEN <- "Spot Taken"
    this$BUILDING_COLLISION <- "Building Collision"
    this$STRUCTURE_TO_CLOSE <- "Building To Close"
    this$MAP_EDGE <- "Map Edge"
    this$ROAD_COLLISION <- "Road Collision"
    this$SELECT_BUILD_SPOT <- "Select Build Spot"
    this$BUILD_ON_PATH <- "Not On Path"
    this$DRAGGABLE <- "Draggable"
    invisible(NULL)
}
RTSGameStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RTSGameStrings.jfields(this)
    invisible(this)
}
RTSGameStrings.jnew_0 <- function() { this <- JR.newObject(RTSGameStrings.jclass); RTSGameStrings.jinit_0(this); this }

RTSGameStrings.jm_getInstance_0 <- function() {
        return(RTSGameStrings.jstatic_instance())
}



