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

ImageArrayBaseRotationAnimation.jclass <- JR.newClass("ImageArrayBaseRotationAnimation", function() RotationAnimation.jclass, function() list(),
    list(imageModifierUtil = NULL, originalImageArray = NULL, imageArray = NULL, currentImage = NULL, totalFrames = 0, anchor = 0), FALSE)
ImageArrayBaseRotationAnimation.jclinitDone <- FALSE
ImageArrayBaseRotationAnimation.jclinit <- function() {
    if (!ImageArrayBaseRotationAnimation.jclinitDone) {
        ImageArrayBaseRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageArrayBaseRotationAnimation.jfields <- function(this) {
    this$imageModifierUtil <- ImageModifierUtil.jm_getInstanceOrCreate_0()
    invisible(NULL)
    this$imageArray <- NullImage.jstatic_NULL_IMAGE_ARRAY()
    invisible(NULL)
    invisible(NULL)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

ImageArrayBaseRotationAnimation.jinit_3 <- function(this, originalImageArray, angleInfo, animationBehavior) {
        RotationAnimation.jinit_3(this, angleInfo, CircularIndexUtil.jm_createInstance_1(JR.idiv(360, JR.send(JR.send(angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getAngleIncrement_0"))), animationBehavior)
        ImageArrayBaseRotationAnimation.jfields(this)
        this$originalImageArray <- originalImageArray
        JR.send(this, "jm_setImageArray_1", JR.send(this$imageModifierUtil, "jm_getImageArray_1", originalImageArray))
        this$currentImage <- JR.aget(this$imageArray, JR.send(this$circularIndexUtil, "jm_getIndex_0"))
    invisible(this)
}
ImageArrayBaseRotationAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ImageArrayBaseRotationAnimation.jclass); ImageArrayBaseRotationAnimation.jinit_3(this, jp1, jp2, jp3); this }

ImageArrayBaseRotationAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(ImageArrayBaseRotationAnimation.jclass, "jm_getAnimationSize_0", ImageArrayBaseRotationAnimation.jvm_getAnimationSize_0)

ImageArrayBaseRotationAnimation.jvm_setAlpha_1 <- function(this, alpha) {
        if (!JR.same(this$alphaP, alpha)) {
            JR.sendSuper(ImageArrayBaseRotationAnimation.jclass, this, "jm_setAlpha_1", alpha)
            JR.send(this$imageModifierUtil, "jm_reset_0")
            index <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
            JR.send(this$imageModifierUtil, "jm_setAlpha_4", JR.aget(this$originalImageArray, index), JR.aget(this$imageArray, index), index, this$alphaP)
        }
}
JR.defineMethod(ImageArrayBaseRotationAnimation.jclass, "jm_setAlpha_1", ImageArrayBaseRotationAnimation.jvm_setAlpha_1)

ImageArrayBaseRotationAnimation.jvm_nextRotation_0 <- function(this) {
        JR.sendSuper(ImageArrayBaseRotationAnimation.jclass, this, "jm_nextRotation_0")
        index <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        JR.send(this$imageModifierUtil, "jm_setAlpha_4", JR.aget(this$originalImageArray, index), JR.aget(this$imageArray, index), index, this$alphaP)
        this$currentImage <- JR.aget(this$imageArray, index)
}
JR.defineMethod(ImageArrayBaseRotationAnimation.jclass, "jm_nextRotation_0", ImageArrayBaseRotationAnimation.jvm_nextRotation_0)

ImageArrayBaseRotationAnimation.jvm_previousRotation_0 <- function(this) {
        JR.sendSuper(ImageArrayBaseRotationAnimation.jclass, this, "jm_previousRotation_0")
        index <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        JR.send(this$imageModifierUtil, "jm_setAlpha_4", JR.aget(this$originalImageArray, index), JR.aget(this$imageArray, index), index, this$alphaP)
        this$currentImage <- JR.aget(this$imageArray, index)
}
JR.defineMethod(ImageArrayBaseRotationAnimation.jclass, "jm_previousRotation_0", ImageArrayBaseRotationAnimation.jvm_previousRotation_0)

ImageArrayBaseRotationAnimation.jvm_setFrame_1 <- function(this, index2) {
        JR.sendSuper(ImageArrayBaseRotationAnimation.jclass, this, "jm_setFrame_1", index2)
        index <- JR.send(this$circularIndexUtil, "jm_getIndex_0")
        JR.send(this$imageModifierUtil, "jm_setAlpha_4", JR.aget(this$originalImageArray, index), JR.aget(this$imageArray, index), index, this$alphaP)
        this$currentImage <- JR.aget(this$imageArray, index)
}
JR.defineMethod(ImageArrayBaseRotationAnimation.jclass, "jm_setFrame_1", ImageArrayBaseRotationAnimation.jvm_setFrame_1)

ImageArrayBaseRotationAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(ImageArrayBaseRotationAnimation.jclass, "jm_setSequence_1", ImageArrayBaseRotationAnimation.jvm_setSequence_1)

ImageArrayBaseRotationAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(ImageArrayBaseRotationAnimation.jclass, "jm_getSequence_0", ImageArrayBaseRotationAnimation.jvm_getSequence_0)

ImageArrayBaseRotationAnimation.jvm_setImageArray_1 <- function(this, imageArray) {
        this$imageArray <- imageArray
        this$totalFrames <- JR.alength(imageArray)
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(this$totalFrames)
}
JR.defineMethod(ImageArrayBaseRotationAnimation.jclass, "jm_setImageArray_1", ImageArrayBaseRotationAnimation.jvm_setImageArray_1)

ImageArrayBaseRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(graphics, "jm_drawImage_4", this$currentImage, x, y, this$anchor)
}
JR.defineMethod(ImageArrayBaseRotationAnimation.jclass, "jm_paintXY_3", ImageArrayBaseRotationAnimation.jvm_paintXY_3)

ImageArrayBaseRotationAnimation.jvm_close_0 <- function(this) {
        disposalUtil <- DisposalUtil.jm_getInstance_0()
        size2 <- JR.alength(this$imageArray)
        {
            index <- 0
            while (index < size2) {
            JR.send(disposalUtil, "jm_disposeImage_1", JR.aget(this$imageArray, index))
                index <- JR.i32(index + 1)
            }
        }
        size <- JR.alength(this$originalImageArray)
        {
            index <- 0
            while (index < size) {
            JR.send(disposalUtil, "jm_disposeImage_1", JR.aget(this$originalImageArray, index))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(disposalUtil, "jm_disposeImage_1", this$currentImage)
}
JR.defineMethod(ImageArrayBaseRotationAnimation.jclass, "jm_close_0", ImageArrayBaseRotationAnimation.jvm_close_0)

ImageArrayBaseRotationAnimation.jvm_finalize_0 <- function(this) {
        disposalUtil <- DisposalUtil.jm_getInstance_0()
        size2 <- JR.alength(this$imageArray)
        {
            index <- 0
            while (index < size2) {
            JR.send(disposalUtil, "jm_disposeImage_1", JR.aget(this$imageArray, index))
                index <- JR.i32(index + 1)
            }
        }
        size <- JR.alength(this$originalImageArray)
        {
            index <- 0
            while (index < size) {
            JR.send(disposalUtil, "jm_disposeImage_1", JR.aget(this$originalImageArray, index))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(disposalUtil, "jm_disposeImage_1", this$currentImage)
}
JR.defineMethod(ImageArrayBaseRotationAnimation.jclass, "jm_finalize_0", ImageArrayBaseRotationAnimation.jvm_finalize_0)



