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

OpenGLESDeviceImageTranslate.jclass <- JR.newClass("OpenGLESDeviceImageTranslate", function() OpenGLESImageTranslate.jclass, function() list(),
    list(translateX = 0, translateY = 0, translateX2 = 0, translateY2 = 0), FALSE)
OpenGLESDeviceImageTranslate.jclinitDone <- FALSE
OpenGLESDeviceImageTranslate.jclinit <- function() {
    if (!OpenGLESDeviceImageTranslate.jclinitDone) {
        OpenGLESDeviceImageTranslate.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLESDeviceImageTranslate.jfields <- function(this) {
    this$translateX <- 0.0
    this$translateY <- 0.0
    this$translateX2 <- 0.0
    this$translateY2 <- 0.0
    invisible(NULL)
}
OpenGLESDeviceImageTranslate.jinit_0 <- function(this) {
    OpenGLESImageTranslate.jinit_0(this)
    OpenGLESDeviceImageTranslate.jfields(this)
    invisible(this)
}
OpenGLESDeviceImageTranslate.jnew_0 <- function() { this <- JR.newObject(OpenGLESDeviceImageTranslate.jclass); OpenGLESDeviceImageTranslate.jinit_0(this); this }

OpenGLESDeviceImageTranslate.jvm_translate_4 <- function(this, gl, openGLESImage, x, y) {
        JR.send(JR.get(openGLESImage, "imageProcessor"), "jm_translate_3", gl, this$translateX + (JR.get(JR.get(openGLESImage, "openGLESImageProperties"), "scaleX") * x), this$translateY + (JR.get(JR.get(openGLESImage, "openGLESImageProperties"), "scaleY") * y))
}
JR.defineMethod(OpenGLESDeviceImageTranslate.jclass, "jm_translate_4", OpenGLESDeviceImageTranslate.jvm_translate_4)

OpenGLESDeviceImageTranslate.jvm_translate2_2 <- function(this, gl, openGLESImage) {
        JR.send(JR.get(openGLESImage, "imageProcessor"), "jm_translate_3", gl, this$translateX2, this$translateY2)
}
JR.defineMethod(OpenGLESDeviceImageTranslate.jclass, "jm_translate2_2", OpenGLESDeviceImageTranslate.jvm_translate2_2)



