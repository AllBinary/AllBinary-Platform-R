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
# package org.allbinary.game.midlet

DemoGameMidletEventHandler.jclass <- JR.newClass("DemoGameMidletEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
DemoGameMidletEventHandler.jcell_gameKeyEventHandler <- NULL
DemoGameMidletEventHandler.jclinitDone <- FALSE
DemoGameMidletEventHandler.jclinit <- function() {
    if (!DemoGameMidletEventHandler.jclinitDone) {
        DemoGameMidletEventHandler.jclinitDone <<- TRUE
        DemoGameMidletEventHandler.jcell_gameKeyEventHandler <<- DemoGameMidletEventHandler.jnew_0()
    }
    invisible(NULL)
}
DemoGameMidletEventHandler.jstatic_gameKeyEventHandler <- function() { DemoGameMidletEventHandler.jclinit(); DemoGameMidletEventHandler.jcell_gameKeyEventHandler }
DemoGameMidletEventHandler.jsetstatic_gameKeyEventHandler <- function(jvalue) { DemoGameMidletEventHandler.jclinit(); DemoGameMidletEventHandler.jcell_gameKeyEventHandler <<- jvalue; invisible(jvalue) }

DemoGameMidletEventHandler.jfields <- function(this) {
    invisible(NULL)
}

DemoGameMidletEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    DemoGameMidletEventHandler.jfields(this)
    invisible(this)
}
DemoGameMidletEventHandler.jnew_0 <- function() { this <- JR.newObject(DemoGameMidletEventHandler.jclass); DemoGameMidletEventHandler.jinit_0(this); this }

DemoGameMidletEventHandler.jm_getInstance_0 <- function() {
        return(DemoGameMidletEventHandler.jstatic_gameKeyEventHandler())
}

DemoGameMidletEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        demoGameMidletEventListener <- eventListenerInterface
        JR.send(demoGameMidletEventListener, "jm_onDemoGameMidletEvent_1", eventObject)
}
JR.defineMethod(DemoGameMidletEventHandler.jclass, "jm_process_2", DemoGameMidletEventHandler.jvm_process_2)



