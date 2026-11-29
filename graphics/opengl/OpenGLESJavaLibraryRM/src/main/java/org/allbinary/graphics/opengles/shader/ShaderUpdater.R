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

ShaderUpdater.jclass <- JR.newClass("ShaderUpdater", function() JObject.jclass, function() list(),
    list(commonStrings = NULL, rendererStrings = NULL), FALSE)
ShaderUpdater.jcell_instance <- NULL
ShaderUpdater.jclinitDone <- FALSE
ShaderUpdater.jclinit <- function() {
    if (!ShaderUpdater.jclinitDone) {
        ShaderUpdater.jclinitDone <<- TRUE
        ShaderUpdater.jcell_instance <<- ShaderUpdater.jnew_0()
    }
    invisible(NULL)
}
ShaderUpdater.jstatic_instance <- function() { ShaderUpdater.jclinit(); ShaderUpdater.jcell_instance }
ShaderUpdater.jsetstatic_instance <- function(jvalue) { ShaderUpdater.jclinit(); ShaderUpdater.jcell_instance <<- jvalue; invisible(jvalue) }

ShaderUpdater.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$rendererStrings <- RendererStrings.jm_getInstance_0()
    invisible(NULL)
}
ShaderUpdater.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShaderUpdater.jfields(this)
    invisible(this)
}
ShaderUpdater.jnew_0 <- function() { this <- JR.newObject(ShaderUpdater.jclass); ShaderUpdater.jinit_0(this); this }

ShaderUpdater.jm_getInstance_0 <- function() {
        return(ShaderUpdater.jstatic_instance())
}

ShaderUpdater.jvm_onSurfaceCreated_2 <- function(this, gl, eglConfig) {
}
JR.defineMethod(ShaderUpdater.jclass, "jm_onSurfaceCreated_2", ShaderUpdater.jvm_onSurfaceCreated_2)



