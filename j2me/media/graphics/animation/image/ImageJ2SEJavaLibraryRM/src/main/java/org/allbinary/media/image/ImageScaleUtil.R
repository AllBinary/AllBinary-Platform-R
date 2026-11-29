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
# package org.allbinary.media.image

ImageScaleUtil.jclass <- JR.newClass("ImageScaleUtil", function() JObject.jclass, function() list(),
    list(imageUtil = NULL, imageJ2SEUtil = NULL, imageCreationUtil = NULL), FALSE)
ImageScaleUtil.jcell_instance <- NULL
ImageScaleUtil.jclinitDone <- FALSE
ImageScaleUtil.jclinit <- function() {
    if (!ImageScaleUtil.jclinitDone) {
        ImageScaleUtil.jclinitDone <<- TRUE
        ImageScaleUtil.jcell_instance <<- ImageScaleUtil.jnew_0()
    }
    invisible(NULL)
}
ImageScaleUtil.jstatic_instance <- function() { ImageScaleUtil.jclinit(); ImageScaleUtil.jcell_instance }
ImageScaleUtil.jsetstatic_instance <- function(jvalue) { ImageScaleUtil.jclinit(); ImageScaleUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageScaleUtil.jfields <- function(this) {
    this$imageUtil <- ImageUtil.jm_getInstance_0()
    this$imageJ2SEUtil <- ImageJ2SEUtil.jm_getInstance_0()
    this$imageCreationUtil <- ImageCreationUtil.jm_getInstance_0()
    invisible(NULL)
}

ImageScaleUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageScaleUtil.jfields(this)
    invisible(this)
}
ImageScaleUtil.jnew_0 <- function() { this <- JR.newObject(ImageScaleUtil.jclass); ImageScaleUtil.jinit_0(this); this }

ImageScaleUtil.jm_getInstance_0 <- function() {
        return(ImageScaleUtil.jstatic_instance())
}

ImageScaleUtil.jvm_createImage2_7 <- function(this, imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached) {
        return(JR.send(this, "jm_createImage3_8", imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, TRUE))
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_createImage2_7", ImageScaleUtil.jvm_createImage2_7)

ImageScaleUtil.jvm_createImage3_8 <- function(this, imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, mutable) {
        width <- JR.send(originalImage, "jm_getWidth_0")
        height <- JR.send(originalImage, "jm_getHeight_0")
        scaleX <- scaleNominatorX / scaleDenominatorX
        scaleY <- scaleNominatorY / scaleDenominatorY
        image <- NULL
        if (cached) {
            image <- JR.send(imageCache, "jm_get_3", JR.className(this), JR.d2i((width * scaleX)), JR.d2i((height * scaleY)))
        } else {
            image <- JR.send(imageCache, "jm_get_3", "createImage", JR.d2i((width * scaleX)), JR.d2i((height * scaleY)))
        }
        JR.send(this, "jm_scale_5", originalImage, image, scaleX, scaleY, TRUE)
        return(image)
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_createImage3_8", ImageScaleUtil.jvm_createImage3_8)

ImageScaleUtil.jvm_scale2_8 <- function(this, originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY) {
        if (maxScaleX * JR.send(originalImage, "jm_getWidth_0") > JR.send(JR.aget(originalImageArray, 0), "jm_getWidth_0") || maxScaleY * JR.send(originalImage, "jm_getHeight_0") > JR.send(JR.aget(originalImageArray, 0), "jm_getHeight_0")) {
            JR.aset(originalImageArray, 0, JR.send(this$imageCreationUtil, "jm_createImage_4", JR.send(originalImage, "jm_getWidth_0"), JR.send(originalImage, "jm_getHeight_0"), maxScaleX, maxScaleY))
        }
        JR.send(this, "jm_scale_5", originalImage, JR.aget(originalImageArray, 0), scaleX, scaleY, FALSE)
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_scale2_8", ImageScaleUtil.jvm_scale2_8)

ImageScaleUtil.jvm_scale_5 <- function(this, originalImage, newMaxSizeImage, scaleX, scaleY, clear) {
        bufferedImage <- JR.send(this$imageUtil, "jm_getBufferedImage_1", originalImage)
        newBufferedImage <- JR.send(this$imageUtil, "jm_getBufferedImage_1", newMaxSizeImage)
        at <- AffineTransform.jm_getScaleInstance_2(scaleX, scaleY)
        g <- JR.send(newBufferedImage, "jm_createGraphics_0")
        if (clear) {
            JR.send(g, "jm_setBackground_1", JR.get(this$imageJ2SEUtil, "TRANSPARENT_COLOR"))
            JR.send(g, "jm_clearRect_4", 0, 0, JR.send(newBufferedImage, "jm_getWidth_0"), JR.send(newBufferedImage, "jm_getHeight_0"))
        }
        JR.send(g, "jm_drawRenderedImage_2", bufferedImage, at)
        JR.send(g, "jm_dispose_0")
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_scale_5", ImageScaleUtil.jvm_scale_5)



