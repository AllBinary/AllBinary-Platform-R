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

ImageSwtRotationUtil.jclass <- JR.newClass("ImageSwtRotationUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, imageUtil = NULL, gameFeatureFactory = NULL, features = NULL, NO_COPY = NULL), FALSE)
ImageSwtRotationUtil.jcell_instance <- NULL
ImageSwtRotationUtil.jclinitDone <- FALSE
ImageSwtRotationUtil.jclinit <- function() {
    if (!ImageSwtRotationUtil.jclinitDone) {
        ImageSwtRotationUtil.jclinitDone <<- TRUE
        ImageSwtRotationUtil.jcell_instance <<- ImageSwtRotationUtil.jnew_0()
    }
    invisible(NULL)
}
ImageSwtRotationUtil.jstatic_instance <- function() { ImageSwtRotationUtil.jclinit(); ImageSwtRotationUtil.jcell_instance }
ImageSwtRotationUtil.jsetstatic_instance <- function(jvalue) { ImageSwtRotationUtil.jclinit(); ImageSwtRotationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageSwtRotationUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$imageUtil <- ImageUtil.jm_getInstance_0()
    this$gameFeatureFactory <- GameFeatureFactory.jm_getInstance_0()
    this$features <- Features.jm_getInstance_0()
    this$NO_COPY <- "SWT should not copy images after initial loading as the alpha is not honored"
    invisible(NULL)
}

ImageSwtRotationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageSwtRotationUtil.jfields(this)
    invisible(this)
}
ImageSwtRotationUtil.jnew_0 <- function() { this <- JR.newObject(ImageSwtRotationUtil.jclass); ImageSwtRotationUtil.jinit_0(this); this }

ImageSwtRotationUtil.jm_getInstance_0 <- function() {
        return(ImageSwtRotationUtil.jstatic_instance())
}

ImageSwtRotationUtil.jvm_getRotatedImage_2 <- function(this, bufferedImage, totalAngle) {
        if (!JR.send(this$features, "jm_isFeature_1", JR.get(this$gameFeatureFactory, "POST_IMAGE_LOADING_MODIFICATION"))) {
            JR.send(this$logUtil, "jm_putF_3", this$NO_COPY, this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            return(bufferedImage)
        }
        return(bufferedImage)
}
JR.defineMethod(ImageSwtRotationUtil.jclass, "jm_getRotatedImage_2", ImageSwtRotationUtil.jvm_getRotatedImage_2)

ImageSwtRotationUtil.jvm_getRotatedImage2_4 <- function(this, bufferedImage, newBufferedImage, gc, angle) {
        if (!JR.send(this$features, "jm_isFeature_1", JR.get(this$gameFeatureFactory, "POST_IMAGE_LOADING_MODIFICATION"))) {
            JR.send(this$logUtil, "jm_putF_3", this$NO_COPY, this, JR.get(this$commonStrings, "CONSTRUCTOR"))
            return(bufferedImage)
        }
        return(bufferedImage)
}
JR.defineMethod(ImageSwtRotationUtil.jclass, "jm_getRotatedImage2_4", ImageSwtRotationUtil.jvm_getRotatedImage2_4)

ImageSwtRotationUtil.jvm_rotateImage_4 <- function(this, originalSwtImage, newSwtImage, gc, totalAngle) {
        return(JR.send(this, "jm_getRotatedImage2_4", originalSwtImage, newSwtImage, gc, totalAngle))
}
JR.defineMethod(ImageSwtRotationUtil.jclass, "jm_rotateImage_4", ImageSwtRotationUtil.jvm_rotateImage_4)

ImageSwtRotationUtil.jvm_getRotatedImageSWT_4 <- function(this, bufferedImage, newSwtImage, gc, totalAngle) {
        return(JR.send(this, "jm_getRotatedImage2_4", bufferedImage, newSwtImage, gc, totalAngle))
}
JR.defineMethod(ImageSwtRotationUtil.jclass, "jm_getRotatedImageSWT_4", ImageSwtRotationUtil.jvm_getRotatedImageSWT_4)

ImageSwtRotationUtil.jvm_getRotatedImages_3 <- function(this, bufferedImage, numberOfFrames, totalAngle) {
        bufferedImageArray <- JR.newArray(NULL, numberOfFrames)
        angle <- 0
        size <- JR.alength(bufferedImageArray)
        {
            index <- 0
            while (index < size) {
            angle <- JR.imul((JR.idiv(totalAngle, size)), index)
            JR.aset(bufferedImageArray, index, JR.send(this, "jm_getRotatedImage_2", bufferedImage, angle))
                index <- JR.i32(index + 1)
            }
        }
        return(bufferedImageArray)
}
JR.defineMethod(ImageSwtRotationUtil.jclass, "jm_getRotatedImages_3", ImageSwtRotationUtil.jvm_getRotatedImages_3)

ImageSwtRotationUtil.jvm_createSpriteImage_1 <- function(this, bufferedImageArray) {
        columns <- 9
        rows <- 0
        size <- JR.alength(bufferedImageArray)
        if (size < columns) {
            columns <- size
        }
        rows <- (JR.idiv(size, columns))
        if (JR.irem(size, columns) != 0) {
            rows <- JR.i32(rows + 1)
        }
        firstBufferedImage <- JR.aget(bufferedImageArray, 0)
        imageData <- JR.send(firstBufferedImage, "jm_getImageData_0")
        bufferedImage <- JR.send(this$imageUtil, "jm_create_2", JR.imul(JR.get(imageData, "width"), columns), JR.imul(JR.get(imageData, "height"), rows))
        gc <- GC.jnew_1(bufferedImage)
        JR.send(gc, "jm_setAntialias_1", SWT.jstatic_ON())
        JR.send(gc, "jm_setInterpolation_1", SWT.jstatic_HIGH())
        columnIndex <- 0
        rowIndex <- 0
        nextBufferedImage <- NULL
        {
            index <- 0
            while (index < size) {
            if (JR.idiv(index, 9) != 0 && JR.irem(index, 9) == 0) {
                rowIndex <- JR.i32(rowIndex + 1)
                columnIndex <- 0
            }
            nextBufferedImage <- JR.aget(bufferedImageArray, index)
            imageData <- JR.send(nextBufferedImage, "jm_getImageData_0")
            JR.send(gc, "jm_drawImage_9", bufferedImage, 0, 0, JR.get(JR.send(bufferedImage, "jm_getBounds_0"), "width"), JR.get(JR.send(bufferedImage, "jm_getBounds_0"), "height"), JR.imul(JR.get(imageData, "width"), columnIndex), JR.imul(JR.get(imageData, "height"), rowIndex), JR.get(imageData, "width"), JR.get(imageData, "height"))
            columnIndex <- JR.i32(columnIndex + 1)
                index <- JR.i32(index + 1)
            }
        }
        JR.send(gc, "jm_dispose_0")
        return(bufferedImage)
}
JR.defineMethod(ImageSwtRotationUtil.jclass, "jm_createSpriteImage_1", ImageSwtRotationUtil.jvm_createSpriteImage_1)



