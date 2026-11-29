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

MovedMotionGesturesHandler.jclass <- JR.newClass("MovedMotionGesturesHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
MovedMotionGesturesHandler.jcell_SINGLETON <- NULL
MovedMotionGesturesHandler.jclinitDone <- FALSE
MovedMotionGesturesHandler.jclinit <- function() {
    if (!MovedMotionGesturesHandler.jclinitDone) {
        MovedMotionGesturesHandler.jclinitDone <<- TRUE
        MovedMotionGesturesHandler.jcell_SINGLETON <<- MovedMotionGesturesHandler.jnew_0()
    }
    invisible(NULL)
}
MovedMotionGesturesHandler.jstatic_SINGLETON <- function() { MovedMotionGesturesHandler.jclinit(); MovedMotionGesturesHandler.jcell_SINGLETON }
MovedMotionGesturesHandler.jsetstatic_SINGLETON <- function(jvalue) { MovedMotionGesturesHandler.jclinit(); MovedMotionGesturesHandler.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

MovedMotionGesturesHandler.jfields <- function(this) {
    invisible(NULL)
}

MovedMotionGesturesHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    MovedMotionGesturesHandler.jfields(this)
    invisible(this)
}
MovedMotionGesturesHandler.jnew_0 <- function() { this <- JR.newObject(MovedMotionGesturesHandler.jclass); MovedMotionGesturesHandler.jinit_0(this); this }

MovedMotionGesturesHandler.jm_getInstance_0 <- function() {
        return(MovedMotionGesturesHandler.jstatic_SINGLETON())
}

MovedMotionGesturesHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        baseMotionGestureEventListener <- eventListenerInterface
        JR.send(baseMotionGestureEventListener, "jm_onMotionGestureEvent_1", eventObject)
}
JR.defineMethod(MovedMotionGesturesHandler.jclass, "jm_process_2", MovedMotionGesturesHandler.jvm_process_2)



