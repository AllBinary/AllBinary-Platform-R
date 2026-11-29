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

ImageCreationUtil.jclass <- JR.newClass("ImageCreationUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ImageCreationUtil.jcell_instance <- NULL
ImageCreationUtil.jclinitDone <- FALSE
ImageCreationUtil.jclinit <- function() {
    if (!ImageCreationUtil.jclinitDone) {
        ImageCreationUtil.jclinitDone <<- TRUE
        ImageCreationUtil.jcell_instance <<- ImageCreationUtil.jnew_0()
    }
    invisible(NULL)
}
ImageCreationUtil.jstatic_instance <- function() { ImageCreationUtil.jclinit(); ImageCreationUtil.jcell_instance }
ImageCreationUtil.jsetstatic_instance <- function(jvalue) { ImageCreationUtil.jclinit(); ImageCreationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageCreationUtil.jfields <- function(this) {
    invisible(NULL)
}

ImageCreationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageCreationUtil.jfields(this)
    invisible(this)
}
ImageCreationUtil.jnew_0 <- function() { this <- JR.newObject(ImageCreationUtil.jclass); ImageCreationUtil.jinit_0(this); this }

ImageCreationUtil.jm_getInstance_0 <- function() {
        return(ImageCreationUtil.jstatic_instance())
}

ImageCreationUtil.jvm_createImageWH_2 <- function(this, width, height) {
        image <- JR.send(GameFeatureImageCacheFactory.jm_getInstance_0(), "jm_get_3", JR.className(this), width, height)
        return(image)
}
JR.defineMethod(ImageCreationUtil.jclass, "jm_createImageWH_2", ImageCreationUtil.jvm_createImageWH_2)

ImageCreationUtil.jvm_createImage_4 <- function(this, width, height, maxScaleX, maxScaleY) {
        image <- JR.send(GameFeatureImageCacheFactory.jm_getInstance_0(), "jm_get_3", JR.className(this), JR.i32(JR.d2i((width * maxScaleX)) + 1), JR.i32(JR.d2i((height * maxScaleY)) + 1))
        return(image)
}
JR.defineMethod(ImageCreationUtil.jclass, "jm_createImage_4", ImageCreationUtil.jvm_createImage_4)



