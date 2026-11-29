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

OpenGLImageFactory.jclass <- JR.newClass("OpenGLImageFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLImageFactory.jcell_NULL_OPENGL_IMAGE_FACTORY <- NULL
OpenGLImageFactory.jclinitDone <- FALSE
OpenGLImageFactory.jclinit <- function() {
    if (!OpenGLImageFactory.jclinitDone) {
        OpenGLImageFactory.jclinitDone <<- TRUE
        OpenGLImageFactory.jcell_NULL_OPENGL_IMAGE_FACTORY <<- OpenGLImageFactory.jnew_0()
    }
    invisible(NULL)
}
OpenGLImageFactory.jstatic_NULL_OPENGL_IMAGE_FACTORY <- function() { OpenGLImageFactory.jclinit(); OpenGLImageFactory.jcell_NULL_OPENGL_IMAGE_FACTORY }
OpenGLImageFactory.jsetstatic_NULL_OPENGL_IMAGE_FACTORY <- function(jvalue) { OpenGLImageFactory.jclinit(); OpenGLImageFactory.jcell_NULL_OPENGL_IMAGE_FACTORY <<- jvalue; invisible(jvalue) }

OpenGLImageFactory.jfields <- function(this) {
    invisible(NULL)
}
OpenGLImageFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLImageFactory.jfields(this)
    invisible(this)
}
OpenGLImageFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLImageFactory.jclass); OpenGLImageFactory.jinit_0(this); this }

OpenGLImageFactory.jvm_getInstance_3 <- function(this, image, bitmapFactory, textureFactory) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLImageFactory.jclass, "jm_getInstance_3", OpenGLImageFactory.jvm_getInstance_3)



