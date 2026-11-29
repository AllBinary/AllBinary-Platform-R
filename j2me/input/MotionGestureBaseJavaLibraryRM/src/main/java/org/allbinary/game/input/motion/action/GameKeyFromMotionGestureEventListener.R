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

GameKeyFromMotionGestureEventListener.jclass <- JR.newClass("GameKeyFromMotionGestureEventListener", function() CompleteMotionGestureInputEventListener.jclass, function() list(),
    list(logUtil = NULL, previousGameKeyEvent = NULL), FALSE)
GameKeyFromMotionGestureEventListener.jclinitDone <- FALSE
GameKeyFromMotionGestureEventListener.jclinit <- function() {
    if (!GameKeyFromMotionGestureEventListener.jclinitDone) {
        GameKeyFromMotionGestureEventListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameKeyFromMotionGestureEventListener.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$previousGameKeyEvent <- GameKeyEvent.jstatic_NONE()
    invisible(NULL)
}
GameKeyFromMotionGestureEventListener.jinit_0 <- function(this) {
    CompleteMotionGestureInputEventListener.jinit_0(this)
    GameKeyFromMotionGestureEventListener.jfields(this)
    invisible(this)
}
GameKeyFromMotionGestureEventListener.jnew_0 <- function() { this <- JR.newObject(GameKeyFromMotionGestureEventListener.jclass); GameKeyFromMotionGestureEventListener.jinit_0(this); this }

GameKeyFromMotionGestureEventListener.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(GameKeyFromMotionGestureEventListener.jclass, "jm_onEvent_1", GameKeyFromMotionGestureEventListener.jvm_onEvent_1)

GameKeyFromMotionGestureEventListener.jvm_onCompleteMotionGestureInputEvent_1 <- function(this, completeMotionGestureInputEvent) {
        jcaught1 <- tryCatch({
            gameKeyCompleteMotionGestureInputEvent <- completeMotionGestureInputEvent
            gameKeyEvent <- JR.send(gameKeyCompleteMotionGestureInputEvent, "jm_getGameKeyEvent_0")
            if (!JR.same(gameKeyEvent, this$previousGameKeyEvent)) {
                if (!JR.same(this$previousGameKeyEvent, GameKeyEvent.jstatic_NONE())) {
                    JR.send(UpGameKeyEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$previousGameKeyEvent)
                }
                this$previousGameKeyEvent <- gameKeyEvent
                if (!is.null(gameKeyEvent) && !JR.same(gameKeyEvent, GameKeyEvent.jstatic_NONE())) {
                    JR.send(DownGameKeyEventHandler.jm_getInstance_0(), "jm_fireEvent_1", gameKeyEvent)
                }
            }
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
JR.defineMethod(GameKeyFromMotionGestureEventListener.jclass, "jm_onCompleteMotionGestureInputEvent_1", GameKeyFromMotionGestureEventListener.jvm_onCompleteMotionGestureInputEvent_1)



