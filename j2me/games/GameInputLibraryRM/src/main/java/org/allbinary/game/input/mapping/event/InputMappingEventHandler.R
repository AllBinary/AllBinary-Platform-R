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
# package org.allbinary.game.input.mapping.event

InputMappingEventHandler.jclass <- JR.newClass("InputMappingEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
InputMappingEventHandler.jcell_gameKeyEventHandler <- NULL
InputMappingEventHandler.jclinitDone <- FALSE
InputMappingEventHandler.jclinit <- function() {
    if (!InputMappingEventHandler.jclinitDone) {
        InputMappingEventHandler.jclinitDone <<- TRUE
        InputMappingEventHandler.jcell_gameKeyEventHandler <<- InputMappingEventHandler.jnew_0()
    }
    invisible(NULL)
}
InputMappingEventHandler.jstatic_gameKeyEventHandler <- function() { InputMappingEventHandler.jclinit(); InputMappingEventHandler.jcell_gameKeyEventHandler }
InputMappingEventHandler.jsetstatic_gameKeyEventHandler <- function(jvalue) { InputMappingEventHandler.jclinit(); InputMappingEventHandler.jcell_gameKeyEventHandler <<- jvalue; invisible(jvalue) }

InputMappingEventHandler.jfields <- function(this) {
    invisible(NULL)
}

InputMappingEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    InputMappingEventHandler.jfields(this)
    invisible(this)
}
InputMappingEventHandler.jnew_0 <- function() { this <- JR.newObject(InputMappingEventHandler.jclass); InputMappingEventHandler.jinit_0(this); this }

InputMappingEventHandler.jm_getInstance_0 <- function() {
        return(InputMappingEventHandler.jstatic_gameKeyEventHandler())
}

InputMappingEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        inputMappingEventListenerInterface <- eventListenerInterface
        JR.send(inputMappingEventListenerInterface, "jm_onInputMappingEvent_1", eventObject)
}
JR.defineMethod(InputMappingEventHandler.jclass, "jm_process_2", InputMappingEventHandler.jvm_process_2)



