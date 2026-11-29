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
# package org.allbinary.graphics.opengles

OpenGLFeatureFactory.jclass <- JR.newClass("OpenGLFeatureFactory", function() JObject.jclass, function() list(),
    list(OPENGL_OPTIONS = NULL, OPENGL = NULL, OPENGL_SURFACE_VIEW = NULL, OPENGL_2D = NULL, OPENGL_3D = NULL, OPENGL_2D_AND_3D = NULL, OPENGL_AUTO_SELECT = NULL, OPENGL_MINIMUM = NULL, OPENGL_AS_GAME_THREAD = NULL, OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = NULL, IMAGE_COLOR_DEPTH_4444 = NULL, IMAGE_COLOR_DEPTH_8888 = NULL, IMAGE_COLOR_DEPTH_565 = NULL, OPENGL_COLOR_DEPTH_4444 = NULL, OPENGL_COLOR_DEPTH_8888 = NULL, OPENGL_COLOR_DEPTH_565 = NULL, OPENGL_DRAW_TEXTURE = NULL, OPENGL_VERTEX_BUFFER_OBJECT = NULL, OPENGL_SIMPLE_OBJECT3D_PROCESSOR = NULL, OPENGL_COMPLEX_OBJECT3D_PROCESSOR = NULL, OPENGL_SIMPLE_TEXTURE_PROCESSOR = NULL, OPENGL_COMPLEX_TEXTURE_PROCESSOR = NULL), FALSE)
OpenGLFeatureFactory.jcell_instance <- NULL
OpenGLFeatureFactory.jclinitDone <- FALSE
OpenGLFeatureFactory.jclinit <- function() {
    if (!OpenGLFeatureFactory.jclinitDone) {
        OpenGLFeatureFactory.jclinitDone <<- TRUE
        OpenGLFeatureFactory.jcell_instance <<- OpenGLFeatureFactory.jnew_0()
    }
    invisible(NULL)
}
OpenGLFeatureFactory.jstatic_instance <- function() { OpenGLFeatureFactory.jclinit(); OpenGLFeatureFactory.jcell_instance }
OpenGLFeatureFactory.jsetstatic_instance <- function(jvalue) { OpenGLFeatureFactory.jclinit(); OpenGLFeatureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLFeatureFactory.jfields <- function(this) {
    this$OPENGL_OPTIONS <- OpenGLFeature.jnew_1("OpenGL Options")
    this$OPENGL <- OpenGLFeature.jnew_1("OpenGL")
    this$OPENGL_SURFACE_VIEW <- OpenGLFeature.jnew_1("GLSurfaceView")
    this$OPENGL_2D <- OpenGLFeature.jnew_1("OpenGL 2D")
    this$OPENGL_3D <- OpenGLFeature.jnew_1("OpenGL 3D")
    this$OPENGL_2D_AND_3D <- OpenGLFeature.jnew_1("OpenGL 2D/3D")
    this$OPENGL_AUTO_SELECT <- OpenGLFeature.jnew_1("Auto Select")
    this$OPENGL_MINIMUM <- OpenGLFeature.jnew_1("Minimum")
    this$OPENGL_AS_GAME_THREAD <- OpenGLFeature.jnew_1("As game thread")
    this$OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS <- OpenGLFeature.jnew_1("As different threads")
    this$IMAGE_COLOR_DEPTH_4444 <- OpenGLFeature.jnew_1("4444")
    this$IMAGE_COLOR_DEPTH_8888 <- OpenGLFeature.jnew_1("8888")
    this$IMAGE_COLOR_DEPTH_565 <- OpenGLFeature.jnew_1("565")
    this$OPENGL_COLOR_DEPTH_4444 <- OpenGLFeature.jnew_1("4444")
    this$OPENGL_COLOR_DEPTH_8888 <- OpenGLFeature.jnew_1("8888")
    this$OPENGL_COLOR_DEPTH_565 <- OpenGLFeature.jnew_1("565")
    this$OPENGL_DRAW_TEXTURE <- OpenGLFeature.jnew_1("GL_OES_draw_texture")
    this$OPENGL_VERTEX_BUFFER_OBJECT <- OpenGLFeature.jnew_1("vertex_buffer_object")
    this$OPENGL_SIMPLE_OBJECT3D_PROCESSOR <- OpenGLFeature.jnew_1("Simple Object3d Processor")
    this$OPENGL_COMPLEX_OBJECT3D_PROCESSOR <- OpenGLFeature.jnew_1("Complex Object3d Processor")
    this$OPENGL_SIMPLE_TEXTURE_PROCESSOR <- OpenGLFeature.jnew_1("Simple Texture Processor")
    this$OPENGL_COMPLEX_TEXTURE_PROCESSOR <- OpenGLFeature.jnew_1("Complex Texture Processor")
    invisible(NULL)
}

OpenGLFeatureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLFeatureFactory.jfields(this)
    invisible(this)
}
OpenGLFeatureFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLFeatureFactory.jclass); OpenGLFeatureFactory.jinit_0(this); this }

OpenGLFeatureFactory.jm_getInstance_0 <- function() {
        return(OpenGLFeatureFactory.jstatic_instance())
}



