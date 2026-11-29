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
    list(logUtil = NULL, commonStrings = NULL, imageCopyUtil = NULL, gameFeatureFactory = NULL, features = NULL, NO_COPY = NULL), FALSE)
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
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$imageCopyUtil <- ImageCopyUtil.jm_getInstance_0()
    this$gameFeatureFactory <- GameFeatureFactory.jm_getInstance_0()
    this$features <- Features.jm_getInstance_0()
    this$NO_COPY <- "SWT should not copy images after initial loading as the alpha is not honored"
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
        if (!JR.send(this$features, "jm_isFeature_1", JR.get(this$gameFeatureFactory, "POST_IMAGE_LOADING_MODIFICATION"))) {
            JR.send(this$logUtil, "jm_putF_3", this$NO_COPY, this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            return(originalImage)
        }
        width <- JR.send(originalImage, "jm_getWidth_0")
        height <- JR.send(originalImage, "jm_getHeight_0")
        scaleX <- scaleNominatorX / scaleDenominatorX
        scaleY <- scaleNominatorY / scaleDenominatorY
        scaledImage <- JR.send(this$imageCopyUtil, "jm_createImageWH_4", originalImage, JR.d2i((scaleX * width)), JR.d2i((scaleY * height)), mutable)
        return(scaledImage)
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_createImage3_8", ImageScaleUtil.jvm_createImage3_8)

ImageScaleUtil.jvm_scale2_8 <- function(this, originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY) {
        JR.send(this, "jm_scale_9", originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, TRUE)
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_scale2_8", ImageScaleUtil.jvm_scale2_8)

ImageScaleUtil.jvm_scale_9 <- function(this, originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, mutable) {
        width <- JR.send(originalImage, "jm_getWidth_0")
        height <- JR.send(originalImage, "jm_getHeight_0")
        scaledImage <- JR.send(this$imageCopyUtil, "jm_createImageWH_4", originalImage, JR.d2i((scaleX * width)), JR.d2i((scaleY * height)), mutable)
        JR.aset(originalImageArray, 0, scaledImage)
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_scale_9", ImageScaleUtil.jvm_scale_9)



