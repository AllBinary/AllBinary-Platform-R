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

AllBinaryJ2SEImageRotationAnimation.jclass <- JR.newClass("AllBinaryJ2SEImageRotationAnimation", function() ImageBaseRotationAnimation.jclass, function() list(),
    list(imageRotationUtil = NULL, imageModifierUtil = NULL, realOriginalImage = NULL, originalImageArray = NULL, twoImages = NULL, imageToShow = NULL, bufferedImageIndex = 0, lastScaleX = 0, lastScaleY = 0, scaleX = 0, scaleY = 0, maxScaleX = 0, maxScaleY = 0, alphaProcessor = NULL, setColorProcessor = NULL, changeColorProcessor = NULL, scaleProcessor = NULL), FALSE)
AllBinaryJ2SEImageRotationAnimation.jclinitDone <- FALSE
AllBinaryJ2SEImageRotationAnimation.jclinit <- function() {
    if (!AllBinaryJ2SEImageRotationAnimation.jclinitDone) {
        AllBinaryJ2SEImageRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryJ2SEImageRotationAnimation.jfields <- function(this) {
    this$imageRotationUtil <- ImageRotationUtil.jm_getInstance_0()
    this$imageModifierUtil <- ImageModifierUtil.jm_getInstanceOrCreate_0()
    invisible(NULL)
    this$originalImageArray <- JR.newArray(NULL, 1)
    this$twoImages <- JR.newArray(NULL, 2)
    invisible(NULL)
    invisible(NULL)
    this$lastScaleX <- 1.0
    this$lastScaleY <- 1.0
    this$scaleX <- 1.0
    this$scaleY <- 1.0
    invisible(NULL)
    invisible(NULL)
    this$alphaProcessor <- ModifierBaseProcessor.jm_getInstance_0()
    this$setColorProcessor <- ModifierBaseProcessor.jm_getInstance_0()
    this$changeColorProcessor <- ModifierBaseProcessor.jm_getInstance_0()
    this$scaleProcessor <- ScaleProcessor.jm_getInstance_0()
    invisible(NULL)
}

AllBinaryJ2SEImageRotationAnimation.jinit_5 <- function(this, originalImage, image, angleInfo, totalAngle, animationBehavior) {
        ImageBaseRotationAnimation.jinit_4(this, image, angleInfo, totalAngle, animationBehavior)
        AllBinaryJ2SEImageRotationAnimation.jfields(this)
        this$realOriginalImage <- originalImage
        JR.aset(this$originalImageArray, 0, originalImage)
        this$imageToShow <- image
        JR.aset(this$twoImages, 0, image)
        JR.aset(this$twoImages, 1, JR.send(ImageCopyUtil.jm_getInstance_0(), "jm_createImageForRotation_1", image))
    invisible(this)
}
AllBinaryJ2SEImageRotationAnimation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AllBinaryJ2SEImageRotationAnimation.jclass); AllBinaryJ2SEImageRotationAnimation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AllBinaryJ2SEImageRotationAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        changed <- FALSE
        if (is.null(JR.send(this, "jm_getBasicColorP_0")) || JR.send(JR.send(this, "jm_getBasicColorP_0"), "jm_intValue_0") != JR.send(basicColor, "jm_intValue_0")) {
            changed <- TRUE
        }
        JR.sendSuper(AllBinaryJ2SEImageRotationAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
        if (changed) {
            this$setColorProcessor <- SetColorProcessor.jm_getInstance_0()
            JR.send(this, "jm_updateImage_0")
        }
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_setBasicColorP_1", AllBinaryJ2SEImageRotationAnimation.jvm_setBasicColorP_1)

AllBinaryJ2SEImageRotationAnimation.jvm_changeBasicColor_1 <- function(this, basicColor) {
        changed <- FALSE
        if (is.null(JR.send(this, "jm_getChangeBasicColor_0")) || JR.send(JR.send(this, "jm_getChangeBasicColor_0"), "jm_intValue_0") != JR.send(basicColor, "jm_intValue_0")) {
            changed <- TRUE
        }
        JR.sendSuper(AllBinaryJ2SEImageRotationAnimation.jclass, this, "jm_changeBasicColor_1", basicColor)
        if (changed) {
            this$changeColorProcessor <- ChangeColorProcessor.jm_getInstance_0()
            JR.send(this, "jm_updateImage_0")
        }
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_changeBasicColor_1", AllBinaryJ2SEImageRotationAnimation.jvm_changeBasicColor_1)

AllBinaryJ2SEImageRotationAnimation.jvm_setAlpha_1 <- function(this, alpha) {
        changed <- FALSE
        if (!JR.same(this$alphaP, alpha)) {
            changed <- TRUE
        }
        JR.sendSuper(AllBinaryJ2SEImageRotationAnimation.jclass, this, "jm_setAlpha_1", alpha)
        if (changed) {
            this$alphaProcessor <- AlphaProcessor.jm_getInstance_0()
            JR.send(this, "jm_updateImage_0")
        }
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_setAlpha_1", AllBinaryJ2SEImageRotationAnimation.jvm_setAlpha_1)

AllBinaryJ2SEImageRotationAnimation.jvm_setScale_2 <- function(this, scaleX, scaleY) {
        this$scaleX <- scaleX
        this$scaleY <- scaleY
        if (this$scaleX != this$lastScaleX || this$scaleY != this$lastScaleY) {
            JR.send(this$scaleProcessor, "jm_update_8", this$realOriginalImage, this$originalImageArray, this$twoImages, this$bufferedImageIndex, this$scaleX, this$scaleY, this$maxScaleX, this$maxScaleY)
            JR.send(this, "jm_updateImage_0")
        }
        this$lastScaleX <- this$scaleX
        this$lastScaleY <- this$scaleY
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_setScale_2", AllBinaryJ2SEImageRotationAnimation.jvm_setScale_2)

AllBinaryJ2SEImageRotationAnimation.jvm_setMaxScale_2 <- function(this, maxScaleX, maxScaleY) {
        this$maxScaleX <- maxScaleX
        this$maxScaleY <- maxScaleY
        JR.send(this$scaleProcessor, "jm_update_8", this$realOriginalImage, this$originalImageArray, this$twoImages, this$bufferedImageIndex, this$scaleX, this$scaleY, this$maxScaleX, this$maxScaleY)
        JR.send(this, "jm_updateImage_0")
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_setMaxScale_2", AllBinaryJ2SEImageRotationAnimation.jvm_setMaxScale_2)

AllBinaryJ2SEImageRotationAnimation.jvm_nextRotation_0 <- function(this) {
        JR.sendSuper(AllBinaryJ2SEImageRotationAnimation.jclass, this, "jm_nextRotation_0")
        JR.send(this, "jm_updateImage_0")
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_nextRotation_0", AllBinaryJ2SEImageRotationAnimation.jvm_nextRotation_0)

AllBinaryJ2SEImageRotationAnimation.jvm_previousRotation_0 <- function(this) {
        JR.sendSuper(AllBinaryJ2SEImageRotationAnimation.jclass, this, "jm_previousRotation_0")
        JR.send(this, "jm_updateImage_0")
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_previousRotation_0", AllBinaryJ2SEImageRotationAnimation.jvm_previousRotation_0)

AllBinaryJ2SEImageRotationAnimation.jvm_updateImage_0 <- function(this) {
        JR.send(this$imageRotationUtil, "jm_rotateImage_3", JR.aget(this$originalImageArray, 0), JR.aget(this$twoImages, this$bufferedImageIndex), JR.i32(JR.send(this$angleInfo, "jm_getAngle_0") + 90))
        JR.send(this$alphaProcessor, "jm_updateAlpha_5", this$imageModifierUtil, NullImage.jstatic_NULL_IMAGE(), JR.aget(this$twoImages, this$bufferedImageIndex), 0, this$alphaP)
        JR.send(this$setColorProcessor, "jm_updateColor_5", this$imageModifierUtil, NullImage.jstatic_NULL_IMAGE(), JR.aget(this$twoImages, this$bufferedImageIndex), 0, this$basicColor)
        JR.send(this$changeColorProcessor, "jm_updateColor_5", this$imageModifierUtil, NullImage.jstatic_NULL_IMAGE(), JR.aget(this$twoImages, this$bufferedImageIndex), 0, this$changeBasicColorP)
        JR.send(this, "jm_swap_0")
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_updateImage_0", AllBinaryJ2SEImageRotationAnimation.jvm_updateImage_0)

AllBinaryJ2SEImageRotationAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.sendSuper(AllBinaryJ2SEImageRotationAnimation.jclass, this, "jm_setFrame_1", index)
        JR.send(this, "jm_updateImage_0")
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_setFrame_1", AllBinaryJ2SEImageRotationAnimation.jvm_setFrame_1)

AllBinaryJ2SEImageRotationAnimation.jvm_swap_0 <- function(this) {
        this$imageToShow <- JR.aget(this$twoImages, this$bufferedImageIndex)
        if (this$bufferedImageIndex == 0) {
            this$bufferedImageIndex <- 1
        } else {
            this$bufferedImageIndex <- 0
        }
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_swap_0", AllBinaryJ2SEImageRotationAnimation.jvm_swap_0)

AllBinaryJ2SEImageRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(graphics, "jm_drawImage_4", this$imageToShow, x, y, this$anchor)
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_paintXY_3", AllBinaryJ2SEImageRotationAnimation.jvm_paintXY_3)

AllBinaryJ2SEImageRotationAnimation.jvm_close_0 <- function(this) {
        JR.sendSuper(AllBinaryJ2SEImageRotationAnimation.jclass, this, "jm_close_0")
        disposalUtil <- DisposalUtil.jm_getInstance_0()
        size2 <- JR.alength(this$twoImages)
        {
            index <- 0
            while (index < size2) {
            JR.send(disposalUtil, "jm_disposeImage_1", JR.aget(this$twoImages, index))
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
        JR.send(disposalUtil, "jm_disposeImage_1", this$realOriginalImage)
        JR.send(disposalUtil, "jm_disposeImage_1", this$imageToShow)
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_close_0", AllBinaryJ2SEImageRotationAnimation.jvm_close_0)

AllBinaryJ2SEImageRotationAnimation.jvm_finalize_0 <- function(this) {
        JR.sendSuper(AllBinaryJ2SEImageRotationAnimation.jclass, this, "jm_finalize_0")
        disposalUtil <- DisposalUtil.jm_getInstance_0()
        size2 <- JR.alength(this$twoImages)
        {
            index <- 0
            while (index < size2) {
            JR.send(disposalUtil, "jm_disposeImage_1", JR.aget(this$twoImages, index))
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
        JR.send(disposalUtil, "jm_disposeImage_1", this$realOriginalImage)
        JR.send(disposalUtil, "jm_disposeImage_1", this$imageToShow)
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimation.jclass, "jm_finalize_0", AllBinaryJ2SEImageRotationAnimation.jvm_finalize_0)



