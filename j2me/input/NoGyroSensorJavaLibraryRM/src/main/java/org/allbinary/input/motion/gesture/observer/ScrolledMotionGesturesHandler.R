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

ScrolledMotionGesturesHandler.jclass <- JR.newClass("ScrolledMotionGesturesHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
ScrolledMotionGesturesHandler.jcell_SINGLETON <- NULL
ScrolledMotionGesturesHandler.jclinitDone <- FALSE
ScrolledMotionGesturesHandler.jclinit <- function() {
    if (!ScrolledMotionGesturesHandler.jclinitDone) {
        ScrolledMotionGesturesHandler.jclinitDone <<- TRUE
        ScrolledMotionGesturesHandler.jcell_SINGLETON <<- ScrolledMotionGesturesHandler.jnew_0()
    }
    invisible(NULL)
}
ScrolledMotionGesturesHandler.jstatic_SINGLETON <- function() { ScrolledMotionGesturesHandler.jclinit(); ScrolledMotionGesturesHandler.jcell_SINGLETON }
ScrolledMotionGesturesHandler.jsetstatic_SINGLETON <- function(jvalue) { ScrolledMotionGesturesHandler.jclinit(); ScrolledMotionGesturesHandler.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

ScrolledMotionGesturesHandler.jfields <- function(this) {
    invisible(NULL)
}

ScrolledMotionGesturesHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    ScrolledMotionGesturesHandler.jfields(this)
    invisible(this)
}
ScrolledMotionGesturesHandler.jnew_0 <- function() { this <- JR.newObject(ScrolledMotionGesturesHandler.jclass); ScrolledMotionGesturesHandler.jinit_0(this); this }

ScrolledMotionGesturesHandler.jm_getInstance_0 <- function() {
        return(ScrolledMotionGesturesHandler.jstatic_SINGLETON())
}

ScrolledMotionGesturesHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        baseMotionGestureEventListener <- eventListenerInterface
        JR.send(baseMotionGestureEventListener, "jm_onScrolledMotionGestureEvent_1", eventObject)
}
JR.defineMethod(ScrolledMotionGesturesHandler.jclass, "jm_process_2", ScrolledMotionGesturesHandler.jvm_process_2)



