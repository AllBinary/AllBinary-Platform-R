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

BufferedImageFrameCacheable.jclass <- JR.newClass("BufferedImageFrameCacheable", function() JObject.jclass, function() list(CacheableInterface.jclass),
    list(frame = NULL, bufferedImage = NULL), FALSE)
BufferedImageFrameCacheable.jclinitDone <- FALSE
BufferedImageFrameCacheable.jclinit <- function() {
    if (!BufferedImageFrameCacheable.jclinitDone) {
        BufferedImageFrameCacheable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BufferedImageFrameCacheable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BufferedImageFrameCacheable.jinit_2 <- function(this, bufferedImage, frame) {
    JObject.jinit_0(this)
    BufferedImageFrameCacheable.jfields(this)
        this$frame <- frame
        JR.send(this, "jm_setBufferedImage_1", bufferedImage)
    invisible(this)
}
BufferedImageFrameCacheable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BufferedImageFrameCacheable.jclass); BufferedImageFrameCacheable.jinit_2(this, jp1, jp2); this }

BufferedImageFrameCacheable.jvm_getKey_0 <- function(this) {
        return(this$frame)
}
JR.defineMethod(BufferedImageFrameCacheable.jclass, "jm_getKey_0", BufferedImageFrameCacheable.jvm_getKey_0)

BufferedImageFrameCacheable.jvm_getBufferedImage_0 <- function(this) {
        return(this$bufferedImage)
}
JR.defineMethod(BufferedImageFrameCacheable.jclass, "jm_getBufferedImage_0", BufferedImageFrameCacheable.jvm_getBufferedImage_0)

BufferedImageFrameCacheable.jvm_setBufferedImage_1 <- function(this, bufferedImage) {
        this$bufferedImage <- bufferedImage
}
JR.defineMethod(BufferedImageFrameCacheable.jclass, "jm_setBufferedImage_1", BufferedImageFrameCacheable.jvm_setBufferedImage_1)

BufferedImageFrameCacheable.jvm_getFrame_0 <- function(this) {
        return(this$frame)
}
JR.defineMethod(BufferedImageFrameCacheable.jclass, "jm_getFrame_0", BufferedImageFrameCacheable.jvm_getFrame_0)

BufferedImageFrameCacheable.jvm_setFrame_1 <- function(this, frame) {
        this$frame <- frame
}
JR.defineMethod(BufferedImageFrameCacheable.jclass, "jm_setFrame_1", BufferedImageFrameCacheable.jvm_setFrame_1)

BufferedImageFrameCacheable.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.className(this))
        JR.send(stringBuffer, "jm_append_1", " Frame: ")
        JR.send(stringBuffer, "jm_appendlong_1", JR.send(this, "jm_getFrame_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BufferedImageFrameCacheable.jclass, "jm_toString_0", BufferedImageFrameCacheable.jvm_toString_0)



