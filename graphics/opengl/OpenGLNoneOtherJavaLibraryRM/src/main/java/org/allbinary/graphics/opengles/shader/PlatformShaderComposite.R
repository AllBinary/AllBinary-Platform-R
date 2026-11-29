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

PlatformShaderComposite.jclass <- JR.newClass("PlatformShaderComposite", function() ShaderComposite.jclass, function() list(),
    list(), FALSE)
PlatformShaderComposite.jclinitDone <- FALSE
PlatformShaderComposite.jclinit <- function() {
    if (!PlatformShaderComposite.jclinitDone) {
        PlatformShaderComposite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PlatformShaderComposite.jfields <- function(this) {
    invisible(NULL)
}

PlatformShaderComposite.jinit_7 <- function(this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor) {
        ShaderComposite.jinit_8(this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, NullOpenGLProcessorFactory.jm_getInstance_0())
        PlatformShaderComposite.jfields(this)
    invisible(this)
}
PlatformShaderComposite.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(PlatformShaderComposite.jclass); PlatformShaderComposite.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }



