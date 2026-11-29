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
# package org.allbinary.graphics.opengles.vbo

TextureAttributePointerVBOOpenGLProcessor.jclass <- JR.newClass("TextureAttributePointerVBOOpenGLProcessor", function() ObjectThreedOpenGLProcessor.jclass, function() list(),
    list(), FALSE)
TextureAttributePointerVBOOpenGLProcessor.jcell_instance <- NULL
TextureAttributePointerVBOOpenGLProcessor.jclinitDone <- FALSE
TextureAttributePointerVBOOpenGLProcessor.jclinit <- function() {
    if (!TextureAttributePointerVBOOpenGLProcessor.jclinitDone) {
        TextureAttributePointerVBOOpenGLProcessor.jclinitDone <<- TRUE
        TextureAttributePointerVBOOpenGLProcessor.jcell_instance <<- TextureAttributePointerVBOOpenGLProcessor.jnew_0()
    }
    invisible(NULL)
}
TextureAttributePointerVBOOpenGLProcessor.jstatic_instance <- function() { TextureAttributePointerVBOOpenGLProcessor.jclinit(); TextureAttributePointerVBOOpenGLProcessor.jcell_instance }
TextureAttributePointerVBOOpenGLProcessor.jsetstatic_instance <- function(jvalue) { TextureAttributePointerVBOOpenGLProcessor.jclinit(); TextureAttributePointerVBOOpenGLProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

TextureAttributePointerVBOOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

TextureAttributePointerVBOOpenGLProcessor.jinit_0 <- function(this) {
    ObjectThreedOpenGLProcessor.jinit_0(this)
    TextureAttributePointerVBOOpenGLProcessor.jfields(this)
    invisible(this)
}
TextureAttributePointerVBOOpenGLProcessor.jnew_0 <- function() { this <- JR.newObject(TextureAttributePointerVBOOpenGLProcessor.jclass); TextureAttributePointerVBOOpenGLProcessor.jinit_0(this); this }

TextureAttributePointerVBOOpenGLProcessor.jm_getInstance_0 <- function() {
        return(TextureAttributePointerVBOOpenGLProcessor.jstatic_instance())
}

TextureAttributePointerVBOOpenGLProcessor.jvm_process_2 <- function(this, gl, anyType) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(TextureAttributePointerVBOOpenGLProcessor.jclass, "jm_process_2", TextureAttributePointerVBOOpenGLProcessor.jvm_process_2)



