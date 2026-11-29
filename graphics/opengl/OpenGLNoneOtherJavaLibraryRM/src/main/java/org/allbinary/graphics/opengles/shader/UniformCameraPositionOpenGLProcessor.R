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

UniformCameraPositionOpenGLProcessor.jclass <- JR.newClass("UniformCameraPositionOpenGLProcessor", function() OpenGLObject3dProcessor.jclass, function() list(),
    list(), FALSE)
UniformCameraPositionOpenGLProcessor.jclinitDone <- FALSE
UniformCameraPositionOpenGLProcessor.jclinit <- function() {
    if (!UniformCameraPositionOpenGLProcessor.jclinitDone) {
        UniformCameraPositionOpenGLProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UniformCameraPositionOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

UniformCameraPositionOpenGLProcessor.jinit_2 <- function(this, shaderComposite, handleIndex) {
    OpenGLObject3dProcessor.jinit_0(this)
    UniformCameraPositionOpenGLProcessor.jfields(this)
    invisible(this)
}
UniformCameraPositionOpenGLProcessor.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(UniformCameraPositionOpenGLProcessor.jclass); UniformCameraPositionOpenGLProcessor.jinit_2(this, jp1, jp2); this }

UniformCameraPositionOpenGLProcessor.jvm_process_2 <- function(this, gl, anyType) {
}
JR.defineMethod(UniformCameraPositionOpenGLProcessor.jclass, "jm_process_2", UniformCameraPositionOpenGLProcessor.jvm_process_2)



