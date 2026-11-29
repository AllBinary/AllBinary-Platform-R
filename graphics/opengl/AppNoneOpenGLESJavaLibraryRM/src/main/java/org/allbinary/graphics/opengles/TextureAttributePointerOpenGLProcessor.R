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
# package org.allbinary.graphics.opengles

TextureAttributePointerOpenGLProcessor.jclass <- JR.newClass("TextureAttributePointerOpenGLProcessor", function() ObjectThreedOpenGLProcessor.jclass, function() list(),
    list(), FALSE)
TextureAttributePointerOpenGLProcessor.jcell_instance <- NULL
TextureAttributePointerOpenGLProcessor.jclinitDone <- FALSE
TextureAttributePointerOpenGLProcessor.jclinit <- function() {
    if (!TextureAttributePointerOpenGLProcessor.jclinitDone) {
        TextureAttributePointerOpenGLProcessor.jclinitDone <<- TRUE
        TextureAttributePointerOpenGLProcessor.jcell_instance <<- TextureAttributePointerOpenGLProcessor.jnew_0()
    }
    invisible(NULL)
}
TextureAttributePointerOpenGLProcessor.jstatic_instance <- function() { TextureAttributePointerOpenGLProcessor.jclinit(); TextureAttributePointerOpenGLProcessor.jcell_instance }
TextureAttributePointerOpenGLProcessor.jsetstatic_instance <- function(jvalue) { TextureAttributePointerOpenGLProcessor.jclinit(); TextureAttributePointerOpenGLProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

TextureAttributePointerOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

TextureAttributePointerOpenGLProcessor.jinit_0 <- function(this) {
    ObjectThreedOpenGLProcessor.jinit_0(this)
    TextureAttributePointerOpenGLProcessor.jfields(this)
    invisible(this)
}
TextureAttributePointerOpenGLProcessor.jnew_0 <- function() { this <- JR.newObject(TextureAttributePointerOpenGLProcessor.jclass); TextureAttributePointerOpenGLProcessor.jinit_0(this); this }

TextureAttributePointerOpenGLProcessor.jm_getInstance_0 <- function() {
        return(TextureAttributePointerOpenGLProcessor.jstatic_instance())
}

TextureAttributePointerOpenGLProcessor.jvm_process_2 <- function(this, gl, anyType) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(TextureAttributePointerOpenGLProcessor.jclass, "jm_process_2", TextureAttributePointerOpenGLProcessor.jvm_process_2)



