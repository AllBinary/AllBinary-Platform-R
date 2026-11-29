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

MirrorMotionGestureEventUtil.jclass <- JR.newClass("MirrorMotionGestureEventUtil", function() JObject.jclass, function() list(),
    list(motionEventCircularPool = NULL), FALSE)
MirrorMotionGestureEventUtil.jcell_instance <- NULL
MirrorMotionGestureEventUtil.jclinitDone <- FALSE
MirrorMotionGestureEventUtil.jclinit <- function() {
    if (!MirrorMotionGestureEventUtil.jclinitDone) {
        MirrorMotionGestureEventUtil.jclinitDone <<- TRUE
        MirrorMotionGestureEventUtil.jcell_instance <<- MirrorMotionGestureEventUtil.jnew_0()
    }
    invisible(NULL)
}
MirrorMotionGestureEventUtil.jstatic_instance <- function() { MirrorMotionGestureEventUtil.jclinit(); MirrorMotionGestureEventUtil.jcell_instance }
MirrorMotionGestureEventUtil.jsetstatic_instance <- function(jvalue) { MirrorMotionGestureEventUtil.jclinit(); MirrorMotionGestureEventUtil.jcell_instance <<- jvalue; invisible(jvalue) }

MirrorMotionGestureEventUtil.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

MirrorMotionGestureEventUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MirrorMotionGestureEventUtil.jfields(this)
        this$motionEventCircularPool <- MotionEventCircularPool.jm_createPool_1(Integer.jstatic_MAX_VALUE())
    invisible(this)
}
MirrorMotionGestureEventUtil.jnew_0 <- function() { this <- JR.newObject(MirrorMotionGestureEventUtil.jclass); MirrorMotionGestureEventUtil.jinit_0(this); this }

MirrorMotionGestureEventUtil.jvm_mirrorVerticle_2 <- function(this, motionGestureEvent, halfWidth) {
        event <- JR.send(this$motionEventCircularPool, "jm_getInstance_1", JR.send(motionGestureEvent, "jm_getMotionGesture_0"))
        previousNewX <- JR.send(this, "jm_getNewX_2", JR.send(JR.send(motionGestureEvent, "jm_getPreviousPoint_0"), "jm_getX_0"), halfWidth)
        currentNewX <- JR.send(this, "jm_getNewX_2", JR.send(JR.send(motionGestureEvent, "jm_getCurrentPoint_0"), "jm_getX_0"), halfWidth)
        pointFactory <- PointFactory.jm_getInstance_0()
        mirroredPreviousPoint <- JR.send(pointFactory, "jm_createXY_2", previousNewX, JR.send(JR.send(motionGestureEvent, "jm_getPreviousPoint_0"), "jm_getY_0"))
        mirroredCurrentPoint <- JR.send(pointFactory, "jm_createXY_2", currentNewX, JR.send(JR.send(motionGestureEvent, "jm_getCurrentPoint_0"), "jm_getY_0"))
        JR.send(event, "jm_setPreviousPoint_1", mirroredPreviousPoint)
        JR.send(event, "jm_setCurrentPoint_1", mirroredCurrentPoint)
        return(event)
}
JR.defineMethod(MirrorMotionGestureEventUtil.jclass, "jm_mirrorVerticle_2", MirrorMotionGestureEventUtil.jvm_mirrorVerticle_2)

MirrorMotionGestureEventUtil.jvm_getNewX_2 <- function(this, x, halfWidth) {
        newX <- 0
        if (x > halfWidth) {
            newX <- JR.i32(halfWidth - (JR.i32(x - halfWidth)))
        } else {
            newX <- JR.i32(halfWidth + (JR.i32(halfWidth - x)))
        }
        return(newX)
}
JR.defineMethod(MirrorMotionGestureEventUtil.jclass, "jm_getNewX_2", MirrorMotionGestureEventUtil.jvm_getNewX_2)

MirrorMotionGestureEventUtil.jm_getInstance_0 <- function() {
        return(MirrorMotionGestureEventUtil.jstatic_instance())
}



