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
# package org.allbinary.layer.event

ScrollMapEventHandler.jclass <- JR.newClass("ScrollMapEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
ScrollMapEventHandler.jcell_SINGLETON <- NULL
ScrollMapEventHandler.jclinitDone <- FALSE
ScrollMapEventHandler.jclinit <- function() {
    if (!ScrollMapEventHandler.jclinitDone) {
        ScrollMapEventHandler.jclinitDone <<- TRUE
        ScrollMapEventHandler.jcell_SINGLETON <<- ScrollMapEventHandler.jnew_0()
    }
    invisible(NULL)
}
ScrollMapEventHandler.jstatic_SINGLETON <- function() { ScrollMapEventHandler.jclinit(); ScrollMapEventHandler.jcell_SINGLETON }
ScrollMapEventHandler.jsetstatic_SINGLETON <- function(jvalue) { ScrollMapEventHandler.jclinit(); ScrollMapEventHandler.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

ScrollMapEventHandler.jfields <- function(this) {
    invisible(NULL)
}

ScrollMapEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    ScrollMapEventHandler.jfields(this)
    invisible(this)
}
ScrollMapEventHandler.jnew_0 <- function() { this <- JR.newObject(ScrollMapEventHandler.jclass); ScrollMapEventHandler.jinit_0(this); this }

ScrollMapEventHandler.jm_getInstance_0 <- function() {
        return(ScrollMapEventHandler.jstatic_SINGLETON())
}

ScrollMapEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        scrollMapEventListenerInterface <- (eventListenerInterface)
        JR.send(scrollMapEventListenerInterface, "jm_onMoveEvent_1", eventObject)
}
JR.defineMethod(ScrollMapEventHandler.jclass, "jm_process_2", ScrollMapEventHandler.jvm_process_2)



