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
# package org.allbinary.game.layer.building.event

LocalPlayerBuildingEventHandler.jclass <- JR.newClass("LocalPlayerBuildingEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
LocalPlayerBuildingEventHandler.jcell_eventHandler <- NULL
LocalPlayerBuildingEventHandler.jclinitDone <- FALSE
LocalPlayerBuildingEventHandler.jclinit <- function() {
    if (!LocalPlayerBuildingEventHandler.jclinitDone) {
        LocalPlayerBuildingEventHandler.jclinitDone <<- TRUE
        LocalPlayerBuildingEventHandler.jcell_eventHandler <<- LocalPlayerBuildingEventHandler.jnew_0()
    }
    invisible(NULL)
}
LocalPlayerBuildingEventHandler.jstatic_eventHandler <- function() { LocalPlayerBuildingEventHandler.jclinit(); LocalPlayerBuildingEventHandler.jcell_eventHandler }
LocalPlayerBuildingEventHandler.jsetstatic_eventHandler <- function(jvalue) { LocalPlayerBuildingEventHandler.jclinit(); LocalPlayerBuildingEventHandler.jcell_eventHandler <<- jvalue; invisible(jvalue) }

LocalPlayerBuildingEventHandler.jfields <- function(this) {
    invisible(NULL)
}

LocalPlayerBuildingEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    LocalPlayerBuildingEventHandler.jfields(this)
    invisible(this)
}
LocalPlayerBuildingEventHandler.jnew_0 <- function() { this <- JR.newObject(LocalPlayerBuildingEventHandler.jclass); LocalPlayerBuildingEventHandler.jinit_0(this); this }

LocalPlayerBuildingEventHandler.jm_getInstance_0 <- function() {
        return(LocalPlayerBuildingEventHandler.jstatic_eventHandler())
}

LocalPlayerBuildingEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        buildingEventListenerInterface <- (eventListenerInterface)
        JR.send(buildingEventListenerInterface, "jm_onBuildingEvent_1", eventObject)
}
JR.defineMethod(LocalPlayerBuildingEventHandler.jclass, "jm_process_2", LocalPlayerBuildingEventHandler.jvm_process_2)



