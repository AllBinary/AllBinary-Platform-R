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

ShaderComposite.jclass <- JR.newClass("ShaderComposite", function() JObject.jclass, function() list(),
    list(disableProgramShaderOpenGLProcessor = NULL, requiresOpenGLVersion = NULL, shaderArray = NULL, shaderInitializer = NULL, compositeShaderUpdater = NULL, modelViewProjection = NULL, colorOpenGLProcessor = NULL, vertexOpenGLProcessor = NULL, useProgramShaderOpenGLProcessor = NULL, shaderMatrixOpenGLProcessor = NULL, colorEnableVertexAttribArrayOpenGLProcessor = NULL, normalEnableVertexAttribArrayOpenGLProcessor = NULL, vertexEnableVertexAttribArrayOpenGLProcessor = NULL, textureEnableVertexAttribArrayOpenGLProcessor = NULL, colorDisableVertexAttribArrayOpenGLProcessor = NULL, normalDisableVertexAttribArrayOpenGLProcessor = NULL, vertexDisableVertexAttribArrayOpenGLProcessor = NULL, textureDisableVertexAttribArrayOpenGLProcessor = NULL, uniformLightPositionOpenGLProcessor = NULL, uniformLightColorOpenGLProcessor = NULL, uniformCameraPositionOpenGLProcessor = NULL, uniformTextureUnitOpenGLProcessor = NULL, programHandle = 0), FALSE)
ShaderComposite.jclinitDone <- FALSE
ShaderComposite.jclinit <- function() {
    if (!ShaderComposite.jclinitDone) {
        ShaderComposite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShaderComposite.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$useProgramShaderOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    this$shaderMatrixOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    this$colorEnableVertexAttribArrayOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    this$normalEnableVertexAttribArrayOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    this$vertexEnableVertexAttribArrayOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    this$textureEnableVertexAttribArrayOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    this$colorDisableVertexAttribArrayOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    this$normalDisableVertexAttribArrayOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    this$vertexDisableVertexAttribArrayOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    this$textureDisableVertexAttribArrayOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    this$uniformLightPositionOpenGLProcessor <- NullOpenGLTextureProcessor.jm_getInstance_0()
    this$uniformLightColorOpenGLProcessor <- NullOpenGLTextureProcessor.jm_getInstance_0()
    this$uniformCameraPositionOpenGLProcessor <- NullOpenGLTextureProcessor.jm_getInstance_0()
    this$uniformTextureUnitOpenGLProcessor <- NullOpenGLTextureProcessor.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ShaderComposite.jinit_8 <- function(this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor) {
    JObject.jinit_0(this)
    ShaderComposite.jfields(this)
        this$requiresOpenGLVersion <- requiresOpenGLVersion
        this$shaderArray <- shaderArray
        this$shaderInitializer <- shaderInitializer
        this$compositeShaderUpdater <- compositeShaderUpdater
        this$modelViewProjection <- modelViewProjection
        this$colorOpenGLProcessor <- colorOpenGLProcessor
        this$vertexOpenGLProcessor <- vertexOpenGLProcessor
        this$disableProgramShaderOpenGLProcessor <- disableProgramShaderOpenGLProcessor
    invisible(this)
}
ShaderComposite.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(ShaderComposite.jclass); ShaderComposite.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }

ShaderComposite.jvm_init_1 <- function(this, gl) {
        this$programHandle <- JR.send(this$shaderInitializer, "jm_init_3", gl, this$shaderArray, JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0"))
}
JR.defineMethod(ShaderComposite.jclass, "jm_init_1", ShaderComposite.jvm_init_1)



