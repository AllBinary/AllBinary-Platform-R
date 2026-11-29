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
    list(playnUtil = NULL), FALSE)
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
    this$playnUtil <- HTMLPlaynUtil.jm_getInstance_0()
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
        scaleX <- scaleNominatorX / scaleDenominatorX
        scaleY <- scaleNominatorY / scaleDenominatorY
        return(JR.send(this, "jm_createImage_5", imageCache, originalImage, scaleX, scaleY, cached))
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_createImage3_8", ImageScaleUtil.jvm_createImage3_8)

ImageScaleUtil.jvm_createImage_5 <- function(this, imageCache, originalImage, scaleX, scaleY, cached) {
        return(JR.send(this, "jm_createImageInternal_3", originalImage, scaleX, scaleY))
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_createImage_5", ImageScaleUtil.jvm_createImage_5)

ImageScaleUtil.jvm_createImageInternal_3 <- function(this, originalImage, scaleX, scaleY) {
        image <- JR.send(ImageCreationUtil.jm_getInstance_0(), "jm_createImageWH_2", JR.d2i((JR.send(originalImage, "jm_getWidth_0") * scaleX)), JR.d2i((JR.send(originalImage, "jm_getHeight_0") * scaleY)))
        if (JR.send(image, "jm_isMutable_0")) {
            originalPlayNImage <- NULL
            if (JR.send(originalImage, "jm_isMutable_0")) {
                originalHTMLImage <- originalImage
                originalPlayNImage <- JR.send(originalHTMLImage, "jm_getImage_0")
            } else {
                originalHTMLImage <- originalImage
                originalPlayNImage <- JR.send(originalHTMLImage, "jm_getImage_0")
            }
            htmlImage <- image
            canvasImage <- JR.send(htmlImage, "jm_getImage_0")
            canvas <- JR.send(this$playnUtil, "jm_getCanvas_1", canvasImage)
            JR.send(canvas, "jm_drawScale_9", originalPlayNImage, 0, 0, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), 0, 0, JR.send(originalImage, "jm_getWidth_0"), JR.send(originalImage, "jm_getHeight_0"))
            return(image)
        } else {
            JR.throw(Exception.jnew_1("Not Mutable"))
        }
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_createImageInternal_3", ImageScaleUtil.jvm_createImageInternal_3)



