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
# package org.allbinary.game.layer.capital.event

CapitalEventHandler.jclass <- JR.newClass("CapitalEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
CapitalEventHandler.jclinitDone <- FALSE
CapitalEventHandler.jclinit <- function() {
    if (!CapitalEventHandler.jclinitDone) {
        CapitalEventHandler.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CapitalEventHandler.jfields <- function(this) {
    invisible(NULL)
}

CapitalEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    CapitalEventHandler.jfields(this)
    invisible(this)
}
CapitalEventHandler.jnew_0 <- function() { this <- JR.newObject(CapitalEventHandler.jclass); CapitalEventHandler.jinit_0(this); this }

CapitalEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        capitalEventListenerInterface <- (eventListenerInterface)
        JR.send(capitalEventListenerInterface, "jm_onCapitalChangeEvent_1", eventObject)
}
JR.defineMethod(CapitalEventHandler.jclass, "jm_process_2", CapitalEventHandler.jvm_process_2)



