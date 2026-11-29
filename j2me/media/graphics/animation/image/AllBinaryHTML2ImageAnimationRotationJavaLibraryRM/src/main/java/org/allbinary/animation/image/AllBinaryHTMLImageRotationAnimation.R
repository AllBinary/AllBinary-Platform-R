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

AllBinaryHTMLImageRotationAnimation.jclass <- JR.newClass("AllBinaryHTMLImageRotationAnimation", function() ImageBaseRotationAnimation.jclass, function() list(),
    list(imageRotationUtil = NULL, imageModifierUtil = NULL, originalImage = NULL, twoImages = NULL, canvasSurfaceArray = NULL, imageToShow = NULL, bufferedImageIndex = 0, alphaProcessor = NULL), FALSE)
AllBinaryHTMLImageRotationAnimation.jclinitDone <- FALSE
AllBinaryHTMLImageRotationAnimation.jclinit <- function() {
    if (!AllBinaryHTMLImageRotationAnimation.jclinitDone) {
        AllBinaryHTMLImageRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryHTMLImageRotationAnimation.jfields <- function(this) {
    this$imageRotationUtil <- ImageRotationUtil.jm_getInstance_0()
    this$imageModifierUtil <- ImageModifierUtil.jm_getInstanceOrCreate_0()
    invisible(NULL)
    this$twoImages <- JR.newArray(NULL, 2)
    this$canvasSurfaceArray <- JR.newArray(NULL, 2)
    invisible(NULL)
    invisible(NULL)
    this$alphaProcessor <- AlphaBaseProcessor.jm_getInstance_0()
    invisible(NULL)
}

AllBinaryHTMLImageRotationAnimation.jinit_5 <- function(this, originalImage, image, angleInfo, totalAngle, animationBehavior) {
        ImageBaseRotationAnimation.jinit_4(this, image, angleInfo, totalAngle, animationBehavior)
        AllBinaryHTMLImageRotationAnimation.jfields(this)
        this$originalImage <- originalImage
        this$imageToShow <- image
        JR.aset(this$twoImages, 0, image)
        JR.aset(this$twoImages, 1, JR.send(ImageCopyUtil.jm_getInstance_0(), "jm_createImage_1", image))
        JR.aset(this$canvasSurfaceArray, 0, JR.send(this, "jm_getCanvasSurface_1", JR.aget(this$twoImages, 0)))
        JR.aset(this$canvasSurfaceArray, 1, JR.send(this, "jm_getCanvasSurface_1", JR.aget(this$twoImages, 1)))
    invisible(this)
}
AllBinaryHTMLImageRotationAnimation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AllBinaryHTMLImageRotationAnimation.jclass); AllBinaryHTMLImageRotationAnimation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AllBinaryHTMLImageRotationAnimation.jvm_getCanvasSurface_1 <- function(this, image) {
        htmlImage <- image
        canvasImage <- JR.send(htmlImage, "jm_getImage_0")
        playN <- PlayN.jm_getInstance_0()
        htmlGraphics <- JR.send(playN, "jm_graphics_0")
        canvas <- JR.send(htmlGraphics, "jm_get_1", canvasImage)
        JR.send(canvas, "jm_translate_2", JR.idiv(JR.send(this$originalImage, "jm_getWidth_0"), 2), JR.idiv(JR.send(this$originalImage, "jm_getHeight_0"), 2))
        return(canvas)
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimation.jclass, "jm_getCanvasSurface_1", AllBinaryHTMLImageRotationAnimation.jvm_getCanvasSurface_1)

AllBinaryHTMLImageRotationAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        changed <- FALSE
        if (is.null(JR.send(this, "jm_getBasicColorP_0")) || JR.send(JR.send(this, "jm_getBasicColorP_0"), "jm_intValue_0") != JR.send(basicColor, "jm_intValue_0")) {
            changed <- TRUE
        }
        JR.sendSuper(AllBinaryHTMLImageRotationAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
        if (changed) {
            JR.send(this, "jm_updateImage_0")
        }
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimation.jclass, "jm_setBasicColorP_1", AllBinaryHTMLImageRotationAnimation.jvm_setBasicColorP_1)

AllBinaryHTMLImageRotationAnimation.jvm_setAlpha_1 <- function(this, alpha) {
        changed <- FALSE
        if (!JR.same(this$alphaP, alpha)) {
            changed <- TRUE
        }
        JR.sendSuper(AllBinaryHTMLImageRotationAnimation.jclass, this, "jm_setAlpha_1", alpha)
        if (changed) {
            this$alphaProcessor <- AlphaProcessor.jm_getInstance_0()
            JR.send(this, "jm_updateImage_0")
        }
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimation.jclass, "jm_setAlpha_1", AllBinaryHTMLImageRotationAnimation.jvm_setAlpha_1)

AllBinaryHTMLImageRotationAnimation.jvm_nextRotation_0 <- function(this) {
        JR.sendSuper(AllBinaryHTMLImageRotationAnimation.jclass, this, "jm_nextRotation_0")
        JR.send(this, "jm_updateImage_0")
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimation.jclass, "jm_nextRotation_0", AllBinaryHTMLImageRotationAnimation.jvm_nextRotation_0)

AllBinaryHTMLImageRotationAnimation.jvm_previousRotation_0 <- function(this) {
        JR.sendSuper(AllBinaryHTMLImageRotationAnimation.jclass, this, "jm_previousRotation_0")
        JR.send(this, "jm_updateImage_0")
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimation.jclass, "jm_previousRotation_0", AllBinaryHTMLImageRotationAnimation.jvm_previousRotation_0)

AllBinaryHTMLImageRotationAnimation.jvm_updateImage_0 <- function(this) {
        canvasSurface <- JR.aget(this$canvasSurfaceArray, this$bufferedImageIndex)
        JR.send(canvasSurface, "jm_save_0")
        JR.send(this$imageRotationUtil, "jm_rotateImageCanvasSurfaceClear_4", this$originalImage, JR.aget(this$twoImages, this$bufferedImageIndex), canvasSurface, JR.i32(JR.send(this$angleInfo, "jm_getAngle_0") + 90))
        JR.send(this$alphaProcessor, "jm_setAlpha_4", this$imageModifierUtil, this$originalImage, JR.aget(this$twoImages, this$bufferedImageIndex), this$alphaP)
        JR.send(this$imageRotationUtil, "jm_drawImage_3", this$originalImage, this$imageToShow, canvasSurface)
        JR.send(canvasSurface, "jm_restore_0")
        JR.send(this, "jm_swap_0")
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimation.jclass, "jm_updateImage_0", AllBinaryHTMLImageRotationAnimation.jvm_updateImage_0)

AllBinaryHTMLImageRotationAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.sendSuper(AllBinaryHTMLImageRotationAnimation.jclass, this, "jm_setFrame_1", index)
        JR.send(this, "jm_updateImage_0")
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimation.jclass, "jm_setFrame_1", AllBinaryHTMLImageRotationAnimation.jvm_setFrame_1)

AllBinaryHTMLImageRotationAnimation.jvm_swap_0 <- function(this) {
        this$imageToShow <- JR.aget(this$twoImages, this$bufferedImageIndex)
        if (this$bufferedImageIndex == 0) {
            this$bufferedImageIndex <- 1
        } else {
            this$bufferedImageIndex <- 0
        }
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimation.jclass, "jm_swap_0", AllBinaryHTMLImageRotationAnimation.jvm_swap_0)

AllBinaryHTMLImageRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(graphics, "jm_drawImage_4", this$imageToShow, x, y, this$anchor)
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimation.jclass, "jm_paintXY_3", AllBinaryHTMLImageRotationAnimation.jvm_paintXY_3)



