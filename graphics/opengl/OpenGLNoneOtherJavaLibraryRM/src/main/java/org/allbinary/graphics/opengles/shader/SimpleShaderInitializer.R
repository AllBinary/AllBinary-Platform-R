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

SimpleShaderInitializer.jclass <- JR.newClass("SimpleShaderInitializer", function() ShaderInitializer.jclass, function() list(),
    list(), FALSE)
SimpleShaderInitializer.jcell_instanceC <- NULL
SimpleShaderInitializer.jclinitDone <- FALSE
SimpleShaderInitializer.jclinit <- function() {
    if (!SimpleShaderInitializer.jclinitDone) {
        SimpleShaderInitializer.jclinitDone <<- TRUE
        SimpleShaderInitializer.jcell_instanceC <<- SimpleShaderInitializer.jnew_0()
    }
    invisible(NULL)
}
SimpleShaderInitializer.jstatic_instanceC <- function() { SimpleShaderInitializer.jclinit(); SimpleShaderInitializer.jcell_instanceC }
SimpleShaderInitializer.jsetstatic_instanceC <- function(jvalue) { SimpleShaderInitializer.jclinit(); SimpleShaderInitializer.jcell_instanceC <<- jvalue; invisible(jvalue) }

SimpleShaderInitializer.jfields <- function(this) {
    invisible(NULL)
}
SimpleShaderInitializer.jinit_0 <- function(this) {
    ShaderInitializer.jinit_0(this)
    SimpleShaderInitializer.jfields(this)
    invisible(this)
}
SimpleShaderInitializer.jnew_0 <- function() { this <- JR.newObject(SimpleShaderInitializer.jclass); SimpleShaderInitializer.jinit_0(this); this }

SimpleShaderInitializer.jm_getInstance_0 <- function() {
        return(SimpleShaderInitializer.jstatic_instanceC())
}



