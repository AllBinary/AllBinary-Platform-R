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

HackRotationSpriteIndexedAnimation.jclass <- JR.newClass("HackRotationSpriteIndexedAnimation", function() RotationAnimation.jclass, function() list(),
    list(sprite = NULL, image = NULL), FALSE)
HackRotationSpriteIndexedAnimation.jclinitDone <- FALSE
HackRotationSpriteIndexedAnimation.jclinit <- function() {
    if (!HackRotationSpriteIndexedAnimation.jclinitDone) {
        HackRotationSpriteIndexedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HackRotationSpriteIndexedAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

HackRotationSpriteIndexedAnimation.jinit_4 <- function(this, sprite, image, angleInfo, animationBehavior) {
        RotationAnimation.jinit_3(this, angleInfo, CircularIndexUtil.jm_createInstance_1(JR.idiv(360, JR.send(JR.send(angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getAngleIncrement_0"))), animationBehavior)
        HackRotationSpriteIndexedAnimation.jfields(this)
        this$sprite <- sprite
        this$image <- image
    invisible(this)
}
HackRotationSpriteIndexedAnimation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(HackRotationSpriteIndexedAnimation.jclass); HackRotationSpriteIndexedAnimation.jinit_4(this, jp1, jp2, jp3, jp4); this }

HackRotationSpriteIndexedAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(HackRotationSpriteIndexedAnimation.jclass, "jm_getAnimationSize_0", HackRotationSpriteIndexedAnimation.jvm_getAnimationSize_0)

HackRotationSpriteIndexedAnimation.jvm_paintFrame_4 <- function(this, g, frame, x, y) {
        JR.send(this, "jm_setFrame_1", frame)
        JR.send(this, "jm_paintXY_3", g, x, y)
}
JR.defineMethod(HackRotationSpriteIndexedAnimation.jclass, "jm_paintFrame_4", HackRotationSpriteIndexedAnimation.jvm_paintFrame_4)

HackRotationSpriteIndexedAnimation.jvm_paintXY_3 <- function(this, g, x, y) {
        JR.send(this$sprite, "jm_setPosition_2", x, y)
        JR.send(this, "jm_paint_1", g)
}
JR.defineMethod(HackRotationSpriteIndexedAnimation.jclass, "jm_paintXY_3", HackRotationSpriteIndexedAnimation.jvm_paintXY_3)

HackRotationSpriteIndexedAnimation.jvm_paint_1 <- function(this, g) {
        JR.send(this$sprite, "jm_paint_1", g)
}
JR.defineMethod(HackRotationSpriteIndexedAnimation.jclass, "jm_paint_1", HackRotationSpriteIndexedAnimation.jvm_paint_1)

HackRotationSpriteIndexedAnimation.jvm_nextRotation_0 <- function(this) {
        JR.send(this$sprite, "jm_nextFrame_0")
}
JR.defineMethod(HackRotationSpriteIndexedAnimation.jclass, "jm_nextRotation_0", HackRotationSpriteIndexedAnimation.jvm_nextRotation_0)

HackRotationSpriteIndexedAnimation.jvm_previousRotation_0 <- function(this) {
        JR.send(this$sprite, "jm_prevFrame_0")
}
JR.defineMethod(HackRotationSpriteIndexedAnimation.jclass, "jm_previousRotation_0", HackRotationSpriteIndexedAnimation.jvm_previousRotation_0)

HackRotationSpriteIndexedAnimation.jvm_getSize_0 <- function(this) {
        return(JR.send(this$sprite, "jm_getRawFrameCount_0"))
}
JR.defineMethod(HackRotationSpriteIndexedAnimation.jclass, "jm_getSize_0", HackRotationSpriteIndexedAnimation.jvm_getSize_0)

HackRotationSpriteIndexedAnimation.jvm_setFrame_1 <- function(this, frame) {
        JR.send(this$sprite, "jm_setFrame_1", frame)
}
JR.defineMethod(HackRotationSpriteIndexedAnimation.jclass, "jm_setFrame_1", HackRotationSpriteIndexedAnimation.jvm_setFrame_1)

HackRotationSpriteIndexedAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(this$sprite, "jm_getFrame_0"))
}
JR.defineMethod(HackRotationSpriteIndexedAnimation.jclass, "jm_getFrame_0", HackRotationSpriteIndexedAnimation.jvm_getFrame_0)

HackRotationSpriteIndexedAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(HackRotationSpriteIndexedAnimation.jclass, "jm_setSequence_1", HackRotationSpriteIndexedAnimation.jvm_setSequence_1)

HackRotationSpriteIndexedAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(HackRotationSpriteIndexedAnimation.jclass, "jm_getSequence_0", HackRotationSpriteIndexedAnimation.jvm_getSequence_0)



