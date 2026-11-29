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
# package org.allbinary.image

ImageTypeUtil.jclass <- JR.newClass("ImageTypeUtil", function() JObject.jclass, function() list(),
    list(PNG = NULL, JPG = NULL, GIF = NULL, list = NULL), FALSE)
ImageTypeUtil.jcell_SINGLETON <- NULL
ImageTypeUtil.jclinitDone <- FALSE
ImageTypeUtil.jclinit <- function() {
    if (!ImageTypeUtil.jclinitDone) {
        ImageTypeUtil.jclinitDone <<- TRUE
        ImageTypeUtil.jcell_SINGLETON <<- ImageTypeUtil.jnew_0()
    }
    invisible(NULL)
}
ImageTypeUtil.jstatic_SINGLETON <- function() { ImageTypeUtil.jclinit(); ImageTypeUtil.jcell_SINGLETON }
ImageTypeUtil.jsetstatic_SINGLETON <- function(jvalue) { ImageTypeUtil.jclinit(); ImageTypeUtil.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

ImageTypeUtil.jfields <- function(this) {
    this$PNG <- "png"
    this$JPG <- "jpg"
    this$GIF <- "gif"
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

ImageTypeUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageTypeUtil.jfields(this)
        JR.send(this$list, "jm_add_1", this$JPG)
        JR.send(this$list, "jm_add_1", this$GIF)
        JR.send(this$list, "jm_add_1", this$PNG)
    invisible(this)
}
ImageTypeUtil.jnew_0 <- function() { this <- JR.newObject(ImageTypeUtil.jclass); ImageTypeUtil.jinit_0(this); this }

ImageTypeUtil.jvm_isSupported_1 <- function(this, mediaFileType) {
        mediaFileType <- JR.toLowerCase(mediaFileType)
        {
            index <- JR.i32(JR.send(this$list, "jm_size_0") - 1)
            while (index >= 0) {
            name <- JR.aget(JR.get(this$list, "objectArray"), index)
            if (JR.compareTo(mediaFileType, name) == 0) {
                return(TRUE)
            }
                index <- JR.i32(index - 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(ImageTypeUtil.jclass, "jm_isSupported_1", ImageTypeUtil.jvm_isSupported_1)

ImageTypeUtil.jm_getInstance_0 <- function() {
        return(ImageTypeUtil.jstatic_SINGLETON())
}



