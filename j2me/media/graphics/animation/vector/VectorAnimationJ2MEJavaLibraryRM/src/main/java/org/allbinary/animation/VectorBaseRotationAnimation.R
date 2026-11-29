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
# package org.allbinary.animation

VectorBaseRotationAnimation.jclass <- JR.newClass("VectorBaseRotationAnimation", function() RotationAnimation.jclass, function() list(VectorAnimationInterface.jclass),
    list(currentPoints = NULL), FALSE)
VectorBaseRotationAnimation.jclinitDone <- FALSE
VectorBaseRotationAnimation.jclinit <- function() {
    if (!VectorBaseRotationAnimation.jclinitDone) {
        VectorBaseRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VectorBaseRotationAnimation.jfields <- function(this) {
    this$currentPoints <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY_ARRAY_ARRAY")
    invisible(NULL)
}

VectorBaseRotationAnimation.jinit_4 <- function(this, angleInfo, currentPoints, basicColor, animationBehavior) {
        RotationAnimation.jinit_3(this, angleInfo, CircularIndexUtil.jm_createInstance_1(JR.idiv(360, JR.send(JR.send(angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getAngleIncrement_0"))), animationBehavior)
        VectorBaseRotationAnimation.jfields(this)
        JR.send(this, "jm_setPoints_1", currentPoints)
        JR.send(this, "jm_setBasicColorP_1", basicColor)
    invisible(this)
}
VectorBaseRotationAnimation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(VectorBaseRotationAnimation.jclass); VectorBaseRotationAnimation.jinit_4(this, jp1, jp2, jp3, jp4); this }

VectorBaseRotationAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_getAnimationSize_0", VectorBaseRotationAnimation.jvm_getAnimationSize_0)

VectorBaseRotationAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(this$circularIndexUtil, "jm_getIndex_0"))
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_getFrame_0", VectorBaseRotationAnimation.jvm_getFrame_0)

VectorBaseRotationAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.send(this$circularIndexUtil, "jm_setIndex_1", index)
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_setFrame_1", VectorBaseRotationAnimation.jvm_setFrame_1)

VectorBaseRotationAnimation.jvm_nextFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_next_0")
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_nextFrame_0", VectorBaseRotationAnimation.jvm_nextFrame_0)

VectorBaseRotationAnimation.jvm_previousFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_previous_0")
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_previousFrame_0", VectorBaseRotationAnimation.jvm_previousFrame_0)

VectorBaseRotationAnimation.jvm_getSize_0 <- function(this) {
        return(JR.alength(this$currentPoints))
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_getSize_0", VectorBaseRotationAnimation.jvm_getSize_0)

VectorBaseRotationAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_setSequence_1", VectorBaseRotationAnimation.jvm_setSequence_1)

VectorBaseRotationAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_getSequence_0", VectorBaseRotationAnimation.jvm_getSequence_0)

VectorBaseRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, this$basicColor)
        jcaught1 <- tryCatch({
            nextPointX <- 0
            nextPointY <- 0
            nextPoint <- NULL
            point <- NULL
            currentPointsFrame <- JR.aget(this$currentPoints, JR.send(this$circularIndexUtil, "jm_getIndex_0"))
            size <- JR.alength(currentPointsFrame)
            index <- JR.i32(size - 2)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
                nextPoint <- JR.aget(currentPointsFrame, index)
                point <- JR.aget(currentPointsFrame, JR.i32(index + 1))
                nextPointX <- JR.aget(nextPoint, 0)
                nextPointY <- JR.aget(nextPoint, 1)
                if (nextPointX != 1000) {
                    JR.send(graphics, "jm_drawLine_4", JR.i32(JR.aget(point, 0) + x), JR.i32(JR.aget(point, 1) + y), JR.i32(nextPointX + x), JR.i32(nextPointY + y))
                } else {
                    index <- JR.i32(index - 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "paintVectors", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_paintXY_3", VectorBaseRotationAnimation.jvm_paintXY_3)

VectorBaseRotationAnimation.jvm_getPoints_1 <- function(this, frame) {
        return(JR.aget(this$currentPoints, frame))
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_getPoints_1", VectorBaseRotationAnimation.jvm_getPoints_1)

VectorBaseRotationAnimation.jvm_setPoints_1 <- function(this, currentPoints) {
        this$currentPoints <- currentPoints
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(JR.alength(this$currentPoints))
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_setPoints_1", VectorBaseRotationAnimation.jvm_setPoints_1)

VectorBaseRotationAnimation.jvm_getBasicColorP_0 <- function(this) {
        return(JR.sendSuper(VectorBaseRotationAnimation.jclass, this, "jm_getBasicColorP_0"))
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_getBasicColorP_0", VectorBaseRotationAnimation.jvm_getBasicColorP_0)

VectorBaseRotationAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        JR.sendSuper(VectorBaseRotationAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
}
JR.defineMethod(VectorBaseRotationAnimation.jclass, "jm_setBasicColorP_1", VectorBaseRotationAnimation.jvm_setBasicColorP_1)



