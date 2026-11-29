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

AppRendererShaderUpdaterFactory.jclass <- JR.newClass("AppRendererShaderUpdaterFactory", function() ShaderUpdater.jclass, function() list(),
    list(NULL_SHADER_COMPOSITE_ARRAY = NULL, shaderCompositeArray = NULL, shaderOpenGLProcessorArray = NULL), FALSE)
AppRendererShaderUpdaterFactory.jcell_instanceC <- NULL
AppRendererShaderUpdaterFactory.jclinitDone <- FALSE
AppRendererShaderUpdaterFactory.jclinit <- function() {
    if (!AppRendererShaderUpdaterFactory.jclinitDone) {
        AppRendererShaderUpdaterFactory.jclinitDone <<- TRUE
        AppRendererShaderUpdaterFactory.jcell_instanceC <<- AppRendererShaderUpdaterFactory.jnew_0()
    }
    invisible(NULL)
}
AppRendererShaderUpdaterFactory.jstatic_instanceC <- function() { AppRendererShaderUpdaterFactory.jclinit(); AppRendererShaderUpdaterFactory.jcell_instanceC }
AppRendererShaderUpdaterFactory.jsetstatic_instanceC <- function(jvalue) { AppRendererShaderUpdaterFactory.jclinit(); AppRendererShaderUpdaterFactory.jcell_instanceC <<- jvalue; invisible(jvalue) }

AppRendererShaderUpdaterFactory.jfields <- function(this) {
    this$NULL_SHADER_COMPOSITE_ARRAY <- JR.newArray(NULL, 0)
    this$shaderCompositeArray <- this$NULL_SHADER_COMPOSITE_ARRAY
    this$shaderOpenGLProcessorArray <- JR.newArray(NULL, 0)
    invisible(NULL)
}
AppRendererShaderUpdaterFactory.jinit_0 <- function(this) {
    ShaderUpdater.jinit_0(this)
    AppRendererShaderUpdaterFactory.jfields(this)
    invisible(this)
}
AppRendererShaderUpdaterFactory.jnew_0 <- function() { this <- JR.newObject(AppRendererShaderUpdaterFactory.jclass); AppRendererShaderUpdaterFactory.jinit_0(this); this }

AppRendererShaderUpdaterFactory.jm_getInstance_0 <- function() {
        return(AppRendererShaderUpdaterFactory.jstatic_instanceC())
}

AppRendererShaderUpdaterFactory.jvm_getTestShaders_0 <- function(this) {
        return(this$shaderOpenGLProcessorArray)
}
JR.defineMethod(AppRendererShaderUpdaterFactory.jclass, "jm_getTestShaders_0", AppRendererShaderUpdaterFactory.jvm_getTestShaders_0)

AppRendererShaderUpdaterFactory.jvm_setShaderComposite_1 <- function(this, object3d) {
}
JR.defineMethod(AppRendererShaderUpdaterFactory.jclass, "jm_setShaderComposite_1", AppRendererShaderUpdaterFactory.jvm_setShaderComposite_1)



