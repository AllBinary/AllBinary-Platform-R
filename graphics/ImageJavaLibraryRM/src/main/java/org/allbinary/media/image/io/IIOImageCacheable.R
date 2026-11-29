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
# package org.allbinary.media.image.io

IIOImageCacheable.jclass <- JR.newClass("IIOImageCacheable", function() JObject.jclass, function() list(CacheableInterface.jclass),
    list(key = NULL, iioImage = NULL), FALSE)
IIOImageCacheable.jclinitDone <- FALSE
IIOImageCacheable.jclinit <- function() {
    if (!IIOImageCacheable.jclinitDone) {
        IIOImageCacheable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IIOImageCacheable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

IIOImageCacheable.jinit_1 <- function(this, key) {
    JObject.jinit_0(this)
    IIOImageCacheable.jfields(this)
        this$key <- key
    invisible(this)
}
IIOImageCacheable.jnew_1 <- function(jp1) { this <- JR.newObject(IIOImageCacheable.jclass); IIOImageCacheable.jinit_1(this, jp1); this }

IIOImageCacheable.jvm_getKey_0 <- function(this) {
        return(this$key)
}
JR.defineMethod(IIOImageCacheable.jclass, "jm_getKey_0", IIOImageCacheable.jvm_getKey_0)

IIOImageCacheable.jvm_setBufferedImage_1 <- function(this, bufferedImage) {
        JR.send(this, "jm_setIioImage_1", IIOImage.jnew_3(bufferedImage, NULL, NULL))
}
JR.defineMethod(IIOImageCacheable.jclass, "jm_setBufferedImage_1", IIOImageCacheable.jvm_setBufferedImage_1)

IIOImageCacheable.jvm_getIioImage_0 <- function(this) {
        return(this$iioImage)
}
JR.defineMethod(IIOImageCacheable.jclass, "jm_getIioImage_0", IIOImageCacheable.jvm_getIioImage_0)

IIOImageCacheable.jvm_setIioImage_1 <- function(this, iioImage) {
        this$iioImage <- iioImage
}
JR.defineMethod(IIOImageCacheable.jclass, "jm_setIioImage_1", IIOImageCacheable.jvm_setIioImage_1)

IIOImageCacheable.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.className(this))
        JR.send(stringBuffer, "jm_append_1", " Reusable IIOImage")
        return(JR.toString(stringBuffer))
}
JR.defineMethod(IIOImageCacheable.jclass, "jm_toString_0", IIOImageCacheable.jvm_toString_0)



