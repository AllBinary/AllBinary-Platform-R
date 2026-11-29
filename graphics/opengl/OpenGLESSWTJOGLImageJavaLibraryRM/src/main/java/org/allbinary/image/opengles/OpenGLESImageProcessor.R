# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

OpenGLESImageProcessor.jclass <- JR.newClass("OpenGLESImageProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLESImageProcessor.jcell_instance <- NULL
OpenGLESImageProcessor.jclinitDone <- FALSE
OpenGLESImageProcessor.jclinit <- function() {
    if (!OpenGLESImageProcessor.jclinitDone) {
        OpenGLESImageProcessor.jclinitDone <<- TRUE
        OpenGLESImageProcessor.jcell_instance <<- OpenGLESImageProcessor.jnew_0()
    }
    invisible(NULL)
}
OpenGLESImageProcessor.jstatic_instance <- function() { OpenGLESImageProcessor.jclinit(); OpenGLESImageProcessor.jcell_instance }
OpenGLESImageProcessor.jsetstatic_instance <- function(jvalue) { OpenGLESImageProcessor.jclinit(); OpenGLESImageProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLESImageProcessor.jfields <- function(this) {
    invisible(NULL)
}
OpenGLESImageProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLESImageProcessor.jfields(this)
    invisible(this)
}
OpenGLESImageProcessor.jnew_0 <- function() { this <- JR.newObject(OpenGLESImageProcessor.jclass); OpenGLESImageProcessor.jinit_0(this); this }

OpenGLESImageProcessor.jm_getInstance_0 <- function() {
        return(OpenGLESImageProcessor.jstatic_instance())
}

OpenGLESImageProcessor.jvm_translate_3 <- function(this, gl, translateX, translateY) {
        JR.send(gl, "jm_glTranslatef_3", translateX, translateY, 0)
}
JR.defineMethod(OpenGLESImageProcessor.jclass, "jm_translate_3", OpenGLESImageProcessor.jvm_translate_3)

OpenGLESImageProcessor.jvm_rotate_2 <- function(this, gl, angle) {
        JR.send(gl, "jm_glRotatef_4", -angle, 0, 0, 1)
}
JR.defineMethod(OpenGLESImageProcessor.jclass, "jm_rotate_2", OpenGLESImageProcessor.jvm_rotate_2)

OpenGLESImageProcessor.jvm_scale_3 <- function(this, gl, scaleX, scaleY) {
        JR.send(gl, "jm_glScalef_3", scaleX, scaleY, 1)
}
JR.defineMethod(OpenGLESImageProcessor.jclass, "jm_scale_3", OpenGLESImageProcessor.jvm_scale_3)

OpenGLESImageProcessor.jvm_colorMask_5 <- function(this, gl, red, green, blue, alpha) {
}
JR.defineMethod(OpenGLESImageProcessor.jclass, "jm_colorMask_5", OpenGLESImageProcessor.jvm_colorMask_5)



