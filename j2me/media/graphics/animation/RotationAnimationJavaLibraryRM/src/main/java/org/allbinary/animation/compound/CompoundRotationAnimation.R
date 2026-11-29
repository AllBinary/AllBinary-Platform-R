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
# package org.allbinary.animation.compound

CompoundRotationAnimation.jclass <- JR.newClass("CompoundRotationAnimation", function() RotationAnimation.jclass, function() list(CompoundAnimationInterface.jclass),
    list(animationInterfaceArray = NULL), FALSE)
CompoundRotationAnimation.jclinitDone <- FALSE
CompoundRotationAnimation.jclinit <- function() {
    if (!CompoundRotationAnimation.jclinitDone) {
        CompoundRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompoundRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CompoundRotationAnimation.jinit_2 <- function(this, animationInterfaceArray, animationBehavior) {
        RotationAnimation.jinit_3(this, AngleInfo.jm_getInstance_1(JR.get(AngleFactory.jm_getInstance_0(), "QUARTER_TOTAL_ANGLE")), CircularIndexUtil.jm_createInstance_1(4), animationBehavior)
        CompoundRotationAnimation.jfields(this)
        this$animationInterfaceArray <- animationInterfaceArray
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(JR.alength(this$animationInterfaceArray))
    invisible(this)
}
CompoundRotationAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CompoundRotationAnimation.jclass); CompoundRotationAnimation.jinit_2(this, jp1, jp2); this }

CompoundRotationAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_setFrame_1", index)
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_setFrame_1", CompoundRotationAnimation.jvm_setFrame_1)

CompoundRotationAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_getFrame_0"))
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_getFrame_0", CompoundRotationAnimation.jvm_getFrame_0)

CompoundRotationAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_getAnimationSize_0"))
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_getAnimationSize_0", CompoundRotationAnimation.jvm_getAnimationSize_0)

CompoundRotationAnimation.jvm_getSize_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_getSize_0"))
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_getSize_0", CompoundRotationAnimation.jvm_getSize_0)

CompoundRotationAnimation.jvm_previousFrame_0 <- function(this) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_previousFrame_0")
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_previousFrame_0", CompoundRotationAnimation.jvm_previousFrame_0)

CompoundRotationAnimation.jvm_nextFrame_0 <- function(this) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_nextFrame_0")
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_nextFrame_0", CompoundRotationAnimation.jvm_nextFrame_0)

CompoundRotationAnimation.jvm_previousRotation_0 <- function(this) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_previousRotation_0")
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_previousRotation_0", CompoundRotationAnimation.jvm_previousRotation_0)

CompoundRotationAnimation.jvm_nextRotation_0 <- function(this) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_nextRotation_0")
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_nextRotation_0", CompoundRotationAnimation.jvm_nextRotation_0)

CompoundRotationAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_setSequence_1", CompoundRotationAnimation.jvm_setSequence_1)

CompoundRotationAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_getSequence_0", CompoundRotationAnimation.jvm_getSequence_0)

CompoundRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_paintXY_3", graphics, x, y)
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_paintXY_3", CompoundRotationAnimation.jvm_paintXY_3)

CompoundRotationAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_paintThreedXYZ_4", graphics, x, y, z)
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_paintThreedXYZ_4", CompoundRotationAnimation.jvm_paintThreedXYZ_4)

CompoundRotationAnimation.jvm_getCurrentAnimation_0 <- function(this) {
        return(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")))
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_getCurrentAnimation_0", CompoundRotationAnimation.jvm_getCurrentAnimation_0)

CompoundRotationAnimation.jvm_nextAnimation_0 <- function(this) {
        frame <- JR.send(this, "jm_getFrame_0")
        JR.send(this$circularIndexUtil, "jm_next_0")
        JR.send(this, "jm_setFrame_1", frame)
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_nextAnimation_0", CompoundRotationAnimation.jvm_nextAnimation_0)

CompoundRotationAnimation.jvm_previousAnimation_0 <- function(this) {
        frame <- JR.send(this, "jm_getFrame_0")
        JR.send(this$circularIndexUtil, "jm_previous_0")
        JR.send(this, "jm_setFrame_1", frame)
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_previousAnimation_0", CompoundRotationAnimation.jvm_previousAnimation_0)

CompoundRotationAnimation.jvm_setAnimation_1 <- function(this, index) {
        frame <- JR.send(this, "jm_getFrame_0")
        JR.send(this$circularIndexUtil, "jm_setIndex_1", index)
        JR.send(this, "jm_setFrame_1", frame)
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_setAnimation_1", CompoundRotationAnimation.jvm_setAnimation_1)

CompoundRotationAnimation.jvm_setFrameByDirection_1 <- function(this, direction) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_setFrameByDirection_1", direction)
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_setFrameByDirection_1", CompoundRotationAnimation.jvm_setFrameByDirection_1)

CompoundRotationAnimation.jvm_setFrameToAngle_1 <- function(this, angle) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_setFrameToAngle_1", angle)
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_setFrameToAngle_1", CompoundRotationAnimation.jvm_setFrameToAngle_1)

CompoundRotationAnimation.jvm_adjustFrameToAngle_1 <- function(this, newAngle) {
        JR.send(this, "jm_adjustFrame_1", JR.send(newAngle, "jm_getValue_0"))
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_adjustFrameToAngle_1", CompoundRotationAnimation.jvm_adjustFrameToAngle_1)

CompoundRotationAnimation.jvm_adjustFrame_1 <- function(this, angle) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_adjustFrame_1", angle)
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_adjustFrame_1", CompoundRotationAnimation.jvm_adjustFrame_1)

CompoundRotationAnimation.jvm_getAngleInfoP_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_getAngleInfoP_0"))
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_getAngleInfoP_0", CompoundRotationAnimation.jvm_getAngleInfoP_0)

CompoundRotationAnimation.jvm_getAnimationInterfaceArray_0 <- function(this) {
        return(this$animationInterfaceArray)
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_getAnimationInterfaceArray_0", CompoundRotationAnimation.jvm_getAnimationInterfaceArray_0)

CompoundRotationAnimation.jvm_setAnimationInterfaceArray_1 <- function(this, animationInterfaceArray) {
        this$animationInterfaceArray <- animationInterfaceArray
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_setAnimationInterfaceArray_1", CompoundRotationAnimation.jvm_setAnimationInterfaceArray_1)

CompoundRotationAnimation.jvm_set_1 <- function(this, gl) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_set_1", gl)
            }
        }
}
JR.defineMethod(CompoundRotationAnimation.jclass, "jm_set_1", CompoundRotationAnimation.jvm_set_1)



