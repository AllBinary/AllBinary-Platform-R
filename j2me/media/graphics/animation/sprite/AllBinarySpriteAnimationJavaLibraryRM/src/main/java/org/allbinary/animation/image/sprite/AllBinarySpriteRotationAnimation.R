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
# package org.allbinary.animation.image.sprite

AllBinarySpriteRotationAnimation.jclass <- JR.newClass("AllBinarySpriteRotationAnimation", function() HackRotationSpriteIndexedAnimation.jclass, function() list(),
    list(), FALSE)
AllBinarySpriteRotationAnimation.jclinitDone <- FALSE
AllBinarySpriteRotationAnimation.jclinit <- function() {
    if (!AllBinarySpriteRotationAnimation.jclinitDone) {
        AllBinarySpriteRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinarySpriteRotationAnimation.jfields <- function(this) {
    invisible(NULL)
}

AllBinarySpriteRotationAnimation.jinit_3 <- function(this, sprite, image, animationBehavior) {
        HackRotationSpriteIndexedAnimation.jinit_4(this, sprite, image, AngleInfo.jm_getInstance_1(JR.i16((JR.idiv(JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(sprite, "jm_getRawFrameCount_0"))))), animationBehavior)
        AllBinarySpriteRotationAnimation.jfields(this)
        JR.send(this$angleInfo, "jm_adjustAngle_1", JR.send(this$sprite, "jm_getFrame_0"))
    invisible(this)
}
AllBinarySpriteRotationAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(AllBinarySpriteRotationAnimation.jclass); AllBinarySpriteRotationAnimation.jinit_3(this, jp1, jp2, jp3); this }

AllBinarySpriteRotationAnimation.jvm_nextRotation_0 <- function(this) {
        JR.send(this$sprite, "jm_nextFrame_0")
        JR.send(this$angleInfo, "jm_adjustAngle_1", JR.send(this$sprite, "jm_getFrame_0"))
}
JR.defineMethod(AllBinarySpriteRotationAnimation.jclass, "jm_nextRotation_0", AllBinarySpriteRotationAnimation.jvm_nextRotation_0)

AllBinarySpriteRotationAnimation.jvm_previousRotation_0 <- function(this) {
        JR.send(this$sprite, "jm_prevFrame_0")
        JR.send(this$angleInfo, "jm_adjustAngle_1", JR.send(this$sprite, "jm_getFrame_0"))
}
JR.defineMethod(AllBinarySpriteRotationAnimation.jclass, "jm_previousRotation_0", AllBinarySpriteRotationAnimation.jvm_previousRotation_0)

AllBinarySpriteRotationAnimation.jvm_setFrameByDirection_1 <- function(this, direction) {
        angle <- JR.send(this$directionUtil, "jm_getFrameAngle_1", direction)
        JR.send(this, "jm_adjustFrameToAngle_1", angle)
}
JR.defineMethod(AllBinarySpriteRotationAnimation.jclass, "jm_setFrameByDirection_1", AllBinarySpriteRotationAnimation.jvm_setFrameByDirection_1)

AllBinarySpriteRotationAnimation.jvm_setFrameToAngle_1 <- function(this, angle) {
        JR.send(this, "jm_adjustFrameToAngle_1", angle)
}
JR.defineMethod(AllBinarySpriteRotationAnimation.jclass, "jm_setFrameToAngle_1", AllBinarySpriteRotationAnimation.jvm_setFrameToAngle_1)

AllBinarySpriteRotationAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.send(this$sprite, "jm_setFrame_1", index)
        JR.send(this$angleInfo, "jm_adjustAngle_1", JR.send(this, "jm_getFrame_0"))
}
JR.defineMethod(AllBinarySpriteRotationAnimation.jclass, "jm_setFrame_1", AllBinarySpriteRotationAnimation.jvm_setFrame_1)

AllBinarySpriteRotationAnimation.jvm_adjustFrameToAngle_1 <- function(this, angle) {
        JR.send(this, "jm_adjustFrame_1", JR.send(angle, "jm_getValue_0"))
}
JR.defineMethod(AllBinarySpriteRotationAnimation.jclass, "jm_adjustFrameToAngle_1", AllBinarySpriteRotationAnimation.jvm_adjustFrameToAngle_1)

AllBinarySpriteRotationAnimation.jvm_adjustFrame_1 <- function(this, angle) {
        JR.send(this, "jm_setFrame_1", JR.send(this$frameUtil, "jm_getFrameForAngle_2", angle, JR.send(JR.send(this$angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getAngleIncrement_0")))
}
JR.defineMethod(AllBinarySpriteRotationAnimation.jclass, "jm_adjustFrame_1", AllBinarySpriteRotationAnimation.jvm_adjustFrame_1)



