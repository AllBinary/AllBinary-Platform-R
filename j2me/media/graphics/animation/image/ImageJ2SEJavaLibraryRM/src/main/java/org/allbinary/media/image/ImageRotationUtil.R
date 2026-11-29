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

ImageRotationUtil.jclass <- JR.newClass("ImageRotationUtil", function() JObject.jclass, function() list(),
    list(imageJ2SERotationUtil = NULL), FALSE)
ImageRotationUtil.jcell_instance <- NULL
ImageRotationUtil.jclinitDone <- FALSE
ImageRotationUtil.jclinit <- function() {
    if (!ImageRotationUtil.jclinitDone) {
        ImageRotationUtil.jclinitDone <<- TRUE
        ImageRotationUtil.jcell_instance <<- ImageRotationUtil.jnew_0()
    }
    invisible(NULL)
}
ImageRotationUtil.jstatic_instance <- function() { ImageRotationUtil.jclinit(); ImageRotationUtil.jcell_instance }
ImageRotationUtil.jsetstatic_instance <- function(jvalue) { ImageRotationUtil.jclinit(); ImageRotationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageRotationUtil.jfields <- function(this) {
    this$imageJ2SERotationUtil <- ImageJ2SERotationUtil.jm_getInstance_0()
    invisible(NULL)
}

ImageRotationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageRotationUtil.jfields(this)
    invisible(this)
}
ImageRotationUtil.jnew_0 <- function() { this <- JR.newObject(ImageRotationUtil.jclass); ImageRotationUtil.jinit_0(this); this }

ImageRotationUtil.jm_getInstance_0 <- function() {
        return(ImageRotationUtil.jstatic_instance())
}

ImageRotationUtil.jvm_rotateImage_3 <- function(this, originalImage, image, totalAngle) {
        if (JR.send(image, "jm_isMutable_0")) {
            j2seImage <- image
            newBufferedImage <- JR.send(j2seImage, "jm_getImage_0")
            originalAwtImage <- NULL
            if (JR.send(originalImage, "jm_isMutable_0")) {
                originalJ2SEImage <- originalImage
                originalAwtImage <- JR.send(originalJ2SEImage, "jm_getImage_0")
            } else {
                originalJ2SEImage <- originalImage
                originalAwtImage <- JR.send(originalJ2SEImage, "jm_getImage_0")
            }
            JR.send(this$imageJ2SERotationUtil, "jm_rotateImage_3", originalAwtImage, newBufferedImage, totalAngle)
        } else {
            PreLogUtil.jm_putOE_4("Not Mutable", this, "getRotatedImage", Exception.jnew_0())
        }
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_rotateImage_3", ImageRotationUtil.jvm_rotateImage_3)

ImageRotationUtil.jvm_createRotatedImage_2 <- function(this, originalImage, rotationInDegrees) {
        image <- JR.send(ImageCreationUtil.jm_getInstance_0(), "jm_createImageWH_2", JR.send(originalImage, "jm_getWidth_0"), JR.send(originalImage, "jm_getHeight_0"))
        if (JR.send(image, "jm_isMutable_0")) {
            originalAwtImage <- NULL
            if (JR.send(originalImage, "jm_isMutable_0")) {
                originalJ2SEImage <- originalImage
                originalAwtImage <- JR.send(originalJ2SEImage, "jm_getImage_0")
            } else {
                originalJ2SEImage <- originalImage
                originalAwtImage <- JR.send(originalJ2SEImage, "jm_getImage_0")
            }
            j2seImage <- image
            newBufferedImage <- JR.send(j2seImage, "jm_getImage_0")
            bufferedImage <- JR.send(this$imageJ2SERotationUtil, "jm_createRotatedImage_3", originalAwtImage, newBufferedImage, rotationInDegrees)
            return(image)
        } else {
            JR.throw(Exception.jnew_1("Not Mutable"))
        }
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_createRotatedImage_2", ImageRotationUtil.jvm_createRotatedImage_2)



