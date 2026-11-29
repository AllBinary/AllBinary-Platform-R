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

UniformLightPositionOpenGLProcessor.jclass <- JR.newClass("UniformLightPositionOpenGLProcessor", function() OpenGLObject3dProcessor.jclass, function() list(),
    list(), FALSE)
UniformLightPositionOpenGLProcessor.jclinitDone <- FALSE
UniformLightPositionOpenGLProcessor.jclinit <- function() {
    if (!UniformLightPositionOpenGLProcessor.jclinitDone) {
        UniformLightPositionOpenGLProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UniformLightPositionOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

UniformLightPositionOpenGLProcessor.jinit_2 <- function(this, shaderComposite, handleIndex) {
    OpenGLObject3dProcessor.jinit_0(this)
    UniformLightPositionOpenGLProcessor.jfields(this)
    invisible(this)
}
UniformLightPositionOpenGLProcessor.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(UniformLightPositionOpenGLProcessor.jclass); UniformLightPositionOpenGLProcessor.jinit_2(this, jp1, jp2); this }

UniformLightPositionOpenGLProcessor.jvm_process_2 <- function(this, gl, unused) {
}
JR.defineMethod(UniformLightPositionOpenGLProcessor.jclass, "jm_process_2", UniformLightPositionOpenGLProcessor.jvm_process_2)



