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
    list(), FALSE)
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
        return(originalImage)
}
JR.defineMethod(ImageScaleUtil.jclass, "jm_createImage3_8", ImageScaleUtil.jvm_createImage3_8)



