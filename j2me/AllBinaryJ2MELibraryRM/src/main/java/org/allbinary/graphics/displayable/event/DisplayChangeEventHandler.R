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
# package org.allbinary.graphics.displayable.event

DisplayChangeEventHandler.jclass <- JR.newClass("DisplayChangeEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
DisplayChangeEventHandler.jcell_SINGLETON <- NULL
DisplayChangeEventHandler.jclinitDone <- FALSE
DisplayChangeEventHandler.jclinit <- function() {
    if (!DisplayChangeEventHandler.jclinitDone) {
        DisplayChangeEventHandler.jclinitDone <<- TRUE
        DisplayChangeEventHandler.jcell_SINGLETON <<- DisplayChangeEventHandler.jnew_0()
    }
    invisible(NULL)
}
DisplayChangeEventHandler.jstatic_SINGLETON <- function() { DisplayChangeEventHandler.jclinit(); DisplayChangeEventHandler.jcell_SINGLETON }
DisplayChangeEventHandler.jsetstatic_SINGLETON <- function(jvalue) { DisplayChangeEventHandler.jclinit(); DisplayChangeEventHandler.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

DisplayChangeEventHandler.jfields <- function(this) {
    invisible(NULL)
}

DisplayChangeEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    DisplayChangeEventHandler.jfields(this)
    invisible(this)
}
DisplayChangeEventHandler.jnew_0 <- function() { this <- JR.newObject(DisplayChangeEventHandler.jclass); DisplayChangeEventHandler.jinit_0(this); this }

DisplayChangeEventHandler.jm_getInstance_0 <- function() {
        return(DisplayChangeEventHandler.jstatic_SINGLETON())
}

DisplayChangeEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        displayChangeEventListener <- (eventListenerInterface)
        JR.send(displayChangeEventListener, "jm_onDisplayChangeEvent_1", eventObject)
}
JR.defineMethod(DisplayChangeEventHandler.jclass, "jm_process_2", DisplayChangeEventHandler.jvm_process_2)



