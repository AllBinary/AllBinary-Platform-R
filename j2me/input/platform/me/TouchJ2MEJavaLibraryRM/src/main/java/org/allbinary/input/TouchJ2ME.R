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
# package org.allbinary.input

#TouchJ2ME
TouchJ2ME.jclass <- JR.newClass("TouchJ2ME", function() JObject.jclass, function() list(),
    list(logUtil = NULL, DEVICE_ID = 0, motionRecognizer = NULL), FALSE)
TouchJ2ME.jclinitDone <- FALSE
TouchJ2ME.jclinit <- function() {
    if (!TouchJ2ME.jclinitDone) {
        TouchJ2ME.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchJ2ME.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$DEVICE_ID <- 0
    this$motionRecognizer <- AllMotionRecognizer.jnew_0()
    invisible(NULL)
}

TouchJ2ME.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchJ2ME.jfields(this)
        motionGesturesHandler <- JR.send(JR.send(this$motionRecognizer, "jm_getMotionGestureRecognizer_0"), "jm_getMotionGesturesHandler_0")
        JR.send(motionGesturesHandler, "jm_addListenerInterface_1", GameMotionGestureListener.jnew_1(MotionGestureReceiveInterfaceFactory.jm_getInstance_0()))
    invisible(this)
}
TouchJ2ME.jnew_0 <- function() { this <- JR.newObject(TouchJ2ME.jclass); TouchJ2ME.jinit_0(this); this }

TouchJ2ME.jvm_pointerDragged_2 <- function(this, x, y) {
        jcaught1 <- tryCatch({
            JR.send(this$motionRecognizer, "jm_processDraggedMotionEvent_4", x, y, this$DEVICE_ID, 0)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "pointerDragged", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TouchJ2ME.jclass, "jm_pointerDragged_2", TouchJ2ME.jvm_pointerDragged_2)

TouchJ2ME.jvm_pointerPressed_2 <- function(this, x, y) {
        jcaught1 <- tryCatch({
            JR.send(this$motionRecognizer, "jm_processStartMotionEvent_4", x, y, this$DEVICE_ID, 0)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "pointerPressed", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TouchJ2ME.jclass, "jm_pointerPressed_2", TouchJ2ME.jvm_pointerPressed_2)

TouchJ2ME.jvm_pointerReleased_2 <- function(this, x, y) {
        jcaught1 <- tryCatch({
            JR.send(this$motionRecognizer, "jm_processEndMotionEvent_4", x, y, this$DEVICE_ID, 0)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "pointerReleased", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TouchJ2ME.jclass, "jm_pointerReleased_2", TouchJ2ME.jvm_pointerReleased_2)



