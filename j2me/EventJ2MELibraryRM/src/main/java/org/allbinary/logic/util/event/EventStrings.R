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
# package org.allbinary.logic.util.event

EventStrings.jclass <- JR.newClass("EventStrings", function() JObject.jclass, function() list(),
    list(PERFORMANCE_MESSAGE = NULL, TOTAL_LISTENERS = NULL, LISTENER_LABEL = NULL, FIRE_EVENT = NULL), FALSE)
EventStrings.jcell_instance <- NULL
EventStrings.jclinitDone <- FALSE
EventStrings.jclinit <- function() {
    if (!EventStrings.jclinitDone) {
        EventStrings.jclinitDone <<- TRUE
        EventStrings.jcell_instance <<- EventStrings.jnew_0()
    }
    invisible(NULL)
}
EventStrings.jstatic_instance <- function() { EventStrings.jclinit(); EventStrings.jcell_instance }
EventStrings.jsetstatic_instance <- function(jvalue) { EventStrings.jclinit(); EventStrings.jcell_instance <<- jvalue; invisible(jvalue) }

EventStrings.jfields <- function(this) {
    this$PERFORMANCE_MESSAGE <- "Use Custom onEvent Methods for needed optimization"
    this$TOTAL_LISTENERS <- "Total Listeners: "
    this$LISTENER_LABEL <- " Listener: "
    this$FIRE_EVENT <- "fireEvent"
    invisible(NULL)
}
EventStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EventStrings.jfields(this)
    invisible(this)
}
EventStrings.jnew_0 <- function() { this <- JR.newObject(EventStrings.jclass); EventStrings.jinit_0(this); this }

EventStrings.jm_getInstance_0 <- function() {
        return(EventStrings.jstatic_instance())
}



