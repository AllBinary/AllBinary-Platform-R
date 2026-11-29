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

ImageBaseRotationAnimation.jclass <- JR.newClass("ImageBaseRotationAnimation", function() RotationAnimation.jclass, function() list(),
    list(image = NULL, anchor = 0), FALSE)
ImageBaseRotationAnimation.jclinitDone <- FALSE
ImageBaseRotationAnimation.jclinit <- function() {
    if (!ImageBaseRotationAnimation.jclinitDone) {
        ImageBaseRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageBaseRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

ImageBaseRotationAnimation.jinit_4 <- function(this, image, angleInfo, totalAngle, animationBehavior) {
        RotationAnimation.jinit_3(this, angleInfo, CircularIndexUtil.jm_createInstance_1(JR.idiv(totalAngle, JR.send(JR.send(angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getAngleIncrement_0"))), animationBehavior)
        ImageBaseRotationAnimation.jfields(this)
        this$image <- image
    invisible(this)
}
ImageBaseRotationAnimation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(ImageBaseRotationAnimation.jclass); ImageBaseRotationAnimation.jinit_4(this, jp1, jp2, jp3, jp4); this }

ImageBaseRotationAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(ImageBaseRotationAnimation.jclass, "jm_getAnimationSize_0", ImageBaseRotationAnimation.jvm_getAnimationSize_0)

ImageBaseRotationAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(ImageBaseRotationAnimation.jclass, "jm_setSequence_1", ImageBaseRotationAnimation.jvm_setSequence_1)

ImageBaseRotationAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(ImageBaseRotationAnimation.jclass, "jm_getSequence_0", ImageBaseRotationAnimation.jvm_getSequence_0)

ImageBaseRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(graphics, "jm_drawImage_4", this$image, x, y, this$anchor)
}
JR.defineMethod(ImageBaseRotationAnimation.jclass, "jm_paintXY_3", ImageBaseRotationAnimation.jvm_paintXY_3)

ImageBaseRotationAnimation.jvm_getImage_0 <- function(this) {
        return(this$image)
}
JR.defineMethod(ImageBaseRotationAnimation.jclass, "jm_getImage_0", ImageBaseRotationAnimation.jvm_getImage_0)

ImageBaseRotationAnimation.jvm_getWidth_0 <- function(this) {
        return(JR.send(this$image, "jm_getWidth_0"))
}
JR.defineMethod(ImageBaseRotationAnimation.jclass, "jm_getWidth_0", ImageBaseRotationAnimation.jvm_getWidth_0)

ImageBaseRotationAnimation.jvm_getHeight_0 <- function(this) {
        return(JR.send(this$image, "jm_getHeight_0"))
}
JR.defineMethod(ImageBaseRotationAnimation.jclass, "jm_getHeight_0", ImageBaseRotationAnimation.jvm_getHeight_0)

ImageBaseRotationAnimation.jvm_close_0 <- function(this) {
        JR.send(DisposalUtil.jm_getInstance_0(), "jm_disposeImage_1", this$image)
}
JR.defineMethod(ImageBaseRotationAnimation.jclass, "jm_close_0", ImageBaseRotationAnimation.jvm_close_0)

ImageBaseRotationAnimation.jvm_finalize_0 <- function(this) {
        JR.send(DisposalUtil.jm_getInstance_0(), "jm_disposeImage_1", this$image)
}
JR.defineMethod(ImageBaseRotationAnimation.jclass, "jm_finalize_0", ImageBaseRotationAnimation.jvm_finalize_0)



