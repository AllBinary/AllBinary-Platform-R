# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

ImageModifierUtil.jclass <- JR.newClass("ImageModifierUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ImageModifierUtil.jcell_instance <- NULL
ImageModifierUtil.jclinitDone <- FALSE
ImageModifierUtil.jclinit <- function() {
    if (!ImageModifierUtil.jclinitDone) {
        ImageModifierUtil.jclinitDone <<- TRUE
        ImageModifierUtil.jcell_instance <<- ImageModifierUtil.jnew_0()
    }
    invisible(NULL)
}
ImageModifierUtil.jstatic_instance <- function() { ImageModifierUtil.jclinit(); ImageModifierUtil.jcell_instance }
ImageModifierUtil.jsetstatic_instance <- function(jvalue) { ImageModifierUtil.jclinit(); ImageModifierUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageModifierUtil.jfields <- function(this) {
    invisible(NULL)
}
ImageModifierUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageModifierUtil.jfields(this)
    invisible(this)
}
ImageModifierUtil.jnew_0 <- function() { this <- JR.newObject(ImageModifierUtil.jclass); ImageModifierUtil.jinit_0(this); this }

ImageModifierUtil.jm_getInstanceOrCreate_0 <- function() {
        return(ImageModifierUtil.jstatic_instance())
}

ImageModifierUtil.jvm_setColor_4 <- function(this, unusedOriginalImage, image, imageIndex, basicColor) {
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setColor_4", ImageModifierUtil.jvm_setColor_4)

ImageModifierUtil.jvm_changeColor_4 <- function(this, unusedOriginalImage, image, imageIndex, basicColor) {
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_changeColor_4", ImageModifierUtil.jvm_changeColor_4)

ImageModifierUtil.jvm_setAlpha_4 <- function(this, originalImage, image, imageIndex, alphaInt) {
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_setAlpha_4", ImageModifierUtil.jvm_setAlpha_4)

ImageModifierUtil.jvm_getImageArray_1 <- function(this, originalImageArray) {
        return(originalImageArray)
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_getImageArray_1", ImageModifierUtil.jvm_getImageArray_1)

ImageModifierUtil.jvm_handleImage_3 <- function(this, imageArray, index, image) {
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_handleImage_3", ImageModifierUtil.jvm_handleImage_3)

ImageModifierUtil.jvm_reset_0 <- function(this) {
}
JR.defineMethod(ImageModifierUtil.jclass, "jm_reset_0", ImageModifierUtil.jvm_reset_0)



