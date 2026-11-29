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
# package org.allbinary.game.layer.building.event

BuildingEventHandler.jclass <- JR.newClass("BuildingEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
BuildingEventHandler.jcell_eventHandler <- NULL
BuildingEventHandler.jclinitDone <- FALSE
BuildingEventHandler.jclinit <- function() {
    if (!BuildingEventHandler.jclinitDone) {
        BuildingEventHandler.jclinitDone <<- TRUE
        BuildingEventHandler.jcell_eventHandler <<- BuildingEventHandler.jnew_0()
    }
    invisible(NULL)
}
BuildingEventHandler.jstatic_eventHandler <- function() { BuildingEventHandler.jclinit(); BuildingEventHandler.jcell_eventHandler }
BuildingEventHandler.jsetstatic_eventHandler <- function(jvalue) { BuildingEventHandler.jclinit(); BuildingEventHandler.jcell_eventHandler <<- jvalue; invisible(jvalue) }

BuildingEventHandler.jfields <- function(this) {
    invisible(NULL)
}

BuildingEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    BuildingEventHandler.jfields(this)
    invisible(this)
}
BuildingEventHandler.jnew_0 <- function() { this <- JR.newObject(BuildingEventHandler.jclass); BuildingEventHandler.jinit_0(this); this }

BuildingEventHandler.jm_getInstance_0 <- function() {
        return(BuildingEventHandler.jstatic_eventHandler())
}

BuildingEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        buildingEventListenerInterface <- (eventListenerInterface)
        JR.send(buildingEventListenerInterface, "jm_onBuildingEvent_1", eventObject)
}
JR.defineMethod(BuildingEventHandler.jclass, "jm_process_2", BuildingEventHandler.jvm_process_2)



