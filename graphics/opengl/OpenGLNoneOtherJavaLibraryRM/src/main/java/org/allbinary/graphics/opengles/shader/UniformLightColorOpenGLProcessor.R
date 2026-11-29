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
# package org.allbinary.graphics.opengles.shader

UniformLightColorOpenGLProcessor.jclass <- JR.newClass("UniformLightColorOpenGLProcessor", function() OpenGLObject3dProcessor.jclass, function() list(),
    list(), FALSE)
UniformLightColorOpenGLProcessor.jclinitDone <- FALSE
UniformLightColorOpenGLProcessor.jclinit <- function() {
    if (!UniformLightColorOpenGLProcessor.jclinitDone) {
        UniformLightColorOpenGLProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UniformLightColorOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

UniformLightColorOpenGLProcessor.jinit_2 <- function(this, shaderComposite, handleIndex) {
    OpenGLObject3dProcessor.jinit_0(this)
    UniformLightColorOpenGLProcessor.jfields(this)
    invisible(this)
}
UniformLightColorOpenGLProcessor.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(UniformLightColorOpenGLProcessor.jclass); UniformLightColorOpenGLProcessor.jinit_2(this, jp1, jp2); this }

UniformLightColorOpenGLProcessor.jvm_process_2 <- function(this, gl, unused) {
}
JR.defineMethod(UniformLightColorOpenGLProcessor.jclass, "jm_process_2", UniformLightColorOpenGLProcessor.jvm_process_2)



