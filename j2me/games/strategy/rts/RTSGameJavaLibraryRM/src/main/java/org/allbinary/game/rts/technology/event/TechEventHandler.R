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
# package org.allbinary.game.rts.technology.event

TechEventHandler.jclass <- JR.newClass("TechEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
TechEventHandler.jcell_eventHandler <- NULL
TechEventHandler.jclinitDone <- FALSE
TechEventHandler.jclinit <- function() {
    if (!TechEventHandler.jclinitDone) {
        TechEventHandler.jclinitDone <<- TRUE
        TechEventHandler.jcell_eventHandler <<- TechEventHandler.jnew_0()
    }
    invisible(NULL)
}
TechEventHandler.jstatic_eventHandler <- function() { TechEventHandler.jclinit(); TechEventHandler.jcell_eventHandler }
TechEventHandler.jsetstatic_eventHandler <- function(jvalue) { TechEventHandler.jclinit(); TechEventHandler.jcell_eventHandler <<- jvalue; invisible(jvalue) }

TechEventHandler.jfields <- function(this) {
    invisible(NULL)
}

TechEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    TechEventHandler.jfields(this)
    invisible(this)
}
TechEventHandler.jnew_0 <- function() { this <- JR.newObject(TechEventHandler.jclass); TechEventHandler.jinit_0(this); this }

TechEventHandler.jm_getInstance_0 <- function() {
        return(TechEventHandler.jstatic_eventHandler())
}

TechEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        techEventListenerInterface <- (eventListenerInterface)
        JR.send(techEventListenerInterface, "jm_onTechEvent_1", eventObject)
}
JR.defineMethod(TechEventHandler.jclass, "jm_process_2", TechEventHandler.jvm_process_2)



