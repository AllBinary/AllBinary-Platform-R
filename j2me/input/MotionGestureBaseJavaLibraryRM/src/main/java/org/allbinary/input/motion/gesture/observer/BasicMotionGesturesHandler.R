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
# package org.allbinary.input.motion.gesture.observer

BasicMotionGesturesHandler.jclass <- JR.newClass("BasicMotionGesturesHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
BasicMotionGesturesHandler.jcell_SINGLETON <- NULL
BasicMotionGesturesHandler.jclinitDone <- FALSE
BasicMotionGesturesHandler.jclinit <- function() {
    if (!BasicMotionGesturesHandler.jclinitDone) {
        BasicMotionGesturesHandler.jclinitDone <<- TRUE
        BasicMotionGesturesHandler.jcell_SINGLETON <<- BasicMotionGesturesHandler.jnew_0()
    }
    invisible(NULL)
}
BasicMotionGesturesHandler.jstatic_SINGLETON <- function() { BasicMotionGesturesHandler.jclinit(); BasicMotionGesturesHandler.jcell_SINGLETON }
BasicMotionGesturesHandler.jsetstatic_SINGLETON <- function(jvalue) { BasicMotionGesturesHandler.jclinit(); BasicMotionGesturesHandler.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

BasicMotionGesturesHandler.jfields <- function(this) {
    invisible(NULL)
}

BasicMotionGesturesHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    BasicMotionGesturesHandler.jfields(this)
    invisible(this)
}
BasicMotionGesturesHandler.jnew_0 <- function() { this <- JR.newObject(BasicMotionGesturesHandler.jclass); BasicMotionGesturesHandler.jinit_0(this); this }

BasicMotionGesturesHandler.jm_getInstance_0 <- function() {
        return(BasicMotionGesturesHandler.jstatic_SINGLETON())
}

BasicMotionGesturesHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        baseMotionGestureEventListener <- eventListenerInterface
        JR.send(baseMotionGestureEventListener, "jm_onMotionGestureEvent_1", eventObject)
}
JR.defineMethod(BasicMotionGesturesHandler.jclass, "jm_process_2", BasicMotionGesturesHandler.jvm_process_2)



