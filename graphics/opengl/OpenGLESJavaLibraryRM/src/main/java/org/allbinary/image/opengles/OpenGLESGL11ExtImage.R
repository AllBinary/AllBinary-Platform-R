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

#Many devices don't support this even though it is supposed to
OpenGLESGL11ExtImage.jclass <- JR.newClass("OpenGLESGL11ExtImage", function() OpenGLESImage.jclass, function() list(),
    list(logUtil = NULL, a = 0, rectangle = NULL), FALSE)
OpenGLESGL11ExtImage.jclinitDone <- FALSE
OpenGLESGL11ExtImage.jclinit <- function() {
    if (!OpenGLESGL11ExtImage.jclinitDone) {
        OpenGLESGL11ExtImage.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLESGL11ExtImage.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

OpenGLESGL11ExtImage.jinit_3 <- function(this, image, bitmapFactory, textureFactory) {
        OpenGLESImage.jinit_3(this, image, bitmapFactory, textureFactory)
        OpenGLESGL11ExtImage.jfields(this)
        JR.send(this, "jm_onDisplayChangeEvent_1", JR.get(DisplayInfoSingleton.jm_getInstance_0(), "displayChangeEvent"))
        this$rectangle <- JR.arrayOf(numeric(0), 0, JR.send(this, "jm_getHeight_0"), JR.send(this, "jm_getWidth_0"), JR.i32(-JR.send(this, "jm_getHeight_0")))
    invisible(this)
}
OpenGLESGL11ExtImage.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(OpenGLESGL11ExtImage.jclass); OpenGLESGL11ExtImage.jinit_3(this, jp1, jp2, jp3); this }

OpenGLESGL11ExtImage.jvm_onDisplayChangeEvent_1 <- function(this, displayChangeEvent) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "onResize")
            this$a <- JR.i32(JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_getLastHeight_0") - JR.send(this, "jm_getHeight_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "onResize", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OpenGLESGL11ExtImage.jclass, "jm_onDisplayChangeEvent_1", OpenGLESGL11ExtImage.jvm_onDisplayChangeEvent_1)

OpenGLESGL11ExtImage.jvm_set_1 <- function(this, gl) {
        JR.send(this, "jm_onDisplayChangeEvent_1", JR.get(DisplayInfoSingleton.jm_getInstance_0(), "displayChangeEvent"))
        gl11 <- gl
        if (JR.sendSuper(OpenGLESGL11ExtImage.jclass, this, "jm_initTexture_1", gl11)) {
            JR.send(this$textureFactory, "jm_load_6", gl11, GL10.jstatic_GL_TEXTURE_2D(), 0, this, 0, TRUE)
            JR.send(gl11, "jm_glTexParameteriv_4", GL10.jstatic_GL_TEXTURE_2D(), GL11Ext.jstatic_GL_TEXTURE_CROP_RECT_OES(), this$rectangle, 0)
            JR.send(gl11, "jm_glDisable_1", GL10.jstatic_GL_TEXTURE_2D())
            JR.send(OpenGLLogUtil.jm_getInstance_0(), "jm_logError_2", gl11, this)
        }
}
JR.defineMethod(OpenGLESGL11ExtImage.jclass, "jm_set_1", OpenGLESGL11ExtImage.jvm_set_1)

OpenGLESGL11ExtImage.jvm_draw_4 <- function(this, gl, x, y, z) {
        JR.send(gl, "jm_glEnable_1", GL10.jstatic_GL_TEXTURE_2D())
        JR.send(gl, "jm_glBindTexture_2", GL10.jstatic_GL_TEXTURE_2D(), JR.get(this$openGLESImageProperties, "textureID"))
        gl11Ext <- gl
        JR.send(gl11Ext, "jm_glDrawTexfOES_5", x, (JR.i32(this$a - y)), z, JR.send(this, "jm_getWidth_0"), JR.send(this, "jm_getHeight_0"))
        JR.send(gl, "jm_glDisable_1", GL10.jstatic_GL_TEXTURE_2D())
}
JR.defineMethod(OpenGLESGL11ExtImage.jclass, "jm_draw_4", OpenGLESGL11ExtImage.jvm_draw_4)



