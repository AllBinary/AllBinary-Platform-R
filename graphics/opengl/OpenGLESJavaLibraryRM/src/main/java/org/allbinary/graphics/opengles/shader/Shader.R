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

Shader.jclass <- JR.newClass("Shader", function() JObject.jclass, function() list(),
    list(shaderName = NULL, shaderStringList = NULL, shaderAsString = NULL, shaderHandle = 0), FALSE)
Shader.jclinitDone <- FALSE
Shader.jclinit <- function() {
    if (!Shader.jclinitDone) {
        Shader.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Shader.jfields <- function(this) {
    this$shaderName <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$shaderStringList <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
    this$shaderAsString <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
    invisible(NULL)
}
Shader.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Shader.jfields(this)
    invisible(this)
}
Shader.jnew_0 <- function() { this <- JR.newObject(Shader.jclass); Shader.jinit_0(this); this }



