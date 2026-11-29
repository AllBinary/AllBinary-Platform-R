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
# package org.allbinary.media.image.cache

BufferedImageCacheable.jclass <- JR.newClass("BufferedImageCacheable", function() JObject.jclass, function() list(CacheableInterface.jclass),
    list(key = NULL, bufferedImage = NULL), FALSE)
BufferedImageCacheable.jclinitDone <- FALSE
BufferedImageCacheable.jclinit <- function() {
    if (!BufferedImageCacheable.jclinitDone) {
        BufferedImageCacheable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BufferedImageCacheable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BufferedImageCacheable.jinit_1 <- function(this, key) {
    JObject.jinit_0(this)
    BufferedImageCacheable.jfields(this)
        this$key <- key
        JR.send(this, "jm_setBufferedImage_1", BufferedImage.jnew_3(JR.send(key, "jm_getWidth_0"), JR.send(key, "jm_getHeight_0"), JR.send(key, "jm_getType_0")))
    invisible(this)
}
BufferedImageCacheable.jnew_1 <- function(jp1) { this <- JR.newObject(BufferedImageCacheable.jclass); BufferedImageCacheable.jinit_1(this, jp1); this }

BufferedImageCacheable.jvm_getKey_0 <- function(this) {
        return(this$key)
}
JR.defineMethod(BufferedImageCacheable.jclass, "jm_getKey_0", BufferedImageCacheable.jvm_getKey_0)

BufferedImageCacheable.jvm_getBufferedImage_0 <- function(this) {
        return(this$bufferedImage)
}
JR.defineMethod(BufferedImageCacheable.jclass, "jm_getBufferedImage_0", BufferedImageCacheable.jvm_getBufferedImage_0)

BufferedImageCacheable.jvm_setBufferedImage_1 <- function(this, bufferedImage) {
        this$bufferedImage <- bufferedImage
}
JR.defineMethod(BufferedImageCacheable.jclass, "jm_setBufferedImage_1", BufferedImageCacheable.jvm_setBufferedImage_1)

BufferedImageCacheable.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.className(this))
        JR.send(stringBuffer, "jm_append_1", " ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getKey_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BufferedImageCacheable.jclass, "jm_toString_0", BufferedImageCacheable.jvm_toString_0)



