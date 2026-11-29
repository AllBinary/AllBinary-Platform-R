#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion.api1

GameInputMotionEventProcessorAPI1.jclass <- JR.newClass("GameInputMotionEventProcessorAPI1", function() BaseGameInputMotionEventProcessor.jclass, function() list(),
    list(logUtil = NULL, motionRecognizer = NULL), FALSE)
GameInputMotionEventProcessorAPI1.jcell_instance <- NULL
GameInputMotionEventProcessorAPI1.jclinitDone <- FALSE
GameInputMotionEventProcessorAPI1.jclinit <- function() {
    if (!GameInputMotionEventProcessorAPI1.jclinitDone) {
        GameInputMotionEventProcessorAPI1.jclinitDone <<- TRUE
        GameInputMotionEventProcessorAPI1.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
GameInputMotionEventProcessorAPI1.jstatic_instance <- function() { GameInputMotionEventProcessorAPI1.jclinit(); GameInputMotionEventProcessorAPI1.jcell_instance }
GameInputMotionEventProcessorAPI1.jsetstatic_instance <- function(jvalue) { GameInputMotionEventProcessorAPI1.jclinit(); GameInputMotionEventProcessorAPI1.jcell_instance <<- jvalue; invisible(jvalue) }

GameInputMotionEventProcessorAPI1.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$motionRecognizer <- AllMotionRecognizer.jnew_0()
    invisible(NULL)
}

GameInputMotionEventProcessorAPI1.jinit_0 <- function(this) {
    BaseGameInputMotionEventProcessor.jinit_0(this)
    GameInputMotionEventProcessorAPI1.jfields(this)
    invisible(this)
}
GameInputMotionEventProcessorAPI1.jnew_0 <- function() { this <- JR.newObject(GameInputMotionEventProcessorAPI1.jclass); GameInputMotionEventProcessorAPI1.jinit_0(this); this }

GameInputMotionEventProcessorAPI1.jm_getInstance_0 <- function() {
        if (JR.same(GameInputMotionEventProcessorAPI1.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            GameInputMotionEventProcessorAPI1.jsetstatic_instance(GameInputMotionEventProcessorAPI1.jnew_0())
        }
        return(GameInputMotionEventProcessorAPI1.jstatic_instance())
}

GameInputMotionEventProcessorAPI1.jvm_process_1 <- function(this, motionEvent) {
        jcaught1 <- tryCatch({
            x <- JR.send(motionEvent, "jm_getX_0")
            y <- JR.send(motionEvent, "jm_getY_0")
            action <- JR.send(motionEvent, "jm_getAction_0")
            if (JR.same(action, MotionEvent.jstatic_ACTION_DOWN())) {
                JR.send(this$motionRecognizer, "jm_processStartMotionEvent_4", x, y, JR.send(motionEvent, "jm_getDeviceId_0"), 0)
            } else if (JR.same(action, MotionEvent.jstatic_ACTION_UP()) || JR.same(action, MotionEvent.jstatic_ACTION_CANCEL())) {
                JR.send(this$motionRecognizer, "jm_processEndMotionEvent_4", x, y, JR.send(motionEvent, "jm_getDeviceId_0"), 0)
            } else if (JR.same(action, MotionEvent.jstatic_ACTION_MOVE())) {
                JR.send(this$motionRecognizer, "jm_processDraggedMotionEvent_4", x, y, JR.send(motionEvent, "jm_getDeviceId_0"), 0)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameInputMotionEventProcessorAPI1.jclass, "jm_process_1", GameInputMotionEventProcessorAPI1.jvm_process_1)



