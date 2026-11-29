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
    list(), FALSE)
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
        sourceWidth <- JR.send(image, "jm_getWidth_0")
        sourceHeight <- JR.send(image, "jm_getHeight_0")
        originalData <- JR.newArray(0, JR.imul(JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0")))
        JR.send(image, "jm_getRGB_7", originalData, 0, JR.send(image, "jm_getWidth_0"), 0, 0, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"))
        scaledData <- JR.newArray(0, JR.imul(width, height))
        heightRatioFactor <- JR.idiv((JR.imul(8, sourceHeight)), height)
        widthRatioFactor <- JR.idiv((JR.imul(8, sourceWidth)), width)
        scaledIndex <- JR.i32(JR.alength(scaledData) - 1)
        dx <- 0
        dy <- 0
        {
            index <- height
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            dy <- JR.shr((JR.imul(index, heightRatioFactor)), 3)
            {
                index2 <- width
                while ({ jvalue <- JR.i32(index2 - 1); index2 <- jvalue; jvalue } >= 0) {
                dx <- JR.shr((JR.imul(index2, widthRatioFactor)), 3)
                JR.aset(scaledData, { jvalue <- scaledIndex; scaledIndex <- JR.i32(jvalue - 1); jvalue }, JR.aget(originalData, JR.i32((JR.imul(sourceWidth, dy)) + dx)))
                }
            }
            }
        }
        scaledImage <- Image.jm_createRGBImage_4(scaledData, width, height, TRUE)
        return(scaledImage)
}
JR.defineMethod(ImageJ2MEScaleUtil.jclass, "jm_scale_3", ImageJ2MEScaleUtil.jvm_scale_3)



