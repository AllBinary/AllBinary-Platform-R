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

ShaderManager.jclass <- JR.newClass("ShaderManager", function() JObject.jclass, function() list(),
    list(commonStrings = NULL, LOAD_SHADER = NULL, j__VERSION__ = NULL, GL_VERTEX_SHADER = 0, GL_FRAGMENT_SHADER = 0), FALSE)
ShaderManager.jcell_instance <- NULL
ShaderManager.jclinitDone <- FALSE
ShaderManager.jclinit <- function() {
    if (!ShaderManager.jclinitDone) {
        ShaderManager.jclinitDone <<- TRUE
        ShaderManager.jcell_instance <<- ShaderManager.jnew_2(JR.i32(-1), JR.i32(-1))
    }
    invisible(NULL)
}
ShaderManager.jstatic_instance <- function() { ShaderManager.jclinit(); ShaderManager.jcell_instance }
ShaderManager.jsetstatic_instance <- function(jvalue) { ShaderManager.jclinit(); ShaderManager.jcell_instance <<- jvalue; invisible(jvalue) }

ShaderManager.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$LOAD_SHADER <- "loadShader"
    this$j__VERSION__ <- "__VERSION__"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ShaderManager.jinit_2 <- function(this, GL_VERTEX_SHADER, GL_FRAGMENT_SHADER) {
    JObject.jinit_0(this)
    ShaderManager.jfields(this)
        this$GL_VERTEX_SHADER <- GL_VERTEX_SHADER
        this$GL_FRAGMENT_SHADER <- GL_FRAGMENT_SHADER
    invisible(this)
}
ShaderManager.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ShaderManager.jclass); ShaderManager.jinit_2(this, jp1, jp2); this }

ShaderManager.jm_getInstance_0 <- function() {
        return(ShaderManager.jstatic_instance())
}

ShaderManager.jvm_load_4 <- function(this, gl, resource, shaderAsStringArray, shaderType) {
        return(JR.i32(-1))
}
JR.defineMethod(ShaderManager.jclass, "jm_load_4", ShaderManager.jvm_load_4)

ShaderManager.jvm_loadShader_4 <- function(this, gl, resource, stringList, shaderType) {
        return(JR.i32(-1))
}
JR.defineMethod(ShaderManager.jclass, "jm_loadShader_4", ShaderManager.jvm_loadShader_4)



