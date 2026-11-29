# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.layer.unit

UnitWaypointStrings.jclass <- JR.newClass("UnitWaypointStrings", function() JObject.jclass, function() list(),
    list(PATHING = NULL, WANDERING = NULL, THINKING = NULL, THINKING_ABOUT_TARGET = NULL, TARGET = NULL, KILL = NULL, STOP = NULL, WAYPOINT_DESTROYED_SHORT = NULL, WAYPOINT_DESTROYED = NULL, ALL_VISITED_SHORT = NULL, ALL_VISITED = NULL, ALREADY_THERE_SHORT = NULL, ALREADY_THERE = NULL, NEXT_PATH_NODE = NULL, j_ALL_VISITED_SHORT = NULL, j_ALREADY_THERE_SHORT = NULL, VISITED_MOST_OF_THE_PATH = NULL, RETURNING_AS_WAYPOINT_PATH_LIST = NULL), FALSE)
UnitWaypointStrings.jcell_instance <- NULL
UnitWaypointStrings.jclinitDone <- FALSE
UnitWaypointStrings.jclinit <- function() {
    if (!UnitWaypointStrings.jclinitDone) {
        UnitWaypointStrings.jclinitDone <<- TRUE
        UnitWaypointStrings.jcell_instance <<- UnitWaypointStrings.jnew_0()
    }
    invisible(NULL)
}
UnitWaypointStrings.jstatic_instance <- function() { UnitWaypointStrings.jclinit(); UnitWaypointStrings.jcell_instance }
UnitWaypointStrings.jsetstatic_instance <- function(jvalue) { UnitWaypointStrings.jclinit(); UnitWaypointStrings.jcell_instance <<- jvalue; invisible(jvalue) }

UnitWaypointStrings.jfields <- function(this) {
    this$PATHING <- "Pathing"
    this$WANDERING <- "Order?"
    this$THINKING <- "Thinking"
    this$THINKING_ABOUT_TARGET <- "Hmmm"
    this$TARGET <- "Target"
    this$KILL <- "Kill!"
    this$STOP <- "Stop"
    this$WAYPOINT_DESTROYED_SHORT <- "Uh Oh"
    this$WAYPOINT_DESTROYED <- "Waypoint Destroyed"
    this$ALL_VISITED_SHORT <- "Arrived"
    this$ALL_VISITED <- "All Visited"
    this$ALREADY_THERE_SHORT <- "Again?"
    this$ALREADY_THERE <- "Already There"
    this$NEXT_PATH_NODE <- JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "NEXT")), " Path Node")
    this$j_ALL_VISITED_SHORT <- " Arrived"
    this$j_ALREADY_THERE_SHORT <- " Again?"
    this$VISITED_MOST_OF_THE_PATH <- " visited most of the path"
    this$RETURNING_AS_WAYPOINT_PATH_LIST <- " returning as waypointPathsList was runningWaypointPathList"
    invisible(NULL)
}
UnitWaypointStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UnitWaypointStrings.jfields(this)
    invisible(this)
}
UnitWaypointStrings.jnew_0 <- function() { this <- JR.newObject(UnitWaypointStrings.jclass); UnitWaypointStrings.jinit_0(this); this }

UnitWaypointStrings.jm_getInstance_0 <- function() {
        return(UnitWaypointStrings.jstatic_instance())
}



