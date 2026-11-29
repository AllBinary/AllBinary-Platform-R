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
    list(playnUtil = NULL), FALSE)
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
    this$playnUtil <- HTMLPlaynUtil.jm_getInstance_0()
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
            htmlImage <- image
            canvasImage <- JR.send(htmlImage, "jm_getImage_0")
            canvas <- JR.send(this$playnUtil, "jm_getCanvas_1", canvasImage)
            JR.send(canvas, "jm_save_0")
            JR.send(canvas, "jm_clear_0")
            JR.send(canvas, "jm_translate_2", JR.idiv(JR.send(originalImage, "jm_getWidth_0"), 2), JR.idiv(JR.send(originalImage, "jm_getHeight_0"), 2))
            image2 <- JR.send(this, "jm_rotateImageCanvasSurface_4", originalImage, image, canvas, totalAngle)
            JR.send(this, "jm_drawImage_3", originalImage, image, canvas)
            JR.send(canvas, "jm_restore_0")
            return(image2)
        } else {
            return(NULL)
        }
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_rotateImage_3", ImageRotationUtil.jvm_rotateImage_3)

ImageRotationUtil.jvm_rotateImageCanvasSurfaceClear_4 <- function(this, originalImage, image, canvasSurface, totalAngle) {
        if (JR.send(image, "jm_isMutable_0")) {
            JR.send(canvasSurface, "jm_translate_2", JR.idiv(JR.i32(-JR.send(originalImage, "jm_getWidth_0")), 2), JR.idiv(JR.i32(-JR.send(originalImage, "jm_getHeight_0")), 2))
            JR.send(canvasSurface, "jm_clear_0")
            JR.send(canvasSurface, "jm_translate_2", JR.idiv(JR.send(originalImage, "jm_getWidth_0"), 2), JR.idiv(JR.send(originalImage, "jm_getHeight_0"), 2))
            return(JR.send(this, "jm_rotateImageCanvasSurface_4", originalImage, image, canvasSurface, totalAngle))
        } else {
            return(NULL)
        }
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_rotateImageCanvasSurfaceClear_4", ImageRotationUtil.jvm_rotateImageCanvasSurfaceClear_4)

ImageRotationUtil.jvm_rotateImageCanvasSurface_4 <- function(this, originalImage, image, canvasSurface, totalAngle) {
        if (JR.send(image, "jm_isMutable_0")) {
            JR.send(canvasSurface, "jm_rotate_1", JR.f32(Math.jm_toRadians_1(totalAngle)))
            return(image)
        } else {
            return(NULL)
        }
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_rotateImageCanvasSurface_4", ImageRotationUtil.jvm_rotateImageCanvasSurface_4)

ImageRotationUtil.jvm_drawImage_3 <- function(this, originalImage, image, canvasSurface) {
        originalPlayNImage <- NULL
        if (JR.send(originalImage, "jm_isMutable_0")) {
            originalHTMLImage <- originalImage
            originalPlayNImage <- JR.send(originalHTMLImage, "jm_getImage_0")
        } else {
            originalHTMLImage <- originalImage
            originalPlayNImage <- JR.send(originalHTMLImage, "jm_getImage_0")
        }
        JR.send(canvasSurface, "jm_draw_3", originalPlayNImage, JR.idiv(JR.i32(-JR.send(originalImage, "jm_getWidth_0")), 2), JR.idiv(JR.i32(-JR.send(originalImage, "jm_getHeight_0")), 2))
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_drawImage_3", ImageRotationUtil.jvm_drawImage_3)

ImageRotationUtil.jvm_createRotatedImage_2 <- function(this, originalImage, rotationInDegrees) {
        image <- JR.send(ImageCreationUtil.jm_getInstance_0(), "jm_createImageWH_2", JR.send(originalImage, "jm_getWidth_0"), JR.send(originalImage, "jm_getHeight_0"))
        rotatedImage <- JR.send(this, "jm_rotateImage_3", originalImage, image, rotationInDegrees)
        if (is.null(rotatedImage)) {
            JR.throw(Exception.jnew_1("Not Mutable"))
        }
        return(rotatedImage)
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_createRotatedImage_2", ImageRotationUtil.jvm_createRotatedImage_2)



