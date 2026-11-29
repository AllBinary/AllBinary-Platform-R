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

OpenGLESGL11VBOImageFactory.jclass <- JR.newClass("OpenGLESGL11VBOImageFactory", function() OpenGLImageFactory.jclass, function() list(),
    list(), FALSE)
OpenGLESGL11VBOImageFactory.jclinitDone <- FALSE
OpenGLESGL11VBOImageFactory.jclinit <- function() {
    if (!OpenGLESGL11VBOImageFactory.jclinitDone) {
        OpenGLESGL11VBOImageFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLESGL11VBOImageFactory.jfields <- function(this) {
    invisible(NULL)
}
OpenGLESGL11VBOImageFactory.jinit_0 <- function(this) {
    OpenGLImageFactory.jinit_0(this)
    OpenGLESGL11VBOImageFactory.jfields(this)
    invisible(this)
}
OpenGLESGL11VBOImageFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLESGL11VBOImageFactory.jclass); OpenGLESGL11VBOImageFactory.jinit_0(this); this }

OpenGLESGL11VBOImageFactory.jvm_getInstance_3 <- function(this, image, bitmapFactory, textureFactory) {
        return(OpenGLESGL10Image.jnew_3(image, bitmapFactory, textureFactory))
}
JR.defineMethod(OpenGLESGL11VBOImageFactory.jclass, "jm_getInstance_3", OpenGLESGL11VBOImageFactory.jvm_getInstance_3)



