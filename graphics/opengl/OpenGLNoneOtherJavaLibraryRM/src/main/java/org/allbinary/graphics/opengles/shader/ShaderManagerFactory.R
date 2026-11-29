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

ShaderManagerFactory.jclass <- JR.newClass("ShaderManagerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ShaderManagerFactory.jcell_instance <- NULL
ShaderManagerFactory.jclinitDone <- FALSE
ShaderManagerFactory.jclinit <- function() {
    if (!ShaderManagerFactory.jclinitDone) {
        ShaderManagerFactory.jclinitDone <<- TRUE
        ShaderManagerFactory.jcell_instance <<- ShaderManagerFactory.jnew_0()
    }
    invisible(NULL)
}
ShaderManagerFactory.jstatic_instance <- function() { ShaderManagerFactory.jclinit(); ShaderManagerFactory.jcell_instance }
ShaderManagerFactory.jsetstatic_instance <- function(jvalue) { ShaderManagerFactory.jclinit(); ShaderManagerFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ShaderManagerFactory.jfields <- function(this) {
    invisible(NULL)
}
ShaderManagerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShaderManagerFactory.jfields(this)
    invisible(this)
}
ShaderManagerFactory.jnew_0 <- function() { this <- JR.newObject(ShaderManagerFactory.jclass); ShaderManagerFactory.jinit_0(this); this }

ShaderManagerFactory.jm_getInstance_0 <- function() {
        return(ShaderManagerFactory.jstatic_instance())
}

ShaderManagerFactory.jvm_create_0 <- function(this) {
        return(ShaderManager.jm_getInstance_0())
}
JR.defineMethod(ShaderManagerFactory.jclass, "jm_create_0", ShaderManagerFactory.jvm_create_0)



