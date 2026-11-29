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

ImageCompleteUtil.jclass <- JR.newClass("ImageCompleteUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
ImageCompleteUtil.jcell_instance <- NULL
ImageCompleteUtil.jclinitDone <- FALSE
ImageCompleteUtil.jclinit <- function() {
    if (!ImageCompleteUtil.jclinitDone) {
        ImageCompleteUtil.jclinitDone <<- TRUE
        ImageCompleteUtil.jcell_instance <<- ImageCompleteUtil.jnew_0()
    }
    invisible(NULL)
}
ImageCompleteUtil.jstatic_instance <- function() { ImageCompleteUtil.jclinit(); ImageCompleteUtil.jcell_instance }
ImageCompleteUtil.jsetstatic_instance <- function(jvalue) { ImageCompleteUtil.jclinit(); ImageCompleteUtil.jcell_instance <<- jvalue; invisible(jvalue) }

ImageCompleteUtil.jfields <- function(this) {
    invisible(NULL)
}
ImageCompleteUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageCompleteUtil.jfields(this)
    invisible(this)
}
ImageCompleteUtil.jnew_0 <- function() { this <- JR.newObject(ImageCompleteUtil.jclass); ImageCompleteUtil.jinit_0(this); this }

ImageCompleteUtil.jm_getInstance_0 <- function() {
        return(ImageCompleteUtil.jstatic_instance())
}

ImageCompleteUtil.jvm_waitForImage_2 <- function(this, image, name) {
}
JR.defineMethod(ImageCompleteUtil.jclass, "jm_waitForImage_2", ImageCompleteUtil.jvm_waitForImage_2)



