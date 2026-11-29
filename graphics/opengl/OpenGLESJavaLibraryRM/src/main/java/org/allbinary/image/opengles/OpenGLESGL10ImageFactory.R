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

OpenGLESGL10ImageFactory.jclass <- JR.newClass("OpenGLESGL10ImageFactory", function() OpenGLImageFactory.jclass, function() list(),
    list(), FALSE)
OpenGLESGL10ImageFactory.jclinitDone <- FALSE
OpenGLESGL10ImageFactory.jclinit <- function() {
    if (!OpenGLESGL10ImageFactory.jclinitDone) {
        OpenGLESGL10ImageFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLESGL10ImageFactory.jfields <- function(this) {
    invisible(NULL)
}
OpenGLESGL10ImageFactory.jinit_0 <- function(this) {
    OpenGLImageFactory.jinit_0(this)
    OpenGLESGL10ImageFactory.jfields(this)
    invisible(this)
}
OpenGLESGL10ImageFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLESGL10ImageFactory.jclass); OpenGLESGL10ImageFactory.jinit_0(this); this }

OpenGLESGL10ImageFactory.jvm_getInstance_3 <- function(this, image, bitmapFactory, textureFactory) {
        return(OpenGLESGL10Image.jnew_3(image, bitmapFactory, textureFactory))
}
JR.defineMethod(OpenGLESGL10ImageFactory.jclass, "jm_getInstance_3", OpenGLESGL10ImageFactory.jvm_getInstance_3)



