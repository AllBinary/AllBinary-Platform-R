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
# package org.allbinary.animation.image

ImageArraySpecialAnimation.jclass <- JR.newClass("ImageArraySpecialAnimation", function() ImageArrayAnimation.jclass, function() list(SpecialAnimationInterface.jclass),
    list(timeDelayHelper = NULL, loopCount = 0, loopCountTotal = 0), FALSE)
ImageArraySpecialAnimation.jclinitDone <- FALSE
ImageArraySpecialAnimation.jclinit <- function() {
    if (!ImageArraySpecialAnimation.jclinitDone) {
        ImageArraySpecialAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageArraySpecialAnimation.jfields <- function(this) {
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(270)
    this$loopCount <- 0
    this$loopCountTotal <- 1
    invisible(NULL)
}

ImageArraySpecialAnimation.jinit_2 <- function(this, imageArray, animationBehavior) {
        ImageArrayAnimation.jinit_2(this, imageArray, animationBehavior)
        ImageArraySpecialAnimation.jfields(this)
        JR.send(this, "jm_reset_0")
    invisible(this)
}
ImageArraySpecialAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageArraySpecialAnimation.jclass); ImageArraySpecialAnimation.jinit_2(this, jp1, jp2); this }

ImageArraySpecialAnimation.jvm_getLoopCount_0 <- function(this) {
        return(this$loopCount)
}
JR.defineMethod(ImageArraySpecialAnimation.jclass, "jm_getLoopCount_0", ImageArraySpecialAnimation.jvm_getLoopCount_0)

ImageArraySpecialAnimation.jvm_setLastFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_setIndex_1", JR.i32(JR.send(this$circularIndexUtil, "jm_getSize_0") - 1))
}
JR.defineMethod(ImageArraySpecialAnimation.jclass, "jm_setLastFrame_0", ImageArraySpecialAnimation.jvm_setLastFrame_0)

ImageArraySpecialAnimation.jvm_reset_0 <- function(this) {
        JR.send(this, "jm_setFrame_1", JR.i32(JR.send(this, "jm_getSize_0") - 1))
        this$loopCount <- 0
}
JR.defineMethod(ImageArraySpecialAnimation.jclass, "jm_reset_0", ImageArraySpecialAnimation.jvm_reset_0)

ImageArraySpecialAnimation.jvm_nextFrame_0 <- function(this) {
        if (JR.send(this, "jm_getFrame_0") > 0) {
            if (JR.send(this$timeDelayHelper, "jm_isTime_1", JR.get(GameTickTimeDelayHelperFactory.jm_getInstance_0(), "startTime"))) {
                JR.send(this, "jm_previousFrame_0")
                if (JR.send(this, "jm_getFrame_0") == 0) {
                    this$loopCount <- JR.i32(this$loopCount + 1)
                }
            }
        }
}
JR.defineMethod(ImageArraySpecialAnimation.jclass, "jm_nextFrame_0", ImageArraySpecialAnimation.jvm_nextFrame_0)

ImageArraySpecialAnimation.jvm_isComplete_0 <- function(this) {
        if (this$loopCount < this$loopCountTotal || JR.send(this, "jm_getFrame_0") != 0) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(ImageArraySpecialAnimation.jclass, "jm_isComplete_0", ImageArraySpecialAnimation.jvm_isComplete_0)

ImageArraySpecialAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        x <- JR.i32(JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_getLastHalfWidth_0") - (JR.shr(JR.send(JR.send(this, "jm_getImage_1", JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_getWidth_0"), 1)))
        y <- 5
        JR.sendSuper(ImageArraySpecialAnimation.jclass, this, "jm_paintXY_3", graphics, x, y)
}
JR.defineMethod(ImageArraySpecialAnimation.jclass, "jm_paintXY_3", ImageArraySpecialAnimation.jvm_paintXY_3)



