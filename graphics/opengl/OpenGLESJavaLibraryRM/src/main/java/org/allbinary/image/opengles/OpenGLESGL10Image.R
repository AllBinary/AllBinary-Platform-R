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

OpenGLESGL10Image.jclass <- JR.newClass("OpenGLESGL10Image", function() OpenGLESImage.jclass, function() list(),
    list(textureVertexFloatBuffer = NULL, realOpenGLESImageDraw = NULL, openGLESImageDraw = NULL), FALSE)
OpenGLESGL10Image.jclinitDone <- FALSE
OpenGLESGL10Image.jclinit <- function() {
    if (!OpenGLESGL10Image.jclinitDone) {
        OpenGLESGL10Image.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLESGL10Image.jfields <- function(this) {
    this$textureVertexFloatBuffer <- JR.send(JR.send(ByteBuffer.jm_allocateDirect_1(JR.imul(JR.imul(4, 4), 2)), "jm_order_1", ByteOrder.jm_nativeOrder_0()), "jm_asFloatBuffer_0")
    this$realOpenGLESImageDraw <- local({
        jaclass <- JR.newClass("OpenGLESGL10Image$Anonymous", function() OpenGLESImageDraw.jclass, function() list(), list(), FALSE)
            glUtil <- NULL
            displayInfoSingleton <- NULL
            textureVertexFloatBuffer <- NULL
            regionTextureRectangleFloatArray <- NULL
            regionTextureVertexFloatBuffer <- NULL
            regionRectangleFloatArray <- NULL
            regionRectangleVertexFloatBuffer <- NULL
            openGLESImageProperties <- NULL
        JR.defineMethod(jaclass, "jm_drawRegion_9", function(this, gl, viewHeight, x_src, y_src, width, height, x, y, z) {
            imageWidth <- JR.send(this, "jm_getWidth_0")
            imageHeight <- JR.send(this, "jm_getHeight_0")
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 7, viewHeight)
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 1, JR.i32(JR.aget(JR.get(this, "regionRectangleFloatArray"), 7) - height))
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 3, width)
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 4, JR.aget(JR.get(this, "regionRectangleFloatArray"), 1))
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 9, JR.aget(JR.get(this, "regionRectangleFloatArray"), 3))
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 10, JR.aget(JR.get(this, "regionRectangleFloatArray"), 7))
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 0, JR.idiv(x_src, imageWidth))
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 1, JR.idiv((JR.i32(y_src + height)), imageHeight))
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 2, JR.idiv((JR.i32(x_src + width)), imageWidth))
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 3, JR.aget(JR.get(this, "regionTextureRectangleFloatArray"), 1))
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 4, JR.aget(JR.get(this, "regionTextureRectangleFloatArray"), 0))
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 5, JR.idiv(y_src, imageHeight))
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 6, JR.aget(JR.get(this, "regionTextureRectangleFloatArray"), 2))
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 7, JR.aget(JR.get(this, "regionTextureRectangleFloatArray"), 5))
            u_center <- (JR.i32(JR.aget(JR.get(this, "regionTextureRectangleFloatArray"), 0) + JR.aget(JR.get(this, "regionTextureRectangleFloatArray"), 2))) / 2.0
            v_center <- (JR.i32(JR.aget(JR.get(this, "regionTextureRectangleFloatArray"), 5) + JR.aget(JR.get(this, "regionTextureRectangleFloatArray"), 1))) / 2.0
            JR.send(JR.get(this, "glUtil"), "jm_rotateUVs_4", JR.get(this, "regionTextureRectangleFloatArray"), (JR.i32(-JR.get(JR.get(this, "openGLESImageProperties"), "angle"))), u_center, v_center)
            JR.send(gl, "jm_glPushMatrix_0")
            imageProcessor <- JR.get(this$.jouter, "imageProcessor")
            JR.send(JR.get(this$.jouter, "openGLESImageTranslate"), "jm_translate_4", gl, this$.jouter, x, (JR.i32(-y)))
            JR.send(imageProcessor, "jm_scale_3", gl, JR.get(JR.get(this, "openGLESImageProperties"), "scaleX"), JR.get(JR.get(this, "openGLESImageProperties"), "scaleY"))
            JR.send(imageProcessor, "jm_colorMask_5", gl, JR.get(JR.get(this, "openGLESImageProperties"), "redf"), JR.get(JR.get(this, "openGLESImageProperties"), "greenf"), JR.get(JR.get(this, "openGLESImageProperties"), "bluef"), JR.get(JR.get(this, "openGLESImageProperties"), "alphaf"))
            JR.send(JR.get(this$.jouter, "openGLESImageTranslate"), "jm_translate2_2", gl, this$.jouter)
            JR.send(JR.get(this, "regionRectangleVertexFloatBuffer"), "jm_put_1", JR.get(this, "regionRectangleFloatArray"))
            JR.send(JR.get(this, "glUtil"), "jm_position_2", JR.get(this, "regionRectangleVertexFloatBuffer"), 0)
            JR.send(gl, "jm_glVertexPointer_4", 3, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, "regionRectangleVertexFloatBuffer"))
            JR.send(gl, "jm_glEnableClientState_1", GL10.jstatic_GL_VERTEX_ARRAY())
            JR.send(gl, "jm_glEnable_1", GL10.jstatic_GL_TEXTURE_2D())
            JR.send(gl, "jm_glBindTexture_2", GL10.jstatic_GL_TEXTURE_2D(), JR.get(JR.get(this, "openGLESImageProperties"), "textureID"))
            JR.send(gl, "jm_glEnableClientState_1", GL10.jstatic_GL_TEXTURE_COORD_ARRAY())
            JR.send(JR.get(this, "regionTextureVertexFloatBuffer"), "jm_put_1", JR.get(this, "regionTextureRectangleFloatArray"))
            JR.send(JR.get(this, "glUtil"), "jm_position_2", JR.get(this, "regionTextureVertexFloatBuffer"), 0)
            JR.send(gl, "jm_glTexCoordPointer_4", 2, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, "regionTextureVertexFloatBuffer"))
            JR.send(gl, "jm_glDrawArrays_3", GL10.jstatic_GL_TRIANGLE_STRIP(), 0, 4)
            JR.send(gl, "jm_glDisableClientState_1", GL10.jstatic_GL_VERTEX_ARRAY())
            JR.send(gl, "jm_glDisableClientState_1", GL10.jstatic_GL_TEXTURE_COORD_ARRAY())
            JR.send(gl, "jm_glDisable_1", GL10.jstatic_GL_TEXTURE_2D())
            JR.send(gl, "jm_glPopMatrix_0")
})
        JR.defineMethod(jaclass, "jm_draw_4", function(this, gl, x, y, z) {
            width <- JR.send(this, "jm_getWidth_0")
            height <- JR.send(this, "jm_getHeight_0")
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 7, JR.send(JR.get(this, "displayInfoSingleton"), "jm_getLastHeight_0"))
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 1, JR.i32(JR.aget(JR.get(this, "regionRectangleFloatArray"), 7) - height))
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 3, width)
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 4, JR.aget(JR.get(this, "regionRectangleFloatArray"), 1))
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 9, JR.aget(JR.get(this, "regionRectangleFloatArray"), 3))
            JR.aset(JR.get(this, "regionRectangleFloatArray"), 10, JR.aget(JR.get(this, "regionRectangleFloatArray"), 7))
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 0, 0)
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 1, 1)
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 2, 1)
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 3, 1)
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 4, 0)
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 5, 0)
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 6, 1)
            JR.aset(JR.get(this, "regionTextureRectangleFloatArray"), 7, 0)
            JR.send(gl, "jm_glPushMatrix_0")
            JR.send(JR.get(this$.jouter, "openGLESImageTranslate"), "jm_translate_4", gl, this$.jouter, x, (JR.i32(-y)))
            imageProcessor <- JR.get(this$.jouter, "imageProcessor")
            JR.send(imageProcessor, "jm_scale_3", gl, JR.get(JR.get(this, "openGLESImageProperties"), "scaleX"), JR.get(JR.get(this, "openGLESImageProperties"), "scaleY"))
            JR.send(imageProcessor, "jm_colorMask_5", gl, JR.get(JR.get(this, "openGLESImageProperties"), "redf"), JR.get(JR.get(this, "openGLESImageProperties"), "greenf"), JR.get(JR.get(this, "openGLESImageProperties"), "bluef"), JR.get(JR.get(this, "openGLESImageProperties"), "alphaf"))
            JR.send(JR.get(this$.jouter, "openGLESImageTranslate"), "jm_translate2_2", gl, this$.jouter)
            JR.send(JR.get(this, "regionRectangleVertexFloatBuffer"), "jm_put_1", JR.get(this, "regionRectangleFloatArray"))
            JR.send(JR.get(this, "glUtil"), "jm_position_2", JR.get(this, "regionRectangleVertexFloatBuffer"), 0)
            JR.send(gl, "jm_glVertexPointer_4", 3, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, "regionRectangleVertexFloatBuffer"))
            JR.send(gl, "jm_glEnableClientState_1", GL10.jstatic_GL_VERTEX_ARRAY())
            JR.send(gl, "jm_glEnable_1", GL10.jstatic_GL_TEXTURE_2D())
            JR.send(gl, "jm_glBindTexture_2", GL10.jstatic_GL_TEXTURE_2D(), JR.get(JR.get(this, "openGLESImageProperties"), "textureID"))
            JR.send(gl, "jm_glEnableClientState_1", GL10.jstatic_GL_TEXTURE_COORD_ARRAY())
            JR.send(JR.get(this, "glUtil"), "jm_rotateUVs_4", JR.get(this, "regionTextureRectangleFloatArray"), (JR.i32(-JR.get(JR.get(this, "openGLESImageProperties"), "angle"))), 0.5, 0.5)
            JR.send(JR.get(this, "glUtil"), "jm_position_2", JR.get(this, "textureVertexFloatBuffer"), 0)
            JR.send(JR.get(this, "textureVertexFloatBuffer"), "jm_put_1", JR.get(this, "regionTextureRectangleFloatArray"))
            JR.send(JR.get(this, "glUtil"), "jm_position_2", JR.get(this, "textureVertexFloatBuffer"), 0)
            JR.send(gl, "jm_glTexCoordPointer_4", 2, GL10.jstatic_GL_FLOAT(), 0, JR.get(this, "textureVertexFloatBuffer"))
            JR.send(gl, "jm_glDrawArrays_3", GL10.jstatic_GL_TRIANGLE_STRIP(), 0, 4)
            JR.send(gl, "jm_glDisableClientState_1", GL10.jstatic_GL_VERTEX_ARRAY())
            JR.send(gl, "jm_glDisableClientState_1", GL10.jstatic_GL_TEXTURE_COORD_ARRAY())
            JR.send(gl, "jm_glDisable_1", GL10.jstatic_GL_TEXTURE_2D())
            JR.send(gl, "jm_glPopMatrix_0")
})
        jself <- JR.newObject(jaclass)
        jself$.jouter <- this
        OpenGLESImageDraw.jinit_0(jself)
            glUtil <- GLUtil.jm_getInstance_0()
            displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
            textureVertexFloatBuffer <- JR.get(this$.jouter, "textureVertexFloatBuffer")
            regionTextureRectangleFloatArray <- JR.newArray(0, 8)
            regionTextureVertexFloatBuffer <- JR.send(JR.send(ByteBuffer.jm_allocateDirect_1(JR.imul(JR.imul(4, 4), 2)), "jm_order_1", ByteOrder.jm_nativeOrder_0()), "jm_asFloatBuffer_0")
            regionRectangleFloatArray <- JR.arrayOf(numeric(0), 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
            regionRectangleVertexFloatBuffer <- JR.send(JR.send(ByteBuffer.jm_allocateDirect_1(JR.imul(JR.imul(4, 4), 3)), "jm_order_1", ByteOrder.jm_nativeOrder_0()), "jm_asFloatBuffer_0")
            openGLESImageProperties <- JR.get(this$.jouter, "openGLESImageProperties")
        jself
    })
    this$openGLESImageDraw <- OpenGLESImageDraw.jm_getInstance_0()
    invisible(NULL)
}

OpenGLESGL10Image.jinit_3 <- function(this, image, bitmapFactory, textureFactory) {
        OpenGLESImage.jinit_3(this, image, bitmapFactory, textureFactory)
        OpenGLESGL10Image.jfields(this)
        JR.send(this, "jm_initVertices_0")
    invisible(this)
}
OpenGLESGL10Image.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(OpenGLESGL10Image.jclass); OpenGLESGL10Image.jinit_3(this, jp1, jp2, jp3); this }

OpenGLESGL10Image.jvm_initVertices_0 <- function(this) {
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
JR.defineMethod(OpenGLESGL10Image.jclass, "jm_initVertices_0", OpenGLESGL10Image.jvm_initVertices_0)

OpenGLESGL10Image.jvm_set_1 <- function(this, gl) {
        gl10 <- gl
        if (JR.sendSuper(OpenGLESGL10Image.jclass, this, "jm_initTexture_1", gl10)) {
            JR.send(this$textureFactory, "jm_load_6", gl10, GL10.jstatic_GL_TEXTURE_2D(), 0, this, 0, TRUE)
            JR.send(gl10, "jm_glDisable_1", GL10.jstatic_GL_TEXTURE_2D())
            this$openGLESImageDraw <- this$realOpenGLESImageDraw
            JR.send(OpenGLLogUtil.jm_getInstance_0(), "jm_logError_2", gl10, this)
        }
}
JR.defineMethod(OpenGLESGL10Image.jclass, "jm_set_1", OpenGLESGL10Image.jvm_set_1)

OpenGLESGL10Image.jvm_drawRegion_9 <- function(this, gl, viewHeight, x_src, y_src, width, height, x, y, z) {
        JR.send(this$openGLESImageDraw, "jm_drawRegion_9", gl, viewHeight, x_src, y_src, width, height, x, y, z)
}
JR.defineMethod(OpenGLESGL10Image.jclass, "jm_drawRegion_9", OpenGLESGL10Image.jvm_drawRegion_9)

OpenGLESGL10Image.jvm_draw_4 <- function(this, gl, x, y, z) {
        JR.send(this$openGLESImageDraw, "jm_draw_4", gl, x, y, z)
}
JR.defineMethod(OpenGLESGL10Image.jclass, "jm_draw_4", OpenGLESGL10Image.jvm_draw_4)



