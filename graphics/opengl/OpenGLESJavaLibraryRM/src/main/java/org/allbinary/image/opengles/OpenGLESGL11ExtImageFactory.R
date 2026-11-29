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

OpenGLESGL11ExtImageFactory.jclass <- JR.newClass("OpenGLESGL11ExtImageFactory", function() OpenGLImageFactory.jclass, function() list(),
    list(), FALSE)
OpenGLESGL11ExtImageFactory.jclinitDone <- FALSE
OpenGLESGL11ExtImageFactory.jclinit <- function() {
    if (!OpenGLESGL11ExtImageFactory.jclinitDone) {
        OpenGLESGL11ExtImageFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLESGL11ExtImageFactory.jfields <- function(this) {
    invisible(NULL)
}
OpenGLESGL11ExtImageFactory.jinit_0 <- function(this) {
    OpenGLImageFactory.jinit_0(this)
    OpenGLESGL11ExtImageFactory.jfields(this)
    invisible(this)
}
OpenGLESGL11ExtImageFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLESGL11ExtImageFactory.jclass); OpenGLESGL11ExtImageFactory.jinit_0(this); this }

OpenGLESGL11ExtImageFactory.jvm_getInstance_3 <- function(this, image, bitmapFactory, textureFactory) {
        return(OpenGLESGL11ExtImage.jnew_3(image, bitmapFactory, textureFactory))
}
JR.defineMethod(OpenGLESGL11ExtImageFactory.jclass, "jm_getInstance_3", OpenGLESGL11ExtImageFactory.jvm_getInstance_3)



