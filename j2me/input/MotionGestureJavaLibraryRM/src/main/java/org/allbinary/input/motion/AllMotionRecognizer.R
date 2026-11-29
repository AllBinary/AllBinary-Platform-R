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
# package org.allbinary.input.motion

AllMotionRecognizer.jclass <- JR.newClass("AllMotionRecognizer", function() MotionRecognizer.jclass, function() list(),
    list(logUtil = NULL, motionGestureRecognizer = NULL, touchButtonProcessing = FALSE, touchButtonRecognizer = NULL, id = 0, lastX = 0, lastY = 0), FALSE)
AllMotionRecognizer.jcell_index <- 0
AllMotionRecognizer.jcell_pointCircularPool <- NULL
AllMotionRecognizer.jclinitDone <- FALSE
AllMotionRecognizer.jclinit <- function() {
    if (!AllMotionRecognizer.jclinitDone) {
        AllMotionRecognizer.jclinitDone <<- TRUE
        AllMotionRecognizer.jcell_index <<- 0
        AllMotionRecognizer.jcell_pointCircularPool <<- GPointCircularPool.jnew_1(40)
    }
    invisible(NULL)
}
AllMotionRecognizer.jstatic_index <- function() { AllMotionRecognizer.jclinit(); AllMotionRecognizer.jcell_index }
AllMotionRecognizer.jsetstatic_index <- function(jvalue) { AllMotionRecognizer.jclinit(); AllMotionRecognizer.jcell_index <<- jvalue; invisible(jvalue) }
AllMotionRecognizer.jstatic_pointCircularPool <- function() { AllMotionRecognizer.jclinit(); AllMotionRecognizer.jcell_pointCircularPool }
AllMotionRecognizer.jsetstatic_pointCircularPool <- function(jvalue) { AllMotionRecognizer.jclinit(); AllMotionRecognizer.jcell_pointCircularPool <<- jvalue; invisible(jvalue) }

AllMotionRecognizer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    this$touchButtonProcessing <- FALSE
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AllMotionRecognizer.jinit_0 <- function(this) {
    MotionRecognizer.jinit_0(this)
    AllMotionRecognizer.jfields(this)
        this$id <- { jvalue <- AllMotionRecognizer.jstatic_index(); AllMotionRecognizer.jsetstatic_index(JR.i32(jvalue + 1)); jvalue }
        this$motionGestureRecognizer <- MotionGestureRecognizer.jnew_1(this$id)
        this$touchButtonRecognizer <- TouchButtonRecognizer.jnew_0()
    invisible(this)
}
AllMotionRecognizer.jnew_0 <- function() { this <- JR.newObject(AllMotionRecognizer.jclass); AllMotionRecognizer.jinit_0(this); this }

AllMotionRecognizer.jvm_processStartMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
        if (JR.send(this$touchButtonRecognizer, "jm_pressTouchButtonInput_3", x, y, deviceId)) {
            this$touchButtonProcessing <- TRUE
        }
        if (!this$touchButtonProcessing) {
            point <- JR.send(AllMotionRecognizer.jstatic_pointCircularPool(), "jm_getNextInstance_0")
            JR.send(point, "jm_setX_1", x)
            JR.send(point, "jm_setY_1", y)
            JR.send(this$motionGestureRecognizer, "jm_processPressedMotionEvent_3", point, deviceId, modifiers)
        }
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_processStartMotionEvent_4", AllMotionRecognizer.jvm_processStartMotionEvent_4)

AllMotionRecognizer.jvm_processEndMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
        if (JR.send(this$touchButtonRecognizer, "jm_releaseTouchButtonInput_3", x, y, deviceId)) {
            invisible(NULL)
        }
        if (!this$touchButtonProcessing) {
            point <- JR.send(AllMotionRecognizer.jstatic_pointCircularPool(), "jm_getNextInstance_0")
            JR.send(point, "jm_setX_1", x)
            JR.send(point, "jm_setY_1", y)
            JR.send(this$motionGestureRecognizer, "jm_processReleasedMotionEvent_3", point, deviceId, modifiers)
        }
        if (this$touchButtonProcessing) {
            this$touchButtonProcessing <- FALSE
        }
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_processEndMotionEvent_4", AllMotionRecognizer.jvm_processEndMotionEvent_4)

AllMotionRecognizer.jvm_processDraggedMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
        if (this$touchButtonProcessing) {
            JR.send(this$touchButtonRecognizer, "jm_pressTouchButtonInput_3", x, y, deviceId)
        }
        if (!this$touchButtonProcessing) {
            point <- JR.send(AllMotionRecognizer.jstatic_pointCircularPool(), "jm_getNextInstance_0")
            JR.send(point, "jm_setX_1", x)
            JR.send(point, "jm_setY_1", y)
            JR.send(this$motionGestureRecognizer, "jm_processDraggedMotionEvent_3", point, deviceId, modifiers)
        }
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_processDraggedMotionEvent_4", AllMotionRecognizer.jvm_processDraggedMotionEvent_4)

AllMotionRecognizer.jvm_processMovedMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
        if (x != this$lastX || y != this$lastY) {
            this$lastX <- x
            this$lastY <- y
            point <- JR.send(AllMotionRecognizer.jstatic_pointCircularPool(), "jm_getNextInstance_0")
            JR.send(point, "jm_setX_1", x)
            JR.send(point, "jm_setY_1", y)
            JR.send(this$motionGestureRecognizer, "jm_processMovedMotionEvent_3", point, deviceId, modifiers)
        }
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_processMovedMotionEvent_4", AllMotionRecognizer.jvm_processMovedMotionEvent_4)

AllMotionRecognizer.jvm_processScrolledMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
        point <- JR.send(AllMotionRecognizer.jstatic_pointCircularPool(), "jm_getNextInstance_0")
        JR.send(point, "jm_setX_1", x)
        JR.send(point, "jm_setY_1", y)
        JR.send(this$motionGestureRecognizer, "jm_processScrolledMotionEvent_3", point, deviceId, modifiers)
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_processScrolledMotionEvent_4", AllMotionRecognizer.jvm_processScrolledMotionEvent_4)

AllMotionRecognizer.jvm_getMotionGestureRecognizer_0 <- function(this) {
        return(this$motionGestureRecognizer)
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_getMotionGestureRecognizer_0", AllMotionRecognizer.jvm_getMotionGestureRecognizer_0)



