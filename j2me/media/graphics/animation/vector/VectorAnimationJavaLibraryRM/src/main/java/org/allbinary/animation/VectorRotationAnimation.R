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

VectorRotationAnimation.jclass <- JR.newClass("VectorRotationAnimation", function() VectorBaseRotationAnimation.jclass, function() list(),
    list(), FALSE)
VectorRotationAnimation.jclinitDone <- FALSE
VectorRotationAnimation.jclinit <- function() {
    if (!VectorRotationAnimation.jclinitDone) {
        VectorRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VectorRotationAnimation.jfields <- function(this) {
    invisible(NULL)
}

VectorRotationAnimation.jinit_3 <- function(this, currentPoints, basicColor, animationBehavior) {
        VectorBaseRotationAnimation.jinit_4(this, AngleInfo.jm_getInstance_1(JR.i16((JR.idiv(JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.alength(currentPoints))))), currentPoints, basicColor, animationBehavior)
        VectorRotationAnimation.jfields(this)
        JR.send(this$angleInfo, "jm_adjustAngle_1", JR.send(this, "jm_getFrame_0"))
    invisible(this)
}
VectorRotationAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(VectorRotationAnimation.jclass); VectorRotationAnimation.jinit_3(this, jp1, jp2, jp3); this }

VectorRotationAnimation.jvm_setFrameByDirection_1 <- function(this, direction) {
        angle <- JR.send(this$directionUtil, "jm_getFrameAngle_1", direction)
        JR.send(this, "jm_adjustFrameToAngle_1", angle)
}
JR.defineMethod(VectorRotationAnimation.jclass, "jm_setFrameByDirection_1", VectorRotationAnimation.jvm_setFrameByDirection_1)

VectorRotationAnimation.jvm_setFrameToAngle_1 <- function(this, angle) {
        JR.send(this, "jm_adjustFrameToAngle_1", angle)
}
JR.defineMethod(VectorRotationAnimation.jclass, "jm_setFrameToAngle_1", VectorRotationAnimation.jvm_setFrameToAngle_1)

VectorRotationAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.sendSuper(VectorRotationAnimation.jclass, this, "jm_setFrame_1", index)
        JR.send(this$angleInfo, "jm_adjustAngle_1", JR.send(this, "jm_getFrame_0"))
}
JR.defineMethod(VectorRotationAnimation.jclass, "jm_setFrame_1", VectorRotationAnimation.jvm_setFrame_1)

VectorRotationAnimation.jvm_adjustFrame_1 <- function(this, newAngle) {
        JR.send(this, "jm_setFrame_1", JR.send(this$frameUtil, "jm_getFrameForAngle_2", newAngle, JR.send(JR.send(this$angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getAngleIncrement_0")))
}
JR.defineMethod(VectorRotationAnimation.jclass, "jm_adjustFrame_1", VectorRotationAnimation.jvm_adjustFrame_1)

VectorRotationAnimation.jvm_adjustFrameToAngle_1 <- function(this, newAngle) {
        JR.send(this, "jm_adjustFrame_1", JR.send(newAngle, "jm_getValue_0"))
}
JR.defineMethod(VectorRotationAnimation.jclass, "jm_adjustFrameToAngle_1", VectorRotationAnimation.jvm_adjustFrameToAngle_1)



