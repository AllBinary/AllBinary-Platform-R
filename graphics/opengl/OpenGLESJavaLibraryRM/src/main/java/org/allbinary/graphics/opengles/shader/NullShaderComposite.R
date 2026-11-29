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

NullShaderComposite.jclass <- JR.newClass("NullShaderComposite", function() ShaderComposite.jclass, function() list(),
    list(), FALSE)
NullShaderComposite.jcell_instance <- NULL
NullShaderComposite.jclinitDone <- FALSE
NullShaderComposite.jclinit <- function() {
    if (!NullShaderComposite.jclinitDone) {
        NullShaderComposite.jclinitDone <<- TRUE
        NullShaderComposite.jcell_instance <<- local({
        jaclass <- JR.newClass("NullShaderComposite$Anonymous", function() NullShaderComposite.jclass, function() list(), list(), FALSE)
        JR.defineMethod(jaclass, "jm_init_1", function(this, gl) {
})
        jself <- JR.newObject(jaclass)
        jself$.jouter <- NULL
        NullShaderComposite.jinit_8(jself, JR.get(OpenGLCapabilities.jm_getInstance_0(), "VERSION_2_0"), JR.arrayOf(list(), Shader.jnew_0(), Shader.jnew_0()), CompositeShaderUpdater.jm_getInstance_0(), ShaderInitializer.jm_getInstance_0(), ModelViewProjection.jm_getInstance_0(), NullOpenGLProcessorFactory.jm_getInstance_0(), NullOpenGLProcessorFactory.jm_getInstance_0(), NullOpenGLProcessorFactory.jm_getInstance_0())
        jself
    })
    }
    invisible(NULL)
}
NullShaderComposite.jstatic_instance <- function() { NullShaderComposite.jclinit(); NullShaderComposite.jcell_instance }
NullShaderComposite.jsetstatic_instance <- function(jvalue) { NullShaderComposite.jclinit(); NullShaderComposite.jcell_instance <<- jvalue; invisible(jvalue) }

NullShaderComposite.jfields <- function(this) {
    invisible(NULL)
}

NullShaderComposite.jinit_8 <- function(this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor) {
        ShaderComposite.jinit_8(this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
        NullShaderComposite.jfields(this)
        this$useProgramShaderOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    invisible(this)
}
NullShaderComposite.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(NullShaderComposite.jclass); NullShaderComposite.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }

NullShaderComposite.jm_getInstance_0 <- function() {
        return(NullShaderComposite.jstatic_instance())
}



