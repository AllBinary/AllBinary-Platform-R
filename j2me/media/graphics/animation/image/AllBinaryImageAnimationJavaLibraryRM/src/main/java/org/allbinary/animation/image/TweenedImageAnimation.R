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

TweenedImageAnimation.jclass <- JR.newClass("TweenedImageAnimation", function() IndexedAnimation.jclass, function() list(),
    list(image = NULL, dx = 0, dy = 0, totalFrames = 0, circularIndexUtil = NULL, anchor = 0), FALSE)
TweenedImageAnimation.jclinitDone <- FALSE
TweenedImageAnimation.jclinit <- function() {
    if (!TweenedImageAnimation.jclinitDone) {
        TweenedImageAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TweenedImageAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

TweenedImageAnimation.jinit_5 <- function(this, image, dx, dy, totalFrames, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        TweenedImageAnimation.jfields(this)
        this$image <- image
        this$dx <- dx
        this$dy <- dy
        this$totalFrames <- totalFrames
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(this$totalFrames)
    invisible(this)
}
TweenedImageAnimation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(TweenedImageAnimation.jclass); TweenedImageAnimation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

TweenedImageAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(TweenedImageAnimation.jclass, "jm_getAnimationSize_0", TweenedImageAnimation.jvm_getAnimationSize_0)

TweenedImageAnimation.jvm_nextFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_next_0")
}
JR.defineMethod(TweenedImageAnimation.jclass, "jm_nextFrame_0", TweenedImageAnimation.jvm_nextFrame_0)

TweenedImageAnimation.jvm_previousFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_previous_0")
}
JR.defineMethod(TweenedImageAnimation.jclass, "jm_previousFrame_0", TweenedImageAnimation.jvm_previousFrame_0)

TweenedImageAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.send(this$circularIndexUtil, "jm_setIndex_1", index)
}
JR.defineMethod(TweenedImageAnimation.jclass, "jm_setFrame_1", TweenedImageAnimation.jvm_setFrame_1)

TweenedImageAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(this$circularIndexUtil, "jm_getIndex_0"))
}
JR.defineMethod(TweenedImageAnimation.jclass, "jm_getFrame_0", TweenedImageAnimation.jvm_getFrame_0)

TweenedImageAnimation.jvm_getSize_0 <- function(this) {
        return(this$totalFrames)
}
JR.defineMethod(TweenedImageAnimation.jclass, "jm_getSize_0", TweenedImageAnimation.jvm_getSize_0)

TweenedImageAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(TweenedImageAnimation.jclass, "jm_setSequence_1", TweenedImageAnimation.jvm_setSequence_1)

TweenedImageAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(TweenedImageAnimation.jclass, "jm_getSequence_0", TweenedImageAnimation.jvm_getSequence_0)

TweenedImageAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        frame <- JR.send(this, "jm_getFrame_0")
        currentX <- JR.imul(this$dx, frame)
        currentY <- JR.imul(this$dy, frame)
        JR.send(graphics, "jm_drawImage_4", this$image, JR.i32(x + currentX), JR.i32(y + currentY), this$anchor)
}
JR.defineMethod(TweenedImageAnimation.jclass, "jm_paintXY_3", TweenedImageAnimation.jvm_paintXY_3)

TweenedImageAnimation.jvm_close_0 <- function(this) {
        JR.send(DisposalUtil.jm_getInstance_0(), "jm_disposeImage_1", this$image)
}
JR.defineMethod(TweenedImageAnimation.jclass, "jm_close_0", TweenedImageAnimation.jvm_close_0)

TweenedImageAnimation.jvm_finalize_0 <- function(this) {
        JR.send(DisposalUtil.jm_getInstance_0(), "jm_disposeImage_1", this$image)
}
JR.defineMethod(TweenedImageAnimation.jclass, "jm_finalize_0", TweenedImageAnimation.jvm_finalize_0)



