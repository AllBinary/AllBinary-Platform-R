#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.game.tracking

TrackingEventHandler.jclass <- JR.newClass("TrackingEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
TrackingEventHandler.jcell_instance <- NULL
TrackingEventHandler.jclinitDone <- FALSE
TrackingEventHandler.jclinit <- function() {
    if (!TrackingEventHandler.jclinitDone) {
        TrackingEventHandler.jclinitDone <<- TRUE
        TrackingEventHandler.jcell_instance <<- TrackingEventHandler.jnew_0()
    }
    invisible(NULL)
}
TrackingEventHandler.jstatic_instance <- function() { TrackingEventHandler.jclinit(); TrackingEventHandler.jcell_instance }
TrackingEventHandler.jsetstatic_instance <- function(jvalue) { TrackingEventHandler.jclinit(); TrackingEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }

TrackingEventHandler.jfields <- function(this) {
    invisible(NULL)
}

TrackingEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    TrackingEventHandler.jfields(this)
    invisible(this)
}
TrackingEventHandler.jnew_0 <- function() { this <- JR.newObject(TrackingEventHandler.jclass); TrackingEventHandler.jinit_0(this); this }

TrackingEventHandler.jm_getInstance_0 <- function() {
        return(TrackingEventHandler.jstatic_instance())
}

TrackingEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        trackingEventListenerInterface <- eventListenerInterface
        JR.send(trackingEventListenerInterface, "jm_onMovement_1", eventObject)
}
JR.defineMethod(TrackingEventHandler.jclass, "jm_process_2", TrackingEventHandler.jvm_process_2)



