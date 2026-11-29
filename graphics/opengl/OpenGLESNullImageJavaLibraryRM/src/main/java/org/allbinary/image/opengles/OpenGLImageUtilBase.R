# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

OpenGLImageUtilBase.jclass <- JR.newClass("OpenGLImageUtilBase", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLImageUtilBase.jclinitDone <- FALSE
OpenGLImageUtilBase.jclinit <- function() {
    if (!OpenGLImageUtilBase.jclinitDone) {
        OpenGLImageUtilBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLImageUtilBase.jfields <- function(this) {
    invisible(NULL)
}
OpenGLImageUtilBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLImageUtilBase.jfields(this)
    invisible(this)
}
OpenGLImageUtilBase.jnew_0 <- function() { this <- JR.newObject(OpenGLImageUtilBase.jclass); OpenGLImageUtilBase.jinit_0(this); this }

OpenGLImageUtilBase.jvm_paint_3 <- function(this, alphaBitmap, originalBitmap, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLImageUtilBase.jclass, "jm_paint_3", OpenGLImageUtilBase.jvm_paint_3)

OpenGLImageUtilBase.jvm_paint_4 <- function(this, colorBitmap, originalBitmap, alpha, basicColor) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLImageUtilBase.jclass, "jm_paint_4", OpenGLImageUtilBase.jvm_paint_4)

OpenGLImageUtilBase.jvm_createImage_1 <- function(this, name) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLImageUtilBase.jclass, "jm_createImage_1", OpenGLImageUtilBase.jvm_createImage_1)

OpenGLImageUtilBase.jvm_createImageFromInputStream_1 <- function(this, inputStream) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(OpenGLImageUtilBase.jclass, "jm_createImageFromInputStream_1", OpenGLImageUtilBase.jvm_createImageFromInputStream_1)



