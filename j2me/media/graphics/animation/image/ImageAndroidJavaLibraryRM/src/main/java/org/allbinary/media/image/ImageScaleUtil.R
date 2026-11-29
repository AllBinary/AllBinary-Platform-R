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
    list(logUtil = NULL, commonStrings = NULL, anchor = 0, imageBasicArrayList = NULL, scaledImageBasicArrayList = NULL, scaleXBasicArrayList = NULL, scaleYBasicArrayList = NULL), FALSE)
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
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    this$imageBasicArrayList <- BasicArrayListD.jnew_0()
    this$scaledImageBasicArrayList <- BasicArrayListD.jnew_0()
    this$scaleXBasicArrayList <- BasicArrayListD.jnew_0()
    this$scaleYBasicArrayList <- BasicArrayListD.jnew_0()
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
        originalAndroidImage <- originalImage
        originalBitmap <- JR.send(originalAndroidImage, "jm_getBitmap_0")
        width <- JR.d2i((JR.send(originalBitmap, "jm_getWidth_0") * scaleX))
        height <- JR.d2i((JR.send(originalBitmap, "jm_getHeight_0") * scaleY))
        index <- JR.send(this$imageBasicArrayList, "jm_indexOf_1", originalImage)
        alreadyAvailable <- FALSE
        if (index >= 0) {
            scaleX2Float <- JR.send(this$scaleXBasicArrayList, "jm_get_1", index)
            scaleX2 <- JR.send(scaleX2Float, "jm_floatValue_0")
            scaleY2Float <- JR.send(this$scaleYBasicArrayList, "jm_get_1", index)
            scaleY2 <- JR.send(scaleY2Float, "jm_floatValue_0")
            if (scaleX2 == scaleX && scaleY2 == scaleY) {
                alreadyAvailable <- TRUE
            }
        }
        if (alreadyAvailable) {
            return(JR.send(this$scaledImageBasicArrayList, "jm_get_1", index))
        } else {
            scaledImage <- JR.send(this, "jm_getScaledImage_7", imageCache, originalImage, scaleX, scaleY, width, height, cached)
            JR.send(this$imageBasicArrayList, "jm_add_1", originalImage)
            JR.send(this$scaledImageBasicArrayList, "jm_add_1", scaledImage)
            JR.send(this$scaleXBasicArrayList, "jm_add_1", scaleX)
            JR.send(this$scaleYBasicArrayList, "jm_add_1", scaleY)
            return(scaledImage)
        }
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_createImage_5", ImageScaleUtil.jvm_createImage_5)

ImageScaleUtil.jvm_getScaledImage_7 <- function(this, imageCache, originalImage, scaleX, scaleY, width, height, cached) {
        image <- NullImage.jstatic_NULL_IMAGE()
        if (cached) {
            image <- JR.send(imageCache, "jm_get_3", JR.className(this), width, height)
        } else {
            image <- JR.send(imageCache, "jm_get_3", JR.get(this$commonStrings, "CREATE_IMAGE"), width, height)
        }
        if (JR.send(image, "jm_isMutable_0")) {
            matrix <- Matrix.jnew_0()
            JR.send(this, "jm_scale_4", image, matrix, scaleX, scaleY)
            JR.send(JR.send(image, "jm_getGraphics_0"), "jm_drawImage_4", originalImage, 0, 0, this$anchor)
            return(image)
        } else {
            JR.throw(Exception.jnew_1("Not Mutable"))
        }
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_getScaledImage_7", ImageScaleUtil.jvm_getScaledImage_7)

ImageScaleUtil.jvm_scale_4 <- function(this, image, matrix, scaleX, scaleY) {
        JR.send(matrix, "jm_setScale_2", scaleX, scaleY)
        canvas <- JR.send((image), "jm_getCanvas_0")
        JR.send(canvas, "jm_concat_1", matrix)
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_scale_4", ImageScaleUtil.jvm_scale_4)



