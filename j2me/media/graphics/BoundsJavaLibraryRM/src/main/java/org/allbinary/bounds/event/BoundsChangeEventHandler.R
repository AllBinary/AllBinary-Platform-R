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
# package org.allbinary.bounds.event

BoundsChangeEventHandler.jclass <- JR.newClass("BoundsChangeEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
BoundsChangeEventHandler.jcell_SINGLETON <- NULL
BoundsChangeEventHandler.jclinitDone <- FALSE
BoundsChangeEventHandler.jclinit <- function() {
    if (!BoundsChangeEventHandler.jclinitDone) {
        BoundsChangeEventHandler.jclinitDone <<- TRUE
        BoundsChangeEventHandler.jcell_SINGLETON <<- BoundsChangeEventHandler.jnew_0()
    }
    invisible(NULL)
}
BoundsChangeEventHandler.jstatic_SINGLETON <- function() { BoundsChangeEventHandler.jclinit(); BoundsChangeEventHandler.jcell_SINGLETON }
BoundsChangeEventHandler.jsetstatic_SINGLETON <- function(jvalue) { BoundsChangeEventHandler.jclinit(); BoundsChangeEventHandler.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

BoundsChangeEventHandler.jfields <- function(this) {
    invisible(NULL)
}

BoundsChangeEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    BoundsChangeEventHandler.jfields(this)
    invisible(this)
}
BoundsChangeEventHandler.jnew_0 <- function() { this <- JR.newObject(BoundsChangeEventHandler.jclass); BoundsChangeEventHandler.jinit_0(this); this }

BoundsChangeEventHandler.jm_getInstance_0 <- function() {
        return(BoundsChangeEventHandler.jstatic_SINGLETON())
}

BoundsChangeEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        boundsChangeEventListener <- eventListenerInterface
        JR.send(boundsChangeEventListener, "jm_onBoundsChangeEvent_1", eventObject)
}
JR.defineMethod(BoundsChangeEventHandler.jclass, "jm_process_2", BoundsChangeEventHandler.jvm_process_2)



