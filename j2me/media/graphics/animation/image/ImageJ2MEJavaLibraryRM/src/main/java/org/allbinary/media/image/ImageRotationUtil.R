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
    list(anchor = 0), FALSE)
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
        return(originalImage)
}
JR.defineMethod(ImageRotationUtil.jclass, "jm_createRotatedImage_2", ImageRotationUtil.jvm_createRotatedImage_2)



