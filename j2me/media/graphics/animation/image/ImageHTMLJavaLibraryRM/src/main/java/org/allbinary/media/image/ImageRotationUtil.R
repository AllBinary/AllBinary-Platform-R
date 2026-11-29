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
    list(), FALSE)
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

ImageRotationUtil.jvm_createRotatedImage_2 <- function(this, originalImage, rotationInDegrees) {
        image <- JR.send(ImageCreationUtil.jm_getInstance_0(), "jm_getInstance_2", JR.send(originalImage, "jm_getWidth_0"), JR.send(originalImage, "jm_getHeight_0"))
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
            canvasSurface <- JR.send(htmlImage, "jm_getCanvasSurface_1", canvasImage)
            JR.send(canvasSurface, "jm_translate_2", JR.idiv(JR.send(originalPlayNImage, "jm_width_0"), 2), JR.idiv(JR.send(originalPlayNImage, "jm_height_0"), 2))
            JR.send(canvasSurface, "jm_rotate_1", JR.f32(Math.jm_toRadians_1(rotationInDegrees)))
            JR.send(canvasSurface, "jm_drawImage_3", originalPlayNImage, JR.idiv(JR.i32(-JR.send(originalPlayNImage, "jm_width_0")), 2), JR.idiv(JR.i32(-JR.send(originalPlayNImage, "jm_height_0")), 2))
            return(image)
        } else {
            JR.throw(Exception.jnew_1("Not Mutable"))
        }
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_createRotatedImage_2", ImageRotationUtil.jvm_createRotatedImage_2)



