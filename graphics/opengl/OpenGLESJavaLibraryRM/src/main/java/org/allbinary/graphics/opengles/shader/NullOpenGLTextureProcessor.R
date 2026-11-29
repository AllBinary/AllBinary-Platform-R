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

NullOpenGLTextureProcessor.jclass <- JR.newClass("NullOpenGLTextureProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
NullOpenGLTextureProcessor.jcell_instance <- NULL
NullOpenGLTextureProcessor.jclinitDone <- FALSE
NullOpenGLTextureProcessor.jclinit <- function() {
    if (!NullOpenGLTextureProcessor.jclinitDone) {
        NullOpenGLTextureProcessor.jclinitDone <<- TRUE
        NullOpenGLTextureProcessor.jcell_instance <<- OpenGLObject3dProcessor.jnew_0()
    }
    invisible(NULL)
}
NullOpenGLTextureProcessor.jstatic_instance <- function() { NullOpenGLTextureProcessor.jclinit(); NullOpenGLTextureProcessor.jcell_instance }
NullOpenGLTextureProcessor.jsetstatic_instance <- function(jvalue) { NullOpenGLTextureProcessor.jclinit(); NullOpenGLTextureProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

NullOpenGLTextureProcessor.jfields <- function(this) {
    invisible(NULL)
}
NullOpenGLTextureProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullOpenGLTextureProcessor.jfields(this)
    invisible(this)
}
NullOpenGLTextureProcessor.jnew_0 <- function() { this <- JR.newObject(NullOpenGLTextureProcessor.jclass); NullOpenGLTextureProcessor.jinit_0(this); this }

NullOpenGLTextureProcessor.jm_getInstance_0 <- function() {
        return(NullOpenGLTextureProcessor.jstatic_instance())
}



