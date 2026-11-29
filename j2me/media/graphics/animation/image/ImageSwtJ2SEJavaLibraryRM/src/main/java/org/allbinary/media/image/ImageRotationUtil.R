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
    list(imageSwtRotationUtil = NULL, features = NULL), FALSE)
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
    this$imageSwtRotationUtil <- ImageSwtRotationUtil.jm_getInstance_0()
    this$features <- Features.jm_getInstance_0()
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
        originalImage2 <- originalImage
        if (JR.send(this$features, "jm_isFeature_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
            if (JR.send(image, "jm_getType_0") >= OpenGLESImage.jstatic_TYPE()) {
                openGLESImage <- SwtOpenGLESImageBridge.jm_getOpenGLESImage_1(image)
                JR.set(JR.get(openGLESImage, "openGLESImageProperties"), "angle", totalAngle)
                return(invisible(NULL))
            } else {
                PreLogUtil.jm_put_3(JR.concat(JR.str(JR.concat(JR.str(JR.concat("OpenGL but image is: ", JR.str(image))), " type: ")), JR.str(JR.send(image, "jm_getType_0"))), this, "rotateImage")
            }
        }
        originalSwtImage <- (JR.send(originalImage2, "jm_getImage_0"))
        gc <- NULL
        copySwtImage <- NULL
        if (JR.send(image, "jm_isMutable_0")) {
            swtImage <- image
            copySwtImage <- JR.send(swtImage, "jm_getImage_0")
            gc <- JR.send(swtImage, "jm_getGc_0")
            JR.send(this$imageSwtRotationUtil, "jm_rotateImage_4", originalSwtImage, copySwtImage, gc, totalAngle)
        } else {
            PreLogUtil.jm_put_3(JR.concat("No rotation for: ", JR.str(JR.toString(image))), this, "rotateImage")
        }
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_rotateImage_3", ImageRotationUtil.jvm_rotateImage_3)

ImageRotationUtil.jvm_createRotatedImage_2 <- function(this, originalImage, rotationInDegrees) {
        return(originalImage)
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_createRotatedImage_2", ImageRotationUtil.jvm_createRotatedImage_2)



