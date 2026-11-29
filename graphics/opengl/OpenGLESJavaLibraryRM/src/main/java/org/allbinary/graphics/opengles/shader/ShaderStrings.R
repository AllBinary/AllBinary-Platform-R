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

ShaderStrings.jclass <- JR.newClass("ShaderStrings", function() JObject.jclass, function() list(),
    list(NO_PROGRAM_HANDLE = NULL, UNIFORM_BLOCK_HANDLE = NULL, UNIFORM_HANDLE = NULL, UNIFORM_ATTRIBUTE_HANDLE = NULL), FALSE)
ShaderStrings.jcell_instance <- NULL
ShaderStrings.jclinitDone <- FALSE
ShaderStrings.jclinit <- function() {
    if (!ShaderStrings.jclinitDone) {
        ShaderStrings.jclinitDone <<- TRUE
        ShaderStrings.jcell_instance <<- ShaderStrings.jnew_0()
    }
    invisible(NULL)
}
ShaderStrings.jstatic_instance <- function() { ShaderStrings.jclinit(); ShaderStrings.jcell_instance }
ShaderStrings.jsetstatic_instance <- function(jvalue) { ShaderStrings.jclinit(); ShaderStrings.jcell_instance <<- jvalue; invisible(jvalue) }

ShaderStrings.jfields <- function(this) {
    this$NO_PROGRAM_HANDLE <- "No program handle"
    this$UNIFORM_BLOCK_HANDLE <- "Uniform Block Handle: "
    this$UNIFORM_HANDLE <- "Uniform Handle: "
    this$UNIFORM_ATTRIBUTE_HANDLE <- "Uniform Attribute Handle: "
    invisible(NULL)
}
ShaderStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShaderStrings.jfields(this)
    invisible(this)
}
ShaderStrings.jnew_0 <- function() { this <- JR.newObject(ShaderStrings.jclass); ShaderStrings.jinit_0(this); this }

ShaderStrings.jm_getInstance_0 <- function() {
        return(ShaderStrings.jstatic_instance())
}



