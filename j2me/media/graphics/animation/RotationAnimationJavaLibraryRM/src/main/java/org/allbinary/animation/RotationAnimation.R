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

RotationAnimation.jclass <- JR.newClass("RotationAnimation", function() IndexedAnimation.jclass, function() list(RotationAnimationInterface.jclass),
    list(frameUtil = NULL, directionUtil = NULL, angleInfo = NULL, circularIndexUtil = NULL), FALSE)
RotationAnimation.jclinitDone <- FALSE
RotationAnimation.jclinit <- function() {
    if (!RotationAnimation.jclinitDone) {
        RotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RotationAnimation.jfields <- function(this) {
    this$frameUtil <- FrameUtil.jm_getInstance_0()
    this$directionUtil <- DirectionUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RotationAnimation.jinit_3 <- function(this, angleInfo, circularIndexUtil, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        RotationAnimation.jfields(this)
        this$angleInfo <- angleInfo
        this$circularIndexUtil <- circularIndexUtil
    invisible(this)
}
RotationAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(RotationAnimation.jclass); RotationAnimation.jinit_3(this, jp1, jp2, jp3); this }

RotationAnimation.jvm_nextRotationX_0 <- function(this) {
}
JR.defineMethod(RotationAnimation.jclass, "jm_nextRotationX_0", RotationAnimation.jvm_nextRotationX_0)

RotationAnimation.jvm_previousRotationX_0 <- function(this) {
}
JR.defineMethod(RotationAnimation.jclass, "jm_previousRotationX_0", RotationAnimation.jvm_previousRotationX_0)

RotationAnimation.jvm_nextRotation_0 <- function(this) {
        JR.send(this$angleInfo, "jm_adjustAngle_1", JR.send(this$circularIndexUtil, "jm_next_0"))
}
JR.defineMethod(RotationAnimation.jclass, "jm_nextRotation_0", RotationAnimation.jvm_nextRotation_0)

RotationAnimation.jvm_previousRotation_0 <- function(this) {
        JR.send(this$angleInfo, "jm_adjustAngle_1", JR.send(this$circularIndexUtil, "jm_previous_0"))
}
JR.defineMethod(RotationAnimation.jclass, "jm_previousRotation_0", RotationAnimation.jvm_previousRotation_0)

RotationAnimation.jvm_nextRotationZ_0 <- function(this) {
}
JR.defineMethod(RotationAnimation.jclass, "jm_nextRotationZ_0", RotationAnimation.jvm_nextRotationZ_0)

RotationAnimation.jvm_previousRotationZ_0 <- function(this) {
}
JR.defineMethod(RotationAnimation.jclass, "jm_previousRotationZ_0", RotationAnimation.jvm_previousRotationZ_0)

RotationAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.send(this$circularIndexUtil, "jm_setIndex_1", index)
        newFrame <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        JR.send(this$angleInfo, "jm_adjustAngle_1", newFrame)
}
JR.defineMethod(RotationAnimation.jclass, "jm_setFrame_1", RotationAnimation.jvm_setFrame_1)

RotationAnimation.jvm_setFrameByDirection_1 <- function(this, direction) {
        angle <- JR.send(this$directionUtil, "jm_getFrameAngle_1", direction)
        JR.send(this, "jm_adjustFrameToAngle_1", angle)
}
JR.defineMethod(RotationAnimation.jclass, "jm_setFrameByDirection_1", RotationAnimation.jvm_setFrameByDirection_1)

RotationAnimation.jvm_setFrameToAngle_1 <- function(this, angle) {
        JR.send(this, "jm_adjustFrameToAngle_1", angle)
}
JR.defineMethod(RotationAnimation.jclass, "jm_setFrameToAngle_1", RotationAnimation.jvm_setFrameToAngle_1)

RotationAnimation.jvm_adjustFrameToAngle_1 <- function(this, angle) {
        JR.send(this, "jm_adjustFrame_1", JR.send(angle, "jm_getValue_0"))
}
JR.defineMethod(RotationAnimation.jclass, "jm_adjustFrameToAngle_1", RotationAnimation.jvm_adjustFrameToAngle_1)

RotationAnimation.jvm_adjustFrame_1 <- function(this, angle) {
        JR.send(this, "jm_setFrame_1", JR.send(this$frameUtil, "jm_getFrameForAngle_2", angle, JR.send(JR.send(this$angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getAngleIncrement_0")))
}
JR.defineMethod(RotationAnimation.jclass, "jm_adjustFrame_1", RotationAnimation.jvm_adjustFrame_1)

RotationAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(this$circularIndexUtil, "jm_getIndex_0"))
}
JR.defineMethod(RotationAnimation.jclass, "jm_getFrame_0", RotationAnimation.jvm_getFrame_0)

RotationAnimation.jvm_getSize_0 <- function(this) {
        return(JR.send(this$circularIndexUtil, "jm_getSize_0"))
}
JR.defineMethod(RotationAnimation.jclass, "jm_getSize_0", RotationAnimation.jvm_getSize_0)

RotationAnimation.jvm_getAngleInfoP_0 <- function(this) {
        return(this$angleInfo)
}
JR.defineMethod(RotationAnimation.jclass, "jm_getAngleInfoP_0", RotationAnimation.jvm_getAngleInfoP_0)

RotationAnimation.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.sendSuper(RotationAnimation.jclass, this, "jm_toString_0")), "jm_append_1", "circularIndexUtil: "), "jm_append_1", JR.toString(this$circularIndexUtil)), "jm_append_1", "angleInfo: "), "jm_append_1", JR.toString(this$angleInfo))))
}
JR.defineMethod(RotationAnimation.jclass, "jm_toString_0", RotationAnimation.jvm_toString_0)



