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
        {
            index <- 0
            while (index < JR.alength(images)) {
            image <- JR.aget(images, index)
            JR.aset(images, index, JR.send(ImageScaleUtil.jm_getInstance_0(), "jm_createImage2_7", GameFeatureImageCacheFactory.jm_getInstance_0(), image, width / 2, JR.send(image, "jm_getWidth_0"), height, JR.send(image, "jm_getHeight_0"), FALSE))
                index <- JR.i32(index + 1)
            }
        }
        return(images)
}
JR.defineMethod(ImageJ2MEScaleUtil.jclass, "jm_scaleArray_3", ImageJ2MEScaleUtil.jvm_scaleArray_3)

ImageJ2MEScaleUtil.jvm_scale_3 <- function(this, image, width, height) {
        return(JR.send(ImageScaleUtil.jm_getInstance_0(), "jm_createImage2_7", GameFeatureImageCacheFactory.jm_getInstance_0(), image, width, JR.send(image, "jm_getWidth_0"), height, JR.send(image, "jm_getHeight_0"), FALSE))
}
JR.defineMethod(ImageJ2MEScaleUtil.jclass, "jm_scale_3", ImageJ2MEScaleUtil.jvm_scale_3)



