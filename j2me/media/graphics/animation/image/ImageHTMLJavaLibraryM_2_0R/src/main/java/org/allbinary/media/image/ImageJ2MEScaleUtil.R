#
# AllBinary Open License Version 1
# Copyright (c) 2023 AllBinary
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

ImageJ2MEScaleUtil.jclass <- JR.newClass("ImageJ2MEScaleUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ImageJ2MEScaleUtil.jcell_instance <- NULL
ImageJ2MEScaleUtil.jclinitDone <- FALSE
ImageJ2MEScaleUtil.jclinit <- function() {
    if (!ImageJ2MEScaleUtil.jclinitDone) {
        ImageJ2MEScaleUtil.jclinitDone <<- TRUE
        ImageJ2MEScaleUtil.jcell_instance <<- ImageJ2MEScaleUtil.jnew_0()
    }
    invisible(NULL)
}
ImageJ2MEScaleUtil.jstatic_instance <- function() { ImageJ2MEScaleUtil.jclinit(); ImageJ2MEScaleUtil.jcell_instance }
ImageJ2MEScaleUtil.jsetstatic_instance <- function(jvalue) { ImageJ2MEScaleUtil.jclinit(); ImageJ2MEScaleUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageJ2MEScaleUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ImageJ2MEScaleUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageJ2MEScaleUtil.jfields(this)
    invisible(this)
}
ImageJ2MEScaleUtil.jnew_0 <- function() { this <- JR.newObject(ImageJ2MEScaleUtil.jclass); ImageJ2MEScaleUtil.jinit_0(this); this }

ImageJ2MEScaleUtil.jm_getInstance_0 <- function() {
        return(ImageJ2MEScaleUtil.jstatic_instance())
}

ImageJ2MEScaleUtil.jvm_scaleArray_3 <- function(this, images, width, height) {
        scaledImages <- JR.newArray(NULL, JR.alength(images))
        {
            index <- JR.alength(images)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.aset(scaledImages, index, JR.send(this, "jm_scale_3", JR.aget(images, index), width, height))
            }
        }
        return(scaledImages)
}
JR.defineMethod(ImageJ2MEScaleUtil.jclass, "jm_scaleArray_3", ImageJ2MEScaleUtil.jvm_scaleArray_3)

ImageJ2MEScaleUtil.jvm_scale_3 <- function(this, image, width, height) {
        originalPlayNImage <- NULL
        if (JR.send(image, "jm_isMutable_0")) {
            originalHTMLImage <- image
            originalPlayNImage <- JR.send(originalHTMLImage, "jm_getImage_0")
        } else {
            originalHTMLImage <- image
            originalPlayNImage <- JR.send(originalHTMLImage, "jm_getImage_0")
        }
        scaledImage <- Image.jm_createImageWH_2(width, height)
        htmlImage <- scaledImage
        scaledPlayNImage <- JR.send(htmlImage, "jm_getImage_0")
        canvas <- JR.send((JR.send(PlayN.jm_getInstance_0(), "jm_graphics_0")), "jm_get_1", scaledPlayNImage)
        JR.send(canvas, "jm_drawScale_9", originalPlayNImage, 0, 0, JR.send(scaledImage, "jm_getWidth_0"), JR.send(scaledImage, "jm_getHeight_0"), 0, 0, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"))
        return(scaledImage)
}
JR.defineMethod(ImageJ2MEScaleUtil.jclass, "jm_scale_3", ImageJ2MEScaleUtil.jvm_scale_3)



