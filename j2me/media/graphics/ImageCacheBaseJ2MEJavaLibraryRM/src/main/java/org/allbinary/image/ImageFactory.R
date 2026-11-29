# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.image

#ImageCacheBaseJavaLibrary - J2ME
ImageFactory.jclass <- JR.newClass("ImageFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ImageFactory.jcell_instance <- NULL
ImageFactory.jclinitDone <- FALSE
ImageFactory.jclinit <- function() {
    if (!ImageFactory.jclinitDone) {
        ImageFactory.jclinitDone <<- TRUE
        ImageFactory.jcell_instance <<- ImageFactory.jnew_0()
    }
    invisible(NULL)
}
ImageFactory.jstatic_instance <- function() { ImageFactory.jclinit(); ImageFactory.jcell_instance }
ImageFactory.jsetstatic_instance <- function(jvalue) { ImageFactory.jclinit(); ImageFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ImageFactory.jfields <- function(this) {
    invisible(NULL)
}
ImageFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageFactory.jfields(this)
    invisible(this)
}
ImageFactory.jnew_0 <- function() { this <- JR.newObject(ImageFactory.jclass); ImageFactory.jinit_0(this); this }

ImageFactory.jm_getInstance_0 <- function() {
        return(ImageFactory.jstatic_instance())
}

ImageFactory.jvm_createImageUrl_1 <- function(this, url) {
        return(Image.jm_createImage_1(url))
}
JR.defineMethod(ImageFactory.jclass, "jm_createImageUrl_1", ImageFactory.jvm_createImageUrl_1)

ImageFactory.jvm_createImage_3 <- function(this, caller, width, height) {
        return(JR.send(MIDPUtil.jm_getInstance_0(), "jm_createImageWH_2", width, height))
}
JR.defineMethod(ImageFactory.jclass, "jm_createImage_3", ImageFactory.jvm_createImage_3)

ImageFactory.jvm_createImageFromInputStream_2 <- function(this, key, inputStream) {
        image <- JR.send(MIDPUtil.jm_getInstance_0(), "jm_createImageFromInputStream_1", inputStream)
        return(image)
}
JR.defineMethod(ImageFactory.jclass, "jm_createImageFromInputStream_2", ImageFactory.jvm_createImageFromInputStream_2)

ImageFactory.jvm_createImageFromInputStream_1 <- function(this, inputStream) {
        return(JR.send(MIDPUtil.jm_getInstance_0(), "jm_createImageFromInputStream_1", inputStream))
}
JR.defineMethod(ImageFactory.jclass, "jm_createImageFromInputStream_1", ImageFactory.jvm_createImageFromInputStream_1)



