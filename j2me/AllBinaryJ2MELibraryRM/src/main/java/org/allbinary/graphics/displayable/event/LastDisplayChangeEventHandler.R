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
# package org.allbinary.graphics.displayable.event

LastDisplayChangeEventHandler.jclass <- JR.newClass("LastDisplayChangeEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
LastDisplayChangeEventHandler.jcell_SINGLETON <- NULL
LastDisplayChangeEventHandler.jclinitDone <- FALSE
LastDisplayChangeEventHandler.jclinit <- function() {
    if (!LastDisplayChangeEventHandler.jclinitDone) {
        LastDisplayChangeEventHandler.jclinitDone <<- TRUE
        LastDisplayChangeEventHandler.jcell_SINGLETON <<- LastDisplayChangeEventHandler.jnew_0()
    }
    invisible(NULL)
}
LastDisplayChangeEventHandler.jstatic_SINGLETON <- function() { LastDisplayChangeEventHandler.jclinit(); LastDisplayChangeEventHandler.jcell_SINGLETON }
LastDisplayChangeEventHandler.jsetstatic_SINGLETON <- function(jvalue) { LastDisplayChangeEventHandler.jclinit(); LastDisplayChangeEventHandler.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

LastDisplayChangeEventHandler.jfields <- function(this) {
    invisible(NULL)
}

LastDisplayChangeEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    LastDisplayChangeEventHandler.jfields(this)
    invisible(this)
}
LastDisplayChangeEventHandler.jnew_0 <- function() { this <- JR.newObject(LastDisplayChangeEventHandler.jclass); LastDisplayChangeEventHandler.jinit_0(this); this }

LastDisplayChangeEventHandler.jm_getInstance_0 <- function() {
        return(LastDisplayChangeEventHandler.jstatic_SINGLETON())
}

LastDisplayChangeEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        displayChangeEventListener <- (eventListenerInterface)
        JR.send(displayChangeEventListener, "jm_onDisplayChangeEvent_1", eventObject)
}
JR.defineMethod(LastDisplayChangeEventHandler.jclass, "jm_process_2", LastDisplayChangeEventHandler.jvm_process_2)



