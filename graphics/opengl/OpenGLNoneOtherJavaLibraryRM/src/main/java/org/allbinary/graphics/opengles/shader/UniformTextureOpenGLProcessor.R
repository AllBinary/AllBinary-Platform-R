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

UniformTextureOpenGLProcessor.jclass <- JR.newClass("UniformTextureOpenGLProcessor", function() OpenGLObject3dProcessor.jclass, function() list(),
    list(), FALSE)
UniformTextureOpenGLProcessor.jclinitDone <- FALSE
UniformTextureOpenGLProcessor.jclinit <- function() {
    if (!UniformTextureOpenGLProcessor.jclinitDone) {
        UniformTextureOpenGLProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UniformTextureOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

UniformTextureOpenGLProcessor.jinit_2 <- function(this, shaderComposite, handleIndex) {
    OpenGLObject3dProcessor.jinit_0(this)
    UniformTextureOpenGLProcessor.jfields(this)
    invisible(this)
}
UniformTextureOpenGLProcessor.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(UniformTextureOpenGLProcessor.jclass); UniformTextureOpenGLProcessor.jinit_2(this, jp1, jp2); this }

UniformTextureOpenGLProcessor.jvm_process_3 <- function(this, gl, unused, index) {
}
JR.defineMethod(UniformTextureOpenGLProcessor.jclass, "jm_process_3", UniformTextureOpenGLProcessor.jvm_process_3)



