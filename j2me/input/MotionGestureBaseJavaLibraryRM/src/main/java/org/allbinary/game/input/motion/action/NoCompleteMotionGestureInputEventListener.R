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
# package org.allbinary.game.input.motion.action

NoCompleteMotionGestureInputEventListener.jclass <- JR.newClass("NoCompleteMotionGestureInputEventListener", function() CompleteMotionGestureInputEventListener.jclass, function() list(),
    list(), FALSE)
NoCompleteMotionGestureInputEventListener.jcell_instance <- NULL
NoCompleteMotionGestureInputEventListener.jclinitDone <- FALSE
NoCompleteMotionGestureInputEventListener.jclinit <- function() {
    if (!NoCompleteMotionGestureInputEventListener.jclinitDone) {
        NoCompleteMotionGestureInputEventListener.jclinitDone <<- TRUE
        NoCompleteMotionGestureInputEventListener.jcell_instance <<- NoCompleteMotionGestureInputEventListener.jnew_0()
    }
    invisible(NULL)
}
NoCompleteMotionGestureInputEventListener.jstatic_instance <- function() { NoCompleteMotionGestureInputEventListener.jclinit(); NoCompleteMotionGestureInputEventListener.jcell_instance }
NoCompleteMotionGestureInputEventListener.jsetstatic_instance <- function(jvalue) { NoCompleteMotionGestureInputEventListener.jclinit(); NoCompleteMotionGestureInputEventListener.jcell_instance <<- jvalue; invisible(jvalue) }

NoCompleteMotionGestureInputEventListener.jfields <- function(this) {
    invisible(NULL)
}

NoCompleteMotionGestureInputEventListener.jinit_0 <- function(this) {
    CompleteMotionGestureInputEventListener.jinit_0(this)
    NoCompleteMotionGestureInputEventListener.jfields(this)
    invisible(this)
}
NoCompleteMotionGestureInputEventListener.jnew_0 <- function() { this <- JR.newObject(NoCompleteMotionGestureInputEventListener.jclass); NoCompleteMotionGestureInputEventListener.jinit_0(this); this }

NoCompleteMotionGestureInputEventListener.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(NoCompleteMotionGestureInputEventListener.jclass, "jm_onEvent_1", NoCompleteMotionGestureInputEventListener.jvm_onEvent_1)

NoCompleteMotionGestureInputEventListener.jvm_onCompleteMotionGestureInputEvent_1 <- function(this, completeMotionGestureInputEvent) {
}
JR.defineMethod(NoCompleteMotionGestureInputEventListener.jclass, "jm_onCompleteMotionGestureInputEvent_1", NoCompleteMotionGestureInputEventListener.jvm_onCompleteMotionGestureInputEvent_1)

NoCompleteMotionGestureInputEventListener.jm_getInstance_0 <- function() {
        return(NoCompleteMotionGestureInputEventListener.jstatic_instance())
}



