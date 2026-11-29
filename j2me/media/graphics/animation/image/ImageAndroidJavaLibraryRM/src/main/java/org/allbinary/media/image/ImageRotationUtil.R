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
    list(matrix = NULL, anchor = 0), FALSE)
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
    this$matrix <- Matrix.jnew_0()
    this$anchor <- Anchor.jstatic_TOP_LEFT()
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
        image <- JR.send(ImageCreationUtil.jm_getInstance_0(), "jm_createImageWH_2", JR.send(originalImage, "jm_getWidth_0"), JR.send(originalImage, "jm_getHeight_0"))
        if (JR.send(image, "jm_isMutable_0")) {
            bitmap <- JR.send((image), "jm_getBitmap_0")
            width <- JR.send(bitmap, "jm_getWidth_0")
            height <- JR.send(bitmap, "jm_getHeight_0")
            JR.send(this$matrix, "jm_setRotate_3", rotationInDegrees, (JR.shr(width, 1)), (JR.shr(height, 1)))
            canvas <- JR.send((image), "jm_getCanvas_0")
            JR.send(canvas, "jm_concat_1", this$matrix)
            JR.send(JR.send(image, "jm_getGraphics_0"), "jm_drawImage_4", originalImage, 0, 0, this$anchor)
            return(image)
        } else {
            JR.throw(Exception.jnew_1("Not Mutable"))
        }
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_createRotatedImage_2", ImageRotationUtil.jvm_createRotatedImage_2)



