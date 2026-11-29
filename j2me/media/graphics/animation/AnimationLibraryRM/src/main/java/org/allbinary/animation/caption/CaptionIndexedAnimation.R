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
# package org.allbinary.animation.caption

CaptionIndexedAnimation.jclass <- JR.newClass("CaptionIndexedAnimation", function() IndexedAnimation.jclass, function() list(),
    list(animationInterface = NULL, movieIndexedAnimationInterface = NULL, captionDx = 0, captionDy = 0, dx = 0, dy = 0, time = 0, END_EVENT = NULL, timeDelayHelper = NULL, player = NULL), FALSE)
CaptionIndexedAnimation.jclinitDone <- FALSE
CaptionIndexedAnimation.jclinit <- function() {
    if (!CaptionIndexedAnimation.jclinitDone) {
        CaptionIndexedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CaptionIndexedAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CaptionIndexedAnimation.jinit_9 <- function(this, animationInterface, movieIndexedAnimationInterface, player, captionDx, captionDy, dx, dy, time, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        CaptionIndexedAnimation.jfields(this)
        this$animationInterface <- animationInterface
        this$movieIndexedAnimationInterface <- movieIndexedAnimationInterface
        this$captionDx <- captionDx
        this$captionDy <- captionDy
        this$dx <- dx
        this$dy <- dy
        this$time <- time
        this$END_EVENT <- AllBinaryEventObject.jnew_1(this)
        timePerFrame <- JR.idiv(this$time, JR.send(this, "jm_getSize_0"))
        this$timeDelayHelper <- TimeDelayHelper.jnew_1(timePerFrame)
        this$player <- player
        JR.send(this$player, "jm_start_0")
    invisible(this)
}
CaptionIndexedAnimation.jnew_9 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9) { this <- JR.newObject(CaptionIndexedAnimation.jclass); CaptionIndexedAnimation.jinit_9(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9); this }

CaptionIndexedAnimation.jvm_nextFrame_0 <- function(this) {
        if (JR.send(this$timeDelayHelper, "jm_isTime_1", JR.get(GameTickTimeDelayHelperFactory.jm_getInstance_0(), "startTime"))) {
            JR.send(this$movieIndexedAnimationInterface, "jm_nextFrame_0")
        }
        if (JR.send(this, "jm_isLastFrame_0")) {
            JR.send(AnimationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$END_EVENT)
        }
}
JR.defineMethod(CaptionIndexedAnimation.jclass, "jm_nextFrame_0", CaptionIndexedAnimation.jvm_nextFrame_0)

CaptionIndexedAnimation.jvm_isLastFrame_0 <- function(this) {
        if (JR.same(JR.send(this$movieIndexedAnimationInterface, "jm_getFrame_0"), JR.i32(JR.send(this, "jm_getSize_0") - 1))) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(CaptionIndexedAnimation.jclass, "jm_isLastFrame_0", CaptionIndexedAnimation.jvm_isLastFrame_0)

CaptionIndexedAnimation.jvm_previousFrame_0 <- function(this) {
        JR.send(this$movieIndexedAnimationInterface, "jm_previousFrame_0")
}
JR.defineMethod(CaptionIndexedAnimation.jclass, "jm_previousFrame_0", CaptionIndexedAnimation.jvm_previousFrame_0)

CaptionIndexedAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.send(this$movieIndexedAnimationInterface, "jm_setFrame_1", index)
}
JR.defineMethod(CaptionIndexedAnimation.jclass, "jm_setFrame_1", CaptionIndexedAnimation.jvm_setFrame_1)

CaptionIndexedAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(this$movieIndexedAnimationInterface, "jm_getFrame_0"))
}
JR.defineMethod(CaptionIndexedAnimation.jclass, "jm_getFrame_0", CaptionIndexedAnimation.jvm_getFrame_0)

CaptionIndexedAnimation.jvm_getSize_0 <- function(this) {
        return(JR.send(this$movieIndexedAnimationInterface, "jm_getSize_0"))
}
JR.defineMethod(CaptionIndexedAnimation.jclass, "jm_getSize_0", CaptionIndexedAnimation.jvm_getSize_0)

CaptionIndexedAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(CaptionIndexedAnimation.jclass, "jm_setSequence_1", CaptionIndexedAnimation.jvm_setSequence_1)

CaptionIndexedAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(CaptionIndexedAnimation.jclass, "jm_getSequence_0", CaptionIndexedAnimation.jvm_getSequence_0)

CaptionIndexedAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, JR.i32(x + this$captionDx), JR.i32(y + this$captionDy))
        JR.send(this$movieIndexedAnimationInterface, "jm_paintXY_3", graphics, JR.i32(JR.i32(x + this$captionDx) + this$dx), JR.i32(JR.i32(y + this$captionDy) + this$dy))
}
JR.defineMethod(CaptionIndexedAnimation.jclass, "jm_paintXY_3", CaptionIndexedAnimation.jvm_paintXY_3)

CaptionIndexedAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
        JR.send(this$animationInterface, "jm_paintThreedXYZ_4", graphics, JR.i32(x + this$captionDx), JR.i32(y + this$captionDy), z)
        JR.send(this$movieIndexedAnimationInterface, "jm_paintThreedXYZ_4", graphics, JR.i32(JR.i32(x + this$captionDx) + this$dx), JR.i32(JR.i32(y + this$captionDy) + this$dy), z)
}
JR.defineMethod(CaptionIndexedAnimation.jclass, "jm_paintThreedXYZ_4", CaptionIndexedAnimation.jvm_paintThreedXYZ_4)



