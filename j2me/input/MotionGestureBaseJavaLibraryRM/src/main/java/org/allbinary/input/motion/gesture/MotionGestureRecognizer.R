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
# package org.allbinary.input.motion.gesture

MotionGestureRecognizer.jclass <- JR.newClass("MotionGestureRecognizer", function() JObject.jclass, function() list(),
    list(logUtil = NULL, j2seMath = NULL, origin = NULL, previous = NULL, intermediate = NULL, line = NULL, motionGesturesHandler = NULL, movedMotionGesturesHandler = NULL, scrolledMotionGesturesHandler = NULL, motionEventCircularPool = NULL), FALSE)
MotionGestureRecognizer.jclinitDone <- FALSE
MotionGestureRecognizer.jclinit <- function() {
    if (!MotionGestureRecognizer.jclinitDone) {
        MotionGestureRecognizer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionGestureRecognizer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$j2seMath <- J2SEMath.jm_getInstance_0()
    this$origin <- JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")
    this$previous <- this$origin
    this$intermediate <- this$origin
    this$line <- Line.jnew_2(this$origin, this$origin)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MotionGestureRecognizer.jinit_1 <- function(this, id) {
    JObject.jinit_0(this)
    MotionGestureRecognizer.jfields(this)
        this$motionEventCircularPool <- MotionEventCircularPool.jm_createPool_1(id)
        motionGesturesHandler <- BasicEventHandler.jnew_0()
        movedMotionGesturesHandler <- motionGesturesHandler
        scrolledMotionGesturesHandler <- motionGesturesHandler
        jcaught1 <- tryCatch({
            motionGesturesHandler <- BasicMotionGesturesHandler.jm_getInstance_0()
            movedMotionGesturesHandler <- MovedMotionGesturesHandler.jm_getInstance_0()
            scrolledMotionGesturesHandler <- ScrolledMotionGesturesHandler.jm_getInstance_0()
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
        this$motionGesturesHandler <- motionGesturesHandler
        this$movedMotionGesturesHandler <- movedMotionGesturesHandler
        this$scrolledMotionGesturesHandler <- scrolledMotionGesturesHandler
    invisible(this)
}
MotionGestureRecognizer.jnew_1 <- function(jp1) { this <- JR.newObject(MotionGestureRecognizer.jclass); MotionGestureRecognizer.jinit_1(this, jp1); this }

MotionGestureRecognizer.jvm_processPressedMotionEvent_3 <- function(this, current, deviceId, button) {
        this$intermediate <- this$origin
        this$previous <- this$origin
        event <- JR.send(this$motionEventCircularPool, "jm_getInstance_1", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "PRESSED"))
        JR.send(event, "jm_setPreviousPoint_1", this$previous)
        JR.send(event, "jm_setCurrentPoint_1", current)
        JR.send(this$motionGesturesHandler, "jm_fireEvent_1", event)
        return(TRUE)
}
JR.defineMethod(MotionGestureRecognizer.jclass, "jm_processPressedMotionEvent_3", MotionGestureRecognizer.jvm_processPressedMotionEvent_3)

MotionGestureRecognizer.jvm_processReleasedMotionEvent_3 <- function(this, current, deviceId, button) {
        event <- JR.send(this$motionEventCircularPool, "jm_getInstance_1", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "RELEASED"))
        JR.send(event, "jm_setPreviousPoint_1", this$previous)
        JR.send(event, "jm_setCurrentPoint_1", current)
        JR.send(this$motionGesturesHandler, "jm_fireEvent_1", event)
        return(TRUE)
}
JR.defineMethod(MotionGestureRecognizer.jclass, "jm_processReleasedMotionEvent_3", MotionGestureRecognizer.jvm_processReleasedMotionEvent_3)

MotionGestureRecognizer.jvm_processDraggedMotionEvent_3 <- function(this, current, deviceId, buttonMask) {
        if (JR.same(this$previous, this$origin) || JR.same(this$intermediate, this$origin)) {
            this$previous <- current
            this$intermediate <- current
            return(invisible(NULL))
        }
        JR.send(this$line, "jm_setP1_1", this$previous)
        JR.send(this$line, "jm_setP2_1", current)
        minimumMotionGesture <- JR.send(MotionGestureConfigurationFactory.jm_getInstance_0(), "jm_getMinimumMotionGesture_0")
        if (JR.send(this$j2seMath, "jm_abs_1", JR.f32(JR.send(this$line, "jm_getDeltaX_0"))) < minimumMotionGesture && JR.send(this$j2seMath, "jm_abs_1", JR.f32(JR.send(this$line, "jm_getDeltaY_0"))) < minimumMotionGesture) {
            this$intermediate <- current
            return(invisible(NULL))
        }
        gradient <- JR.send(this$line, "jm_getGradient_0")
        absGradient <- JR.send(this$j2seMath, "jm_abs_1", JR.f32(gradient))
        conf <- MotionGestureConfigurationFactory.jm_getInstance_0()
        touchMotionGestureFactory <- TouchMotionGestureFactory.jm_getInstance_0()
        newMotionGesture <- JR.get(touchMotionGestureFactory, "NO_MOTION")
        diagonalToleranceHigher <- 12.0
        diagonalToleranceLower <- 12.0
        if (JR.send(conf, "jm_isDiagonalMotionGestureAllowed_0")) {
            diagonalToleranceHigher <- (JR.i32(90 - JR.send(conf, "jm_getDiagonalTolerance_0")))
            diagonalToleranceLower <- JR.send(conf, "jm_getDiagonalTolerance_0")
        }
        if (absGradient > Math.jm_tan_1(Math.jm_toRadians_1(diagonalToleranceHigher))) {
            if (JR.send(this$line, "jm_getDeltaY_0") > 0) {
                newMotionGesture <- JR.get(touchMotionGestureFactory, "UP")
            } else {
                newMotionGesture <- JR.get(touchMotionGestureFactory, "DOWN")
            }
        } else {
            if (absGradient < Math.jm_tan_1(Math.jm_toRadians_1(diagonalToleranceLower))) {
                if (JR.send(this$line, "jm_getDeltaX_0") > 0) {
                    newMotionGesture <- JR.get(touchMotionGestureFactory, "LEFT")
                } else {
                    newMotionGesture <- JR.get(touchMotionGestureFactory, "RIGHT")
                }
            } else {
                if (gradient > 0) {
                    if (JR.send(this$line, "jm_getDeltaX_0") > 0) {
                        newMotionGesture <- JR.get(touchMotionGestureFactory, "DIAGONAL_UP_LEFT")
                    } else {
                        newMotionGesture <- JR.get(touchMotionGestureFactory, "DIAGONAL_DOWN_RIGHT")
                    }
                } else {
                    if (JR.send(this$line, "jm_getDeltaX_0") > 0) {
                        newMotionGesture <- JR.get(touchMotionGestureFactory, "DIAGONAL_DOWN_LEFT")
                    } else {
                        newMotionGesture <- JR.get(touchMotionGestureFactory, "DIAGONAL_UP_RIGHT")
                    }
                }
            }
        }
        this$previous <- current
        this$intermediate <- current
        event <- JR.send(this$motionEventCircularPool, "jm_getInstance_1", newMotionGesture)
        JR.send(event, "jm_setPreviousPoint_1", this$previous)
        JR.send(event, "jm_setCurrentPoint_1", current)
        JR.send(this$motionGesturesHandler, "jm_fireEvent_1", event)
        return(invisible(NULL))
}
JR.defineMethod(MotionGestureRecognizer.jclass, "jm_processDraggedMotionEvent_3", MotionGestureRecognizer.jvm_processDraggedMotionEvent_3)

MotionGestureRecognizer.jvm_processMovedMotionEvent_3 <- function(this, current, deviceId, button) {
        event <- JR.send(this$motionEventCircularPool, "jm_getInstance_1", JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "NO_MOTION"))
        JR.send(event, "jm_setPreviousPoint_1", this$previous)
        JR.send(event, "jm_setCurrentPoint_1", current)
        JR.send(this$movedMotionGesturesHandler, "jm_fireEvent_1", event)
        return(TRUE)
}
JR.defineMethod(MotionGestureRecognizer.jclass, "jm_processMovedMotionEvent_3", MotionGestureRecognizer.jvm_processMovedMotionEvent_3)

MotionGestureRecognizer.jvm_processScrolledMotionEvent_3 <- function(this, current, deviceId, button) {
        touchMotionGestureFactory <- TouchMotionGestureFactory.jm_getInstance_0()
        newMotionGesture <- JR.get(touchMotionGestureFactory, "NO_MOTION")
        if (button > 0) {
            newMotionGesture <- JR.get(touchMotionGestureFactory, "SCROLL_UP")
        } else if (button < 0) {
            newMotionGesture <- JR.get(touchMotionGestureFactory, "SCROLL_DOWN")
        }
        event <- JR.send(this$motionEventCircularPool, "jm_getInstance_1", newMotionGesture)
        JR.send(event, "jm_setPreviousPoint_1", this$previous)
        JR.send(event, "jm_setCurrentPoint_1", current)
        JR.send(this$scrolledMotionGesturesHandler, "jm_fireEvent_1", event)
        return(TRUE)
}
JR.defineMethod(MotionGestureRecognizer.jclass, "jm_processScrolledMotionEvent_3", MotionGestureRecognizer.jvm_processScrolledMotionEvent_3)

MotionGestureRecognizer.jvm_getMotionGesturesHandler_0 <- function(this) {
        return(this$motionGesturesHandler)
}
JR.defineMethod(MotionGestureRecognizer.jclass, "jm_getMotionGesturesHandler_0", MotionGestureRecognizer.jvm_getMotionGesturesHandler_0)



