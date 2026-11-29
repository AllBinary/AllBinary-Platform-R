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

ReleaseControlledMotionGestureListener.jclass <- JR.newClass("ReleaseControlledMotionGestureListener", function() JObject.jclass, function() list(MotionGestureEventListener.jclass),
    list(logUtil = NULL, commonStrings = NULL, currentMotionGesture = NULL, isMouseGestureOccurring = FALSE, motionGestureCollection = NULL, signed = NULL), FALSE)
ReleaseControlledMotionGestureListener.jclinitDone <- FALSE
ReleaseControlledMotionGestureListener.jclinit <- function() {
    if (!ReleaseControlledMotionGestureListener.jclinitDone) {
        ReleaseControlledMotionGestureListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ReleaseControlledMotionGestureListener.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$currentMotionGesture <- JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "NO_MOTION")
    this$isMouseGestureOccurring <- FALSE
    this$motionGestureCollection <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
}

ReleaseControlledMotionGestureListener.jinit_1 <- function(this, signed) {
    JObject.jinit_0(this)
    ReleaseControlledMotionGestureListener.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        this$signed <- signed
    invisible(this)
}
ReleaseControlledMotionGestureListener.jnew_1 <- function(jp1) { this <- JR.newObject(ReleaseControlledMotionGestureListener.jclass); ReleaseControlledMotionGestureListener.jinit_1(this, jp1); this }

ReleaseControlledMotionGestureListener.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this)
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onEvent_1", ReleaseControlledMotionGestureListener.jvm_onEvent_1)

ReleaseControlledMotionGestureListener.jvm_onUpMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onUpMotionGestureEvent_1", ReleaseControlledMotionGestureListener.jvm_onUpMotionGestureEvent_1)

ReleaseControlledMotionGestureListener.jvm_onDownMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onDownMotionGestureEvent_1", ReleaseControlledMotionGestureListener.jvm_onDownMotionGestureEvent_1)

ReleaseControlledMotionGestureListener.jvm_onLeftMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onLeftMotionGestureEvent_1", ReleaseControlledMotionGestureListener.jvm_onLeftMotionGestureEvent_1)

ReleaseControlledMotionGestureListener.jvm_onRightMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onRightMotionGestureEvent_1", ReleaseControlledMotionGestureListener.jvm_onRightMotionGestureEvent_1)

ReleaseControlledMotionGestureListener.jvm_onDiagonalDownRightMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onDiagonalDownRightMotionGestureEvent_1", ReleaseControlledMotionGestureListener.jvm_onDiagonalDownRightMotionGestureEvent_1)

ReleaseControlledMotionGestureListener.jvm_onDiagonalDownLeftMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onDiagonalDownLeftMotionGestureEvent_1", ReleaseControlledMotionGestureListener.jvm_onDiagonalDownLeftMotionGestureEvent_1)

ReleaseControlledMotionGestureListener.jvm_onDiagonalUpRightMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onDiagonalUpRightMotionGestureEvent_1", ReleaseControlledMotionGestureListener.jvm_onDiagonalUpRightMotionGestureEvent_1)

ReleaseControlledMotionGestureListener.jvm_onDiagonalUpLeftMotionGestureEvent_1 <- function(this, ev) {
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onDiagonalUpLeftMotionGestureEvent_1", ReleaseControlledMotionGestureListener.jvm_onDiagonalUpLeftMotionGestureEvent_1)

ReleaseControlledMotionGestureListener.jvm_onPressedMotionGestureEvent_1 <- function(this, ev) {
        this$isMouseGestureOccurring <- TRUE
        this$currentMotionGesture <- JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "NO_MOTION")
        JR.send(this, "jm_onMotionGestureEvent_1", ev)
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onPressedMotionGestureEvent_1", ReleaseControlledMotionGestureListener.jvm_onPressedMotionGestureEvent_1)

ReleaseControlledMotionGestureListener.jvm_onScrolledMotionGestureEvent_1 <- function(this, motionGestureEvent) {
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onScrolledMotionGestureEvent_1", ReleaseControlledMotionGestureListener.jvm_onScrolledMotionGestureEvent_1)

ReleaseControlledMotionGestureListener.jvm_released_1 <- function(this, ev) {
        jcaught1 <- tryCatch({
            if (this$isMouseGestureOccurring == FALSE) {
                return(invisible(NULL))
            }
            this$isMouseGestureOccurring <- FALSE
            JR.send(this$signed, "jm_onMotionGestureCompleted_1", this$motionGestureCollection)
            JR.send(this$motionGestureCollection, "jm_clear_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "EXCEPTION_LABEL")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.send(ev, "jm_getMotionGesture_0")))), this, "release", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_released_1", ReleaseControlledMotionGestureListener.jvm_released_1)

ReleaseControlledMotionGestureListener.jvm_onMotionGestureEvent_1 <- function(this, ev) {
        if (this$isMouseGestureOccurring == FALSE) {
            return(invisible(NULL))
        }
        motionGestureInput <- JR.send(ev, "jm_getMotionGesture_0")
        if (JR.same(motionGestureInput, JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "PRESSED"))) {
            JR.send(this, "jm_onPressedMotionGestureEvent_1", ev)
        } else if (JR.same(motionGestureInput, JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "RELEASED"))) {
            JR.send(this, "jm_released_1", ev)
        } else {
            if (!JR.same(this$currentMotionGesture, motionGestureInput)) {
                this$currentMotionGesture <- motionGestureInput
                JR.send(this$motionGestureCollection, "jm_add_1", JR.send(ev, "jm_getMotionGesture_0"))
            }
        }
}
JR.defineMethod(ReleaseControlledMotionGestureListener.jclass, "jm_onMotionGestureEvent_1", ReleaseControlledMotionGestureListener.jvm_onMotionGestureEvent_1)



