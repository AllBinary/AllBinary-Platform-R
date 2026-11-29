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
# package org.allbinary.image.opengles

#ImageCacheOpenGLESJavaLibrary
OpenGLImageCache.jclass <- JR.newClass("OpenGLImageCache", function() ImageCache.jclass, function() list(),
    list(imageCache = NULL, preResourceImageUtil = NULL, gl = NULL, lock = NULL, list = NULL, renderer = NULL), FALSE)
OpenGLImageCache.jclinitDone <- FALSE
OpenGLImageCache.jclinit <- function() {
    if (!OpenGLImageCache.jclinitDone) {
        OpenGLImageCache.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLImageCache.jfields <- function(this) {
    this$imageCache <- ImageCacheFactory.jm_getInstance_0()
    this$preResourceImageUtil <- PreResourceImageUtil.jm_getInstance_0()
    this$gl <- NullGL10.jstatic_NULL_GL10()
    this$lock <- SynchObject.jnew_0()
    this$list <- BasicArrayListD.jnew_0()
    this$renderer <- AllBinaryRendererBase3.jnew_0()
    invisible(NULL)
}

OpenGLImageCache.jinit_0 <- function(this) {
    ImageCache.jinit_0(this)
    OpenGLImageCache.jfields(this)
    invisible(this)
}
OpenGLImageCache.jnew_0 <- function() { this <- JR.newObject(OpenGLImageCache.jclass); OpenGLImageCache.jinit_0(this); this }

OpenGLImageCache.jvm_addListener_1 <- function(this, renderer) {
        this$renderer <- renderer
}
JR.defineMethod(OpenGLImageCache.jclass, "jm_addListener_1", OpenGLImageCache.jvm_addListener_1)

OpenGLImageCache.jvm_update_1 <- function(this, gl) {
        this$gl <- gl
        {
            {
                index <- JR.i32(JR.send(this$list, "jm_size_0") - 1)
                while (index >= 0) {
                openGLESImage <- (JR.aget(JR.get(this$list, "objectArray"), index))
                if (!JR.same(openGLESImage, OpenGLESImage.jstatic_NULL_OPENGL_IMAGE())) {
                    JR.send(openGLESImage, "jm_set_1", gl)
                }
                    index <- JR.i32(index - 1)
                }
            }
        }
}
JR.defineMethod(OpenGLImageCache.jclass, "jm_update_1", OpenGLImageCache.jvm_update_1)

OpenGLImageCache.jvm_createImage_3 <- function(this, caller, width, height) {
        textureSize <- width
        if (height > width) {
            textureSize <- height
        }
        while ((JR.irem(textureSize, 4)) != 0) {
            textureSize <- JR.i32(textureSize + 1)
        }
        width <- textureSize
        height <- textureSize
        image2 <- JR.send(this$imageCache, "jm_get_3", caller, width, height)
        image <- JR.send(this$preResourceImageUtil, "jm_encapsulate_1", image2)
        {
            if (!JR.same(image, NullImage.jstatic_NULL_IMAGE())) {
                JR.send(this$list, "jm_add_1", image)
            }
        }
        return(image)
}
JR.defineMethod(OpenGLImageCache.jclass, "jm_createImage_3", OpenGLImageCache.jvm_createImage_3)

OpenGLImageCache.jvm_createImageFromInputStream_2 <- function(this, key, inputStream) {
        cachedImage <- JR.send(this$imageCache, "jm_getWithKey_1", key)
        image <- JR.send(this$preResourceImageUtil, "jm_encapsulate_1", cachedImage)
        {
            if (!JR.same(image, NullImage.jstatic_NULL_IMAGE())) {
                JR.send(this$list, "jm_add_1", image)
            }
        }
        return(image)
}
JR.defineMethod(OpenGLImageCache.jclass, "jm_createImageFromInputStream_2", OpenGLImageCache.jvm_createImageFromInputStream_2)

OpenGLImageCache.jvm_getGlP_0 <- function(this) {
        return(this$gl)
}
JR.defineMethod(OpenGLImageCache.jclass, "jm_getGlP_0", OpenGLImageCache.jvm_getGlP_0)

OpenGLImageCache.jvm_init_1 <- function(this, image) {
        jcaught1 <- tryCatch({
            {
                if (JR.send(this$list, "jm_contains_1", image)) {
                    JR.throw(RuntimeException.jnew_0())
                }
                JR.send(this$list, "jm_add_1", image)
            }
            JR.send(this$renderer, "jm_add_1", image)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OpenGLImageCache.jclass, "jm_init_1", OpenGLImageCache.jvm_init_1)



