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

AutoCompoundRotationAnimation.jclass <- JR.newClass("AutoCompoundRotationAnimation", function() RotationAnimation.jclass, function() list(CompoundAnimationInterface.jclass),
    list(animationInterfaceArray = NULL), FALSE)
AutoCompoundRotationAnimation.jclinitDone <- FALSE
AutoCompoundRotationAnimation.jclinit <- function() {
    if (!AutoCompoundRotationAnimation.jclinitDone) {
        AutoCompoundRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AutoCompoundRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AutoCompoundRotationAnimation.jinit_2 <- function(this, animationInterfaceArray, animationBehavior) {
        RotationAnimation.jinit_3(this, AngleInfo.jm_getInstance_1(JR.get(AngleFactory.jm_getInstance_0(), "QUARTER_TOTAL_ANGLE")), CircularIndexUtil.jm_createInstance_1(4), animationBehavior)
        AutoCompoundRotationAnimation.jfields(this)
        this$animationInterfaceArray <- animationInterfaceArray
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(JR.alength(this$animationInterfaceArray))
    invisible(this)
}
AutoCompoundRotationAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AutoCompoundRotationAnimation.jclass); AutoCompoundRotationAnimation.jinit_2(this, jp1, jp2); this }

AutoCompoundRotationAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_setFrame_1", index)
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_setFrame_1", AutoCompoundRotationAnimation.jvm_setFrame_1)

AutoCompoundRotationAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_getFrame_0"))
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_getFrame_0", AutoCompoundRotationAnimation.jvm_getFrame_0)

AutoCompoundRotationAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_getAnimationSize_0"))
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_getAnimationSize_0", AutoCompoundRotationAnimation.jvm_getAnimationSize_0)

AutoCompoundRotationAnimation.jvm_getSize_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_getSize_0"))
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_getSize_0", AutoCompoundRotationAnimation.jvm_getSize_0)

AutoCompoundRotationAnimation.jvm_previousFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_previous_0")
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_previousFrame_0")
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_previousFrame_0", AutoCompoundRotationAnimation.jvm_previousFrame_0)

AutoCompoundRotationAnimation.jvm_nextFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_next_0")
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_nextFrame_0")
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_nextFrame_0", AutoCompoundRotationAnimation.jvm_nextFrame_0)

AutoCompoundRotationAnimation.jvm_previousRotation_0 <- function(this) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_previousRotation_0")
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_previousRotation_0", AutoCompoundRotationAnimation.jvm_previousRotation_0)

AutoCompoundRotationAnimation.jvm_nextRotation_0 <- function(this) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_nextRotation_0")
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_nextRotation_0", AutoCompoundRotationAnimation.jvm_nextRotation_0)

AutoCompoundRotationAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_setSequence_1", AutoCompoundRotationAnimation.jvm_setSequence_1)

AutoCompoundRotationAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_getSequence_0", AutoCompoundRotationAnimation.jvm_getSequence_0)

AutoCompoundRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_paintXY_3", graphics, x, y)
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_paintXY_3", AutoCompoundRotationAnimation.jvm_paintXY_3)

AutoCompoundRotationAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_paintThreedXYZ_4", graphics, x, y, z)
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_paintThreedXYZ_4", AutoCompoundRotationAnimation.jvm_paintThreedXYZ_4)

AutoCompoundRotationAnimation.jvm_getCurrentAnimation_0 <- function(this) {
        return(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")))
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_getCurrentAnimation_0", AutoCompoundRotationAnimation.jvm_getCurrentAnimation_0)

AutoCompoundRotationAnimation.jvm_nextAnimation_0 <- function(this) {
        frame <- JR.send(this, "jm_getFrame_0")
        JR.send(this$circularIndexUtil, "jm_next_0")
        JR.send(this, "jm_setFrame_1", frame)
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_nextAnimation_0", AutoCompoundRotationAnimation.jvm_nextAnimation_0)

AutoCompoundRotationAnimation.jvm_previousAnimation_0 <- function(this) {
        frame <- JR.send(this, "jm_getFrame_0")
        JR.send(this$circularIndexUtil, "jm_previous_0")
        JR.send(this, "jm_setFrame_1", frame)
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_previousAnimation_0", AutoCompoundRotationAnimation.jvm_previousAnimation_0)

AutoCompoundRotationAnimation.jvm_setAnimation_1 <- function(this, index) {
        frame <- JR.send(this, "jm_getFrame_0")
        JR.send(this$circularIndexUtil, "jm_setIndex_1", index)
        JR.send(this, "jm_setFrame_1", frame)
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_setAnimation_1", AutoCompoundRotationAnimation.jvm_setAnimation_1)

AutoCompoundRotationAnimation.jvm_setFrameByDirection_1 <- function(this, direction) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_setFrameByDirection_1", direction)
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_setFrameByDirection_1", AutoCompoundRotationAnimation.jvm_setFrameByDirection_1)

AutoCompoundRotationAnimation.jvm_setFrameToAngle_1 <- function(this, angle) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_setFrameToAngle_1", angle)
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_setFrameToAngle_1", AutoCompoundRotationAnimation.jvm_setFrameToAngle_1)

AutoCompoundRotationAnimation.jvm_adjustFrameToAngle_1 <- function(this, newAngle) {
        JR.send(this, "jm_adjustFrame_1", JR.send(newAngle, "jm_getValue_0"))
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_adjustFrameToAngle_1", AutoCompoundRotationAnimation.jvm_adjustFrameToAngle_1)

AutoCompoundRotationAnimation.jvm_adjustFrame_1 <- function(this, angle) {
        JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_adjustFrame_1", angle)
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_adjustFrame_1", AutoCompoundRotationAnimation.jvm_adjustFrame_1)

AutoCompoundRotationAnimation.jvm_getAngleInfoP_0 <- function(this) {
        return(JR.send(JR.aget(this$animationInterfaceArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_getAngleInfoP_0"))
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_getAngleInfoP_0", AutoCompoundRotationAnimation.jvm_getAngleInfoP_0)

AutoCompoundRotationAnimation.jvm_getAnimationInterfaceArray_0 <- function(this) {
        return(this$animationInterfaceArray)
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_getAnimationInterfaceArray_0", AutoCompoundRotationAnimation.jvm_getAnimationInterfaceArray_0)

AutoCompoundRotationAnimation.jvm_setAnimationInterfaceArray_1 <- function(this, animationInterfaceArray) {
        this$animationInterfaceArray <- animationInterfaceArray
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_setAnimationInterfaceArray_1", AutoCompoundRotationAnimation.jvm_setAnimationInterfaceArray_1)

AutoCompoundRotationAnimation.jvm_set_1 <- function(this, gl) {
        {
            index <- JR.alength(this$animationInterfaceArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$animationInterfaceArray, index), "jm_set_1", gl)
            }
        }
}
JR.defineMethod(AutoCompoundRotationAnimation.jclass, "jm_set_1", AutoCompoundRotationAnimation.jvm_set_1)



