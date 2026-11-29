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

GameMotionGestureListener.jclass <- JR.newClass("GameMotionGestureListener", function() JObject.jclass, function() list(MotionGestureEventListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, motionGestureCollection = NULL, touchGestureCollection = NULL, signed = NULL), FALSE)
GameMotionGestureListener.jclinitDone <- FALSE
GameMotionGestureListener.jclinit <- function() {
    if (!GameMotionGestureListener.jclinitDone) {
        GameMotionGestureListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameMotionGestureListener.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$motionGestureCollection <- BasicArrayListD.jnew_0()
    this$touchGestureCollection <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
}

GameMotionGestureListener.jinit_1 <- function(this, signed) {
    JObject.jinit_0(this)
    GameMotionGestureListener.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$signed <- signed
    invisible(this)
}
GameMotionGestureListener.jnew_1 <- function(jp1) { this <- JR.newObject(GameMotionGestureListener.jclass); GameMotionGestureListener.jinit_1(this, jp1); this }

GameMotionGestureListener.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this)
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onEvent_1", GameMotionGestureListener.jvm_onEvent_1)

GameMotionGestureListener.jvm_onUpMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onUpMotionGestureEvent_1", GameMotionGestureListener.jvm_onUpMotionGestureEvent_1)

GameMotionGestureListener.jvm_onDownMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onDownMotionGestureEvent_1", GameMotionGestureListener.jvm_onDownMotionGestureEvent_1)

GameMotionGestureListener.jvm_onLeftMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onLeftMotionGestureEvent_1", GameMotionGestureListener.jvm_onLeftMotionGestureEvent_1)

GameMotionGestureListener.jvm_onRightMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onRightMotionGestureEvent_1", GameMotionGestureListener.jvm_onRightMotionGestureEvent_1)

GameMotionGestureListener.jvm_onDiagonalDownRightMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onDiagonalDownRightMotionGestureEvent_1", GameMotionGestureListener.jvm_onDiagonalDownRightMotionGestureEvent_1)

GameMotionGestureListener.jvm_onDiagonalDownLeftMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onDiagonalDownLeftMotionGestureEvent_1", GameMotionGestureListener.jvm_onDiagonalDownLeftMotionGestureEvent_1)

GameMotionGestureListener.jvm_onDiagonalUpRightMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onDiagonalUpRightMotionGestureEvent_1", GameMotionGestureListener.jvm_onDiagonalUpRightMotionGestureEvent_1)

GameMotionGestureListener.jvm_onDiagonalUpLeftMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onDiagonalUpLeftMotionGestureEvent_1", GameMotionGestureListener.jvm_onDiagonalUpLeftMotionGestureEvent_1)

GameMotionGestureListener.jvm_onPressedMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this$touchGestureCollection, "jm_add_1", JR.send(ev, "jm_getMotionGesture_0"))
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onPressedMotionGestureEvent_1", GameMotionGestureListener.jvm_onPressedMotionGestureEvent_1)

GameMotionGestureListener.jvm_released_1 <- function(this, ev) {
        jcaught1 <- tryCatch({
            JR.send(this$touchGestureCollection, "jm_add_1", JR.send(ev, "jm_getMotionGesture_0"))
            JR.send(this$signed, "jm_onMotionGestureCompleted_1", this$touchGestureCollection)
            JR.send(this$touchGestureCollection, "jm_clear_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.get(this$commonStrings, "EXCEPTION_LABEL"))
            JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.send(ev, "jm_getMotionGesture_0")))
            JR.send(this$logUtil, "jm_put_4", JR.toString(stringBuffer), this, "release", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_released_1", GameMotionGestureListener.jvm_released_1)

GameMotionGestureListener.jvm_onScrolledMotionGestureEvent_1 <- function(this, motionGestureEvent) {
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onScrolledMotionGestureEvent_1", GameMotionGestureListener.jvm_onScrolledMotionGestureEvent_1)

GameMotionGestureListener.jvm_onMotionGestureEvent_1 <- function(this, ev) {
        jcaught1 <- tryCatch({
            motionGestureInput <- JR.send(ev, "jm_getMotionGesture_0")
            if (JR.same(motionGestureInput, JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "PRESSED"))) {
                JR.send(this, "jm_onPressedMotionGestureEvent_1", ev)
            } else if (JR.same(motionGestureInput, JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "RELEASED"))) {
                JR.send(this, "jm_released_1", ev)
            } else {
                JR.send(this$motionGestureCollection, "jm_add_1", motionGestureInput)
                JR.send(this$signed, "jm_onMotionGestureCompleted_1", this$motionGestureCollection)
                JR.send(this$motionGestureCollection, "jm_clear_0")
                JR.send(this$touchGestureCollection, "jm_clear_0")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.get(this$commonStrings, "EXCEPTION_LABEL"))
            JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.send(ev, "jm_getMotionGesture_0")))
            JR.send(this$logUtil, "jm_put_4", JR.toString(stringBuffer), this, "onMotionGestureEvent", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GameMotionGestureListener.jclass, "jm_onMotionGestureEvent_1", GameMotionGestureListener.jvm_onMotionGestureEvent_1)



