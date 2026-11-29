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
# package org.allbinary.android.input.motion.api5

GameInputMotionEventProcessorAPI5.jclass <- JR.newClass("GameInputMotionEventProcessorAPI5", function() BaseGameInputMotionEventProcessor.jclass, function() list(),
    list(logUtil = NULL, displayInfo = NULL, motionRecognizerArray = NULL, TOTAL_MINUS_ONE = 0), FALSE)
GameInputMotionEventProcessorAPI5.jcell_instance <- NULL
GameInputMotionEventProcessorAPI5.jclinitDone <- FALSE
GameInputMotionEventProcessorAPI5.jclinit <- function() {
    if (!GameInputMotionEventProcessorAPI5.jclinitDone) {
        GameInputMotionEventProcessorAPI5.jclinitDone <<- TRUE
        GameInputMotionEventProcessorAPI5.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
GameInputMotionEventProcessorAPI5.jstatic_instance <- function() { GameInputMotionEventProcessorAPI5.jclinit(); GameInputMotionEventProcessorAPI5.jcell_instance }
GameInputMotionEventProcessorAPI5.jsetstatic_instance <- function(jvalue) { GameInputMotionEventProcessorAPI5.jclinit(); GameInputMotionEventProcessorAPI5.jcell_instance <<- jvalue; invisible(jvalue) }

GameInputMotionEventProcessorAPI5.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GameInputMotionEventProcessorAPI5.jinit_0 <- function(this) {
    BaseGameInputMotionEventProcessor.jinit_0(this)
    GameInputMotionEventProcessorAPI5.jfields(this)
        size <- JR.get(GameInputMotionInfoAPI5.jm_getInstance_0(), "MAX_POINTERS")
        this$motionRecognizerArray <- JR.newArray(NULL, size)
        this$TOTAL_MINUS_ONE <- size
        {
            index <- 0
            while (index < size) {
            JR.aset(this$motionRecognizerArray, index, AllMotionRecognizer.jnew_0())
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
GameInputMotionEventProcessorAPI5.jnew_0 <- function() { this <- JR.newObject(GameInputMotionEventProcessorAPI5.jclass); GameInputMotionEventProcessorAPI5.jinit_0(this); this }

GameInputMotionEventProcessorAPI5.jm_getInstance_0 <- function() {
        if (JR.same(GameInputMotionEventProcessorAPI5.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            GameInputMotionEventProcessorAPI5.jsetstatic_instance(GameInputMotionEventProcessorAPI5.jnew_0())
        }
        return(GameInputMotionEventProcessorAPI5.jstatic_instance())
}

GameInputMotionEventProcessorAPI5.jvm_isValid_1 <- function(this, pointerId) {
        if (pointerId > this$TOTAL_MINUS_ONE) {
            message <- "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: "
            ForcedLogUtil.jm_log_2(JR.concat(JR.str(message), JR.str(pointerId)), this)
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(GameInputMotionEventProcessorAPI5.jclass, "jm_isValid_1", GameInputMotionEventProcessorAPI5.jvm_isValid_1)

GameInputMotionEventProcessorAPI5.jvm_process_1 <- function(this, motionEvent) {
        jcaught1 <- tryCatch({
            action <- JR.send(motionEvent, "jm_getAction_0")
            total <- JR.alength(this$motionRecognizerArray)
            if (total > JR.send(motionEvent, "jm_getPointerCount_0")) {
                total <- JR.send(motionEvent, "jm_getPointerCount_0")
            } else {
                message <- "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): "
                ForcedLogUtil.jm_log_2(JR.concat(JR.str(message), JR.str(JR.send(motionEvent, "jm_getPointerCount_0"))), this)
            }
            totalMinusOne <- JR.i32(total - 1)
            if (JR.same(action, MotionEvent.jstatic_ACTION_DOWN())) {
                {
                    pointerIndex <- totalMinusOne
                    while (pointerIndex >= 0) {
                    pointerId <- JR.send(motionEvent, "jm_getPointerId_1", pointerIndex)
                    if (JR.send(this, "jm_isValid_1", pointerId)) {
                        scalableListener <- JR.send(this$displayInfo, "jm_getScalableListener_0")
                        x <- ((JR.i32(JR.send(motionEvent, "jm_getX_1", pointerIndex) - JR.send(this$displayInfo, "jm_getLeft_0"))) / JR.send(scalableListener, "jm_getRatio_1", JR.send(this$displayInfo, "jm_getRatio_0")))
                        y <- ((JR.i32(JR.send(motionEvent, "jm_getY_1", pointerIndex) - JR.send(this$displayInfo, "jm_getTop_0"))) / JR.send(scalableListener, "jm_getRatio_1", JR.send(this$displayInfo, "jm_getRatio_0")))
                        JR.send(JR.aget(this$motionRecognizerArray, pointerId), "jm_processStartMotionEvent_4", x, y, JR.send(motionEvent, "jm_getDeviceId_0"), 0)
                    }
                        pointerIndex <- JR.i32(pointerIndex - 1)
                    }
                }
            } else if (JR.same(action, MotionEvent.jstatic_ACTION_UP()) || JR.same(action, MotionEvent.jstatic_ACTION_CANCEL())) {
                {
                    pointerIndex <- totalMinusOne
                    while (pointerIndex >= 0) {
                    pointerId <- JR.send(motionEvent, "jm_getPointerId_1", pointerIndex)
                    if (JR.send(this, "jm_isValid_1", pointerId)) {
                        scalableListener <- JR.send(this$displayInfo, "jm_getScalableListener_0")
                        x <- ((JR.i32(JR.send(motionEvent, "jm_getX_1", pointerIndex) - JR.send(this$displayInfo, "jm_getLeft_0"))) / JR.send(scalableListener, "jm_getRatio_1", JR.send(this$displayInfo, "jm_getRatio_0")))
                        y <- ((JR.i32(JR.send(motionEvent, "jm_getY_1", pointerIndex) - JR.send(this$displayInfo, "jm_getTop_0"))) / JR.send(scalableListener, "jm_getRatio_1", JR.send(this$displayInfo, "jm_getRatio_0")))
                        JR.send(JR.aget(this$motionRecognizerArray, pointerId), "jm_processEndMotionEvent_4", x, y, JR.send(motionEvent, "jm_getDeviceId_0"), 0)
                    }
                        pointerIndex <- JR.i32(pointerIndex - 1)
                    }
                }
            } else if (JR.same(action, MotionEvent.jstatic_ACTION_MOVE())) {
                {
                    pointerIndex <- totalMinusOne
                    while (pointerIndex >= 0) {
                    pointerId <- JR.send(motionEvent, "jm_getPointerId_1", pointerIndex)
                    if (JR.send(this, "jm_isValid_1", pointerId)) {
                        scalableListener <- JR.send(this$displayInfo, "jm_getScalableListener_0")
                        x <- ((JR.i32(JR.send(motionEvent, "jm_getX_1", pointerIndex) - JR.send(this$displayInfo, "jm_getLeft_0"))) / JR.send(scalableListener, "jm_getRatio_1", JR.send(this$displayInfo, "jm_getRatio_0")))
                        y <- ((JR.i32(JR.send(motionEvent, "jm_getY_1", pointerIndex) - JR.send(this$displayInfo, "jm_getTop_0"))) / JR.send(scalableListener, "jm_getRatio_1", JR.send(this$displayInfo, "jm_getRatio_0")))
                        JR.send(JR.aget(this$motionRecognizerArray, pointerId), "jm_processDraggedMotionEvent_4", x, y, JR.send(motionEvent, "jm_getDeviceId_0"), 0)
                    }
                        pointerIndex <- JR.i32(pointerIndex - 1)
                    }
                }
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
JR.defineMethod(GameInputMotionEventProcessorAPI5.jclass, "jm_process_1", GameInputMotionEventProcessorAPI5.jvm_process_1)



