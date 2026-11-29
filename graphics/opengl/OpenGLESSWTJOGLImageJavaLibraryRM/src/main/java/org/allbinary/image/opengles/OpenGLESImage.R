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

#OpenGLESSWTJOGLImageJavaLibrary
OpenGLESImage.jclass <- JR.newClass("OpenGLESImage", function() Image.jclass, function() list(OpenGLSurfaceChangedInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, textureFactory = NULL, openGLBitmap = NULL, imageProcessor = NULL, openGLESImageTranslate = NULL, openGLESImageProperties = NULL), FALSE)
OpenGLESImage.jcell_NULL_OPENGL_IMAGE <- NULL
OpenGLESImage.jcell_texture2dList <- NULL
OpenGLESImage.jcell_TYPE <- 0
OpenGLESImage.jclinitDone <- FALSE
OpenGLESImage.jclinit <- function() {
    if (!OpenGLESImage.jclinitDone) {
        OpenGLESImage.jclinitDone <<- TRUE
        OpenGLESImage.jcell_NULL_OPENGL_IMAGE <<- OpenGLESImage.jnew_3(NullImage.jstatic_NULL_IMAGE(), PlatformBitmapBaseFactory.jstatic_NULL_PLATFORM_BITMAP_BASE_FACTORY(), PlatformTextureBaseFactory.jstatic_NULL_PLATFORM_TEXTURE_BASE_FACTORY())
        OpenGLESImage.jcell_texture2dList <<- BasicArrayListD.jnew_0()
        OpenGLESImage.jcell_TYPE <<- 4
    }
    invisible(NULL)
}
OpenGLESImage.jstatic_NULL_OPENGL_IMAGE <- function() { OpenGLESImage.jclinit(); OpenGLESImage.jcell_NULL_OPENGL_IMAGE }
OpenGLESImage.jsetstatic_NULL_OPENGL_IMAGE <- function(jvalue) { OpenGLESImage.jclinit(); OpenGLESImage.jcell_NULL_OPENGL_IMAGE <<- jvalue; invisible(jvalue) }
OpenGLESImage.jstatic_texture2dList <- function() { OpenGLESImage.jclinit(); OpenGLESImage.jcell_texture2dList }
OpenGLESImage.jsetstatic_texture2dList <- function(jvalue) { OpenGLESImage.jclinit(); OpenGLESImage.jcell_texture2dList <<- jvalue; invisible(jvalue) }
OpenGLESImage.jstatic_TYPE <- function() { OpenGLESImage.jclinit(); OpenGLESImage.jcell_TYPE }
OpenGLESImage.jsetstatic_TYPE <- function(jvalue) { OpenGLESImage.jclinit(); OpenGLESImage.jcell_TYPE <<- jvalue; invisible(jvalue) }

OpenGLESImage.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$imageProcessor <- OpenGLESImageProcessor.jm_getInstance_0()
    this$openGLESImageTranslate <- OpenGLESImageTranslate.jm_getInstance_0()
    this$openGLESImageProperties <- OpenGLESImageProperties.jnew_0()
    invisible(NULL)
}

OpenGLESImage.jinit_3 <- function(this, image, bitmapFactory, textureFactory) {
        Image.jinit_2(this, JR.send(image, "jm_getName_0"), PostLoadImageProcessor.jstatic_NULL_POST_LOAD_IMAGE_PROCESSOR())
        OpenGLESImage.jfields(this)
        this$openGLBitmap <- JR.send(bitmapFactory, "jm_createBitmap_1", image)
        this$textureFactory <- textureFactory
        JR.send(OpenGLImageCacheFactory.jm_getInstance_0(), "jm_init_1", this)
        this$platformImage <- OpenGLESPostLoadPlatformImage.jm_getInstance_0()
    invisible(this)
}
OpenGLESImage.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(OpenGLESImage.jclass); OpenGLESImage.jinit_3(this, jp1, jp2, jp3); this }

OpenGLESImage.jvm_getHeight_0 <- function(this) {
        return((JR.send(this$openGLBitmap, "jm_getHeight_0") * JR.get(this$openGLESImageProperties, "scaleY2")))
}
JR.defineMethod(OpenGLESImage.jclass, "jm_getHeight_0", OpenGLESImage.jvm_getHeight_0)

OpenGLESImage.jvm_getWidth_0 <- function(this) {
        return((JR.send(this$openGLBitmap, "jm_getWidth_0") * JR.get(this$openGLESImageProperties, "scaleX2")))
}
JR.defineMethod(OpenGLESImage.jclass, "jm_getWidth_0", OpenGLESImage.jvm_getWidth_0)

OpenGLESImage.jvm_set_1 <- function(this, gl) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(OpenGLESImage.jclass, "jm_set_1", OpenGLESImage.jvm_set_1)

OpenGLESImage.jvm_initTexture_1 <- function(this, gl) {
        if (!JR.send(OpenGLESImage.jstatic_texture2dList(), "jm_contains_1", this)) {
            JR.send(OpenGLESImage.jstatic_texture2dList(), "jm_add_1", this)
            textures <- JR.newArray(0, 1)
            JR.send(gl, "jm_glEnable_1", GL10.jstatic_GL_TEXTURE_2D())
            if (JR.get(this$openGLESImageProperties, "textureID") != JR.i32(-1)) {
                JR.aset(textures, 0, JR.get(this$openGLESImageProperties, "textureID"))
                JR.send(gl, "jm_glDeleteTextures_3", 1, textures, 0)
            }
            JR.send(gl, "jm_glGenTextures_3", 1, textures, 0)
            JR.set(this$openGLESImageProperties, "textureID", JR.aget(textures, 0))
            JR.send(gl, "jm_glBindTexture_2", GL10.jstatic_GL_TEXTURE_2D(), JR.get(this$openGLESImageProperties, "textureID"))
            JR.send(gl, "jm_glTexParameterf_3", GL10.jstatic_GL_TEXTURE_2D(), GL10.jstatic_GL_TEXTURE_MIN_FILTER(), GL10.jstatic_GL_NEAREST())
            JR.send(gl, "jm_glTexParameterf_3", GL10.jstatic_GL_TEXTURE_2D(), GL10.jstatic_GL_TEXTURE_WRAP_S(), GL10.jstatic_GL_CLAMP_TO_EDGE())
            JR.send(gl, "jm_glTexParameterf_3", GL10.jstatic_GL_TEXTURE_2D(), GL10.jstatic_GL_TEXTURE_WRAP_T(), GL10.jstatic_GL_CLAMP_TO_EDGE())
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(OpenGLESImage.jclass, "jm_initTexture_1", OpenGLESImage.jvm_initTexture_1)

OpenGLESImage.jvm_drawRegion_9 <- function(this, gl, viewHeight, x_src, y_src, width, height, x, y, z) {
}
JR.defineMethod(OpenGLESImage.jclass, "jm_drawRegion_9", OpenGLESImage.jvm_drawRegion_9)

OpenGLESImage.jvm_draw_4 <- function(this, gl, x, y, z) {
}
JR.defineMethod(OpenGLESImage.jclass, "jm_draw_4", OpenGLESImage.jvm_draw_4)

OpenGLESImage.jvm_getType_0 <- function(this) {
        return(OpenGLESImage.jstatic_TYPE())
}
JR.defineMethod(OpenGLESImage.jclass, "jm_getType_0", OpenGLESImage.jvm_getType_0)

OpenGLESImage.jvm_toString_0 <- function(this) {
        graphicsStrings <- GraphicsStrings.jm_getInstance_0()
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(this, "jm_getName_0")), "jm_append_1", JR.sendSuper(OpenGLESImage.jclass, this, "jm_toString_0")), "jm_append_1", JR.get(graphicsStrings, "OPACITY")), "jm_appendfloat_1", JR.get(this$openGLESImageProperties, "alphaf"))))
}
JR.defineMethod(OpenGLESImage.jclass, "jm_toString_0", OpenGLESImage.jvm_toString_0)



