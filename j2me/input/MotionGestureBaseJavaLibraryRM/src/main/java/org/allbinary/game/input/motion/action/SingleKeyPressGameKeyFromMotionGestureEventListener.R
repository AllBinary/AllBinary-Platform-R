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

SingleKeyPressGameKeyFromMotionGestureEventListener.jclass <- JR.newClass("SingleKeyPressGameKeyFromMotionGestureEventListener", function() CompleteMotionGestureInputEventListener.jclass, function() list(),
    list(logUtil = NULL), FALSE)
SingleKeyPressGameKeyFromMotionGestureEventListener.jclinitDone <- FALSE
SingleKeyPressGameKeyFromMotionGestureEventListener.jclinit <- function() {
    if (!SingleKeyPressGameKeyFromMotionGestureEventListener.jclinitDone) {
        SingleKeyPressGameKeyFromMotionGestureEventListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SingleKeyPressGameKeyFromMotionGestureEventListener.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
SingleKeyPressGameKeyFromMotionGestureEventListener.jinit_0 <- function(this) {
    CompleteMotionGestureInputEventListener.jinit_0(this)
    SingleKeyPressGameKeyFromMotionGestureEventListener.jfields(this)
    invisible(this)
}
SingleKeyPressGameKeyFromMotionGestureEventListener.jnew_0 <- function() { this <- JR.newObject(SingleKeyPressGameKeyFromMotionGestureEventListener.jclass); SingleKeyPressGameKeyFromMotionGestureEventListener.jinit_0(this); this }

SingleKeyPressGameKeyFromMotionGestureEventListener.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(SingleKeyPressGameKeyFromMotionGestureEventListener.jclass, "jm_onEvent_1", SingleKeyPressGameKeyFromMotionGestureEventListener.jvm_onEvent_1)

SingleKeyPressGameKeyFromMotionGestureEventListener.jvm_onCompleteMotionGestureInputEvent_1 <- function(this, completeMotionGestureInputEvent) {
        jcaught1 <- tryCatch({
            gameKeyCompleteMotionGestureInputEvent <- completeMotionGestureInputEvent
            gameKeyEvent <- JR.send(gameKeyCompleteMotionGestureInputEvent, "jm_getGameKeyEvent_0")
            JR.send(PressGameKeyEventHandler.jm_getInstance_0(), "jm_fireEvent_1", gameKeyEvent)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "onCompleteMotionGestureInputEvent", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(SingleKeyPressGameKeyFromMotionGestureEventListener.jclass, "jm_onCompleteMotionGestureInputEvent_1", SingleKeyPressGameKeyFromMotionGestureEventListener.jvm_onCompleteMotionGestureInputEvent_1)



