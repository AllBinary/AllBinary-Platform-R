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

ImageProcessorInput.jclass <- JR.newClass("ImageProcessorInput", function() JObject.jclass, function() list(),
    list(bufferedImageArray = NULL, files = NULL), FALSE)
ImageProcessorInput.jclinitDone <- FALSE
ImageProcessorInput.jclinit <- function() {
    if (!ImageProcessorInput.jclinitDone) {
        ImageProcessorInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageProcessorInput.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageProcessorInput.jinit_2 <- function(this, files, bufferedImageArray) {
        JObject.jinit_0(this)
        ImageProcessorInput.jfields(this)
        this$bufferedImageArray <- bufferedImageArray
        this$files <- files
    invisible(this)
}
ImageProcessorInput.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageProcessorInput.jclass); ImageProcessorInput.jinit_2(this, jp1, jp2); this }

ImageProcessorInput.jvm_getBufferedImageArray_0 <- function(this) {
        return(this$bufferedImageArray)
}
JR.defineMethod(ImageProcessorInput.jclass, "jm_getBufferedImageArray_0", ImageProcessorInput.jvm_getBufferedImageArray_0)

ImageProcessorInput.jvm_getFiles_0 <- function(this) {
        return(this$files)
}
JR.defineMethod(ImageProcessorInput.jclass, "jm_getFiles_0", ImageProcessorInput.jvm_getFiles_0)



