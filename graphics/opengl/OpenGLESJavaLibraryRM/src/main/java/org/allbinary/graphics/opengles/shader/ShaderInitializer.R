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

ShaderInitializer.jclass <- JR.newClass("ShaderInitializer", function() JObject.jclass, function() list(),
    list(commonStrings = NULL), FALSE)
ShaderInitializer.jcell_instance <- NULL
ShaderInitializer.jclinitDone <- FALSE
ShaderInitializer.jclinit <- function() {
    if (!ShaderInitializer.jclinitDone) {
        ShaderInitializer.jclinitDone <<- TRUE
        ShaderInitializer.jcell_instance <<- ShaderInitializer.jnew_0()
    }
    invisible(NULL)
}
ShaderInitializer.jstatic_instance <- function() { ShaderInitializer.jclinit(); ShaderInitializer.jcell_instance }
ShaderInitializer.jsetstatic_instance <- function(jvalue) { ShaderInitializer.jclinit(); ShaderInitializer.jcell_instance <<- jvalue; invisible(jvalue) }

ShaderInitializer.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
ShaderInitializer.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShaderInitializer.jfields(this)
    invisible(this)
}
ShaderInitializer.jnew_0 <- function() { this <- JR.newObject(ShaderInitializer.jclass); ShaderInitializer.jinit_0(this); this }

ShaderInitializer.jm_getInstance_0 <- function() {
        return(ShaderInitializer.jstatic_instance())
}

ShaderInitializer.jvm_init_3 <- function(this, gl, shader, attributeArray) {
        return(JR.i32(-1))
}
JR.defineMethod(ShaderInitializer.jclass, "jm_init_3", ShaderInitializer.jvm_init_3)



