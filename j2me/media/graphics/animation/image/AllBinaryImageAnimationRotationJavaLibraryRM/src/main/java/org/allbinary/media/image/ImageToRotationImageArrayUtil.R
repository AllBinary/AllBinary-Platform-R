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

ImageToRotationImageArrayUtil.jclass <- JR.newClass("ImageToRotationImageArrayUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ImageToRotationImageArrayUtil.jcell_instance <- NULL
ImageToRotationImageArrayUtil.jclinitDone <- FALSE
ImageToRotationImageArrayUtil.jclinit <- function() {
    if (!ImageToRotationImageArrayUtil.jclinitDone) {
        ImageToRotationImageArrayUtil.jclinitDone <<- TRUE
        ImageToRotationImageArrayUtil.jcell_instance <<- ImageToRotationImageArrayUtil.jnew_0()
    }
    invisible(NULL)
}
ImageToRotationImageArrayUtil.jstatic_instance <- function() { ImageToRotationImageArrayUtil.jclinit(); ImageToRotationImageArrayUtil.jcell_instance }
ImageToRotationImageArrayUtil.jsetstatic_instance <- function(jvalue) { ImageToRotationImageArrayUtil.jclinit(); ImageToRotationImageArrayUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageToRotationImageArrayUtil.jfields <- function(this) {
    invisible(NULL)
}

ImageToRotationImageArrayUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageToRotationImageArrayUtil.jfields(this)
    invisible(this)
}
ImageToRotationImageArrayUtil.jnew_0 <- function() { this <- JR.newObject(ImageToRotationImageArrayUtil.jclass); ImageToRotationImageArrayUtil.jinit_0(this); this }

ImageToRotationImageArrayUtil.jm_getInstance_0 <- function() {
        return(ImageToRotationImageArrayUtil.jstatic_instance())
}

ImageToRotationImageArrayUtil.jvm_generate_3 <- function(this, image, angleIncrement, totalAngle) {
        imageRotationUtil <- ImageRotationUtil.jm_getInstance_0()
        totalFrames <- JR.idiv(totalAngle, angleIncrement)
        imageArray <- JR.newArray(NULL, totalFrames)
        JR.aset(imageArray, 0, image)
        {
            index <- 1
            while (index < totalFrames) {
            JR.aset(imageArray, index, JR.send(imageRotationUtil, "jm_createRotatedImage_2", image, JR.imul(index, angleIncrement)))
                index <- JR.i32(index + 1)
            }
        }
        return(imageArray)
}
JR.defineMethod(ImageToRotationImageArrayUtil.jclass, "jm_generate_3", ImageToRotationImageArrayUtil.jvm_generate_3)



