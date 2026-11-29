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

#This is not actually VBO impl
OpenGLESGL11VBOImage.jclass <- JR.newClass("OpenGLESGL11VBOImage", function() OpenGLESImage.jclass, function() list(),
    list(glUtil = NULL, textureVertexFloatBuffer = NULL, regionRectangleFloatArray = NULL, regionRectangleVertexFloatBuffer = NULL, regionTextureRectangleFloatArray = NULL, regionTextureVertexFloatBuffer = NULL), FALSE)
OpenGLESGL11VBOImage.jclinitDone <- FALSE
OpenGLESGL11VBOImage.jclinit <- function() {
    if (!OpenGLESGL11VBOImage.jclinitDone) {
        OpenGLESGL11VBOImage.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLESGL11VBOImage.jfields <- function(this) {
    this$glUtil <- GLUtil.jm_getInstance_0()
    this$textureVertexFloatBuffer <- JR.send(JR.send(ByteBuffer.jm_allocateDirect_1(JR.imul(JR.imul(4, 4), 2)), "jm_order_1", ByteOrder.jm_nativeOrder_0()), "jm_asFloatBuffer_0")
    this$regionRectangleFloatArray <- JR.arrayOf(numeric(0), 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
    this$regionRectangleVertexFloatBuffer <- JR.send(JR.send(ByteBuffer.jm_allocateDirect_1(JR.imul(JR.imul(4, 4), 3)), "jm_order_1", ByteOrder.jm_nativeOrder_0()), "jm_asFloatBuffer_0")
    this$regionTextureRectangleFloatArray <- JR.newArray(0, 8)
    this$regionTextureVertexFloatBuffer <- JR.send(JR.send(ByteBuffer.jm_allocateDirect_1(JR.imul(JR.imul(4, 4), 2)), "jm_order_1", ByteOrder.jm_nativeOrder_0()), "jm_asFloatBuffer_0")
    invisible(NULL)
}

OpenGLESGL11VBOImage.jinit_3 <- function(this, image, bitmapFactory, textureFactory) {
        OpenGLESImage.jinit_3(this, image, bitmapFactory, textureFactory)
        OpenGLESGL11VBOImage.jfields(this)
        JR.send(this, "jm_initVertices_0")
        JR.send(this$regionRectangleVertexFloatBuffer, "jm_put_1", FloatBuffer.jm_wrap_1(this$regionRectangleFloatArray))
        JR.send(this$regionTextureVertexFloatBuffer, "jm_put_1", FloatBuffer.jm_wrap_1(this$regionTextureRectangleFloatArray))
    invisible(this)
}
OpenGLESGL11VBOImage.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(OpenGLESGL11VBOImage.jclass); OpenGLESGL11VBOImage.jinit_3(this, jp1, jp2, jp3); this }

OpenGLESGL11VBOImage.jvm_initVertices_0 <- function(this) {
        JR.send(this$textureVertexFloatBuffer, "jm_put_1", 0)
        JR.send(this$textureVertexFloatBuffer, "jm_put_1", 1)
        JR.send(this$textureVertexFloatBuffer, "jm_put_1", 1)
        JR.send(this$textureVertexFloatBuffer, "jm_put_1", 1)
        JR.send(this$textureVertexFloatBuffer, "jm_put_1", 0)
        JR.send(this$textureVertexFloatBuffer, "jm_put_1", 0)
        JR.send(this$textureVertexFloatBuffer, "jm_put_1", 1)
        JR.send(this$textureVertexFloatBuffer, "jm_put_1", 0)
        JR.send(this$textureVertexFloatBuffer, "jm_rewind_0")
}
JR.defineMethod(OpenGLESGL11VBOImage.jclass, "jm_initVertices_0", OpenGLESGL11VBOImage.jvm_initVertices_0)

OpenGLESGL11VBOImage.jvm_set_1 <- function(this, gl) {
        gl10 <- gl
        if (JR.sendSuper(OpenGLESGL11VBOImage.jclass, this, "jm_initTexture_1", gl10)) {
            JR.send(this$textureFactory, "jm_load_6", gl10, GL10.jstatic_GL_TEXTURE_2D(), 0, this, 0, TRUE)
            JR.send(gl10, "jm_glDisable_1", GL10.jstatic_GL_TEXTURE_2D())
            JR.send(OpenGLLogUtil.jm_getInstance_0(), "jm_logError_2", gl10, this)
        }
}
JR.defineMethod(OpenGLESGL11VBOImage.jclass, "jm_set_1", OpenGLESGL11VBOImage.jvm_set_1)

OpenGLESGL11VBOImage.jvm_drawRegion_9 <- function(this, gl, viewHeight, x_src, y_src, width, height, x, y, z) {
        JR.aset(this$regionRectangleFloatArray, 0, x)
        JR.aset(this$regionRectangleFloatArray, 7, (JR.i32(viewHeight - y)))
        JR.aset(this$regionRectangleFloatArray, 1, JR.aget(this$regionRectangleFloatArray, 7) - height)
        JR.aset(this$regionRectangleFloatArray, 3, x + width)
        JR.aset(this$regionRectangleFloatArray, 4, JR.aget(this$regionRectangleFloatArray, 1))
        JR.aset(this$regionRectangleFloatArray, 6, x)
        JR.aset(this$regionRectangleFloatArray, 9, JR.aget(this$regionRectangleFloatArray, 3))
        JR.aset(this$regionRectangleFloatArray, 10, JR.aget(this$regionRectangleFloatArray, 7))
        JR.aset(this$regionTextureRectangleFloatArray, 0, x_src / JR.send(this, "jm_getWidth_0"))
        JR.aset(this$regionTextureRectangleFloatArray, 1, (y_src + height) / JR.send(this, "jm_getHeight_0"))
        JR.aset(this$regionTextureRectangleFloatArray, 2, (x_src + width) / JR.send(this, "jm_getWidth_0"))
        JR.aset(this$regionTextureRectangleFloatArray, 3, JR.aget(this$regionTextureRectangleFloatArray, 1))
        JR.aset(this$regionTextureRectangleFloatArray, 4, JR.aget(this$regionTextureRectangleFloatArray, 0))
        JR.aset(this$regionTextureRectangleFloatArray, 5, y_src / JR.send(this, "jm_getHeight_0"))
        JR.aset(this$regionTextureRectangleFloatArray, 6, JR.aget(this$regionTextureRectangleFloatArray, 2))
        JR.aset(this$regionTextureRectangleFloatArray, 7, JR.aget(this$regionTextureRectangleFloatArray, 5))
        JR.send(this$glUtil, "jm_position_2", this$regionRectangleVertexFloatBuffer, 0)
        JR.send(gl, "jm_glVertexPointer_4", 3, GL10.jstatic_GL_FLOAT(), 0, this$regionRectangleVertexFloatBuffer)
        JR.send(gl, "jm_glEnableClientState_1", GL10.jstatic_GL_VERTEX_ARRAY())
        JR.send(gl, "jm_glEnable_1", GL10.jstatic_GL_TEXTURE_2D())
        JR.send(gl, "jm_glBindTexture_2", GL10.jstatic_GL_TEXTURE_2D(), JR.get(this$openGLESImageProperties, "textureID"))
        JR.send(gl, "jm_glEnableClientState_1", GL10.jstatic_GL_TEXTURE_COORD_ARRAY())
        JR.send(this$glUtil, "jm_position_2", this$regionTextureVertexFloatBuffer, 0)
        JR.send(gl, "jm_glTexCoordPointer_4", 2, GL10.jstatic_GL_FLOAT(), 0, this$regionTextureVertexFloatBuffer)
        JR.send(gl, "jm_glDrawArrays_3", GL10.jstatic_GL_TRIANGLE_STRIP(), 0, 4)
        JR.send(gl, "jm_glDisableClientState_1", GL10.jstatic_GL_VERTEX_ARRAY())
        JR.send(gl, "jm_glDisableClientState_1", GL10.jstatic_GL_TEXTURE_COORD_ARRAY())
        JR.send(gl, "jm_glDisable_1", GL10.jstatic_GL_TEXTURE_2D())
}
JR.defineMethod(OpenGLESGL11VBOImage.jclass, "jm_drawRegion_9", OpenGLESGL11VBOImage.jvm_drawRegion_9)

OpenGLESGL11VBOImage.jvm_draw_4 <- function(this, gl, x, y, z) {
        JR.aset(this$regionRectangleFloatArray, 0, x)
        JR.aset(this$regionRectangleFloatArray, 7, (JR.i32(JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_getLastHeight_0") - y)))
        JR.aset(this$regionRectangleFloatArray, 1, JR.aget(this$regionRectangleFloatArray, 7) - JR.send(this, "jm_getHeight_0"))
        JR.aset(this$regionRectangleFloatArray, 3, (JR.i32(x + JR.send(this, "jm_getWidth_0"))))
        JR.aset(this$regionRectangleFloatArray, 4, JR.aget(this$regionRectangleFloatArray, 1))
        JR.aset(this$regionRectangleFloatArray, 6, x)
        JR.aset(this$regionRectangleFloatArray, 9, JR.aget(this$regionRectangleFloatArray, 3))
        JR.aset(this$regionRectangleFloatArray, 10, JR.aget(this$regionRectangleFloatArray, 7))
        JR.send(this$glUtil, "jm_position_2", this$regionRectangleVertexFloatBuffer, 0)
        JR.send(gl, "jm_glVertexPointer_4", 3, GL10.jstatic_GL_FLOAT(), 0, this$regionRectangleVertexFloatBuffer)
        JR.send(gl, "jm_glEnableClientState_1", GL10.jstatic_GL_VERTEX_ARRAY())
        JR.send(gl, "jm_glEnable_1", GL10.jstatic_GL_TEXTURE_2D())
        JR.send(gl, "jm_glBindTexture_2", GL10.jstatic_GL_TEXTURE_2D(), JR.get(this$openGLESImageProperties, "textureID"))
        JR.send(gl, "jm_glEnableClientState_1", GL10.jstatic_GL_TEXTURE_COORD_ARRAY())
        JR.send(this$glUtil, "jm_position_2", this$textureVertexFloatBuffer, 0)
        JR.send(gl, "jm_glTexCoordPointer_4", 2, GL10.jstatic_GL_FLOAT(), 0, this$textureVertexFloatBuffer)
        JR.send(gl, "jm_glDrawArrays_3", GL10.jstatic_GL_TRIANGLE_STRIP(), 0, 4)
        JR.send(gl, "jm_glDisableClientState_1", GL10.jstatic_GL_VERTEX_ARRAY())
        JR.send(gl, "jm_glDisableClientState_1", GL10.jstatic_GL_TEXTURE_COORD_ARRAY())
        JR.send(gl, "jm_glDisable_1", GL10.jstatic_GL_TEXTURE_2D())
}
JR.defineMethod(OpenGLESGL11VBOImage.jclass, "jm_draw_4", OpenGLESGL11VBOImage.jvm_draw_4)



