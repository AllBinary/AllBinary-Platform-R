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

LoadedShaderManager.jclass <- JR.newClass("LoadedShaderManager", function() JObject.jclass, function() list(),
    list(), FALSE)
LoadedShaderManager.jcell_instance <- NULL
LoadedShaderManager.jclinitDone <- FALSE
LoadedShaderManager.jclinit <- function() {
    if (!LoadedShaderManager.jclinitDone) {
        LoadedShaderManager.jclinitDone <<- TRUE
        LoadedShaderManager.jcell_instance <<- ShaderManager.jnew_2(JR.i32(-1), JR.i32(-1))
    }
    invisible(NULL)
}
LoadedShaderManager.jstatic_instance <- function() { LoadedShaderManager.jclinit(); LoadedShaderManager.jcell_instance }
LoadedShaderManager.jsetstatic_instance <- function(jvalue) { LoadedShaderManager.jclinit(); LoadedShaderManager.jcell_instance <<- jvalue; invisible(jvalue) }

LoadedShaderManager.jfields <- function(this) {
    invisible(NULL)
}
LoadedShaderManager.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LoadedShaderManager.jfields(this)
    invisible(this)
}
LoadedShaderManager.jnew_0 <- function() { this <- JR.newObject(LoadedShaderManager.jclass); LoadedShaderManager.jinit_0(this); this }

LoadedShaderManager.jm_getInstance_0 <- function() {
        return(LoadedShaderManager.jstatic_instance())
}



