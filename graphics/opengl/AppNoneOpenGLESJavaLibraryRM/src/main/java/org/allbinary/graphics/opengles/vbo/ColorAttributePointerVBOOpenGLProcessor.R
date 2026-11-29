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

ColorAttributePointerVBOOpenGLProcessor.jclass <- JR.newClass("ColorAttributePointerVBOOpenGLProcessor", function() ObjectThreedOpenGLProcessor.jclass, function() list(),
    list(), FALSE)
ColorAttributePointerVBOOpenGLProcessor.jcell_instance <- NULL
ColorAttributePointerVBOOpenGLProcessor.jclinitDone <- FALSE
ColorAttributePointerVBOOpenGLProcessor.jclinit <- function() {
    if (!ColorAttributePointerVBOOpenGLProcessor.jclinitDone) {
        ColorAttributePointerVBOOpenGLProcessor.jclinitDone <<- TRUE
        ColorAttributePointerVBOOpenGLProcessor.jcell_instance <<- ColorAttributePointerVBOOpenGLProcessor.jnew_0()
    }
    invisible(NULL)
}
ColorAttributePointerVBOOpenGLProcessor.jstatic_instance <- function() { ColorAttributePointerVBOOpenGLProcessor.jclinit(); ColorAttributePointerVBOOpenGLProcessor.jcell_instance }
ColorAttributePointerVBOOpenGLProcessor.jsetstatic_instance <- function(jvalue) { ColorAttributePointerVBOOpenGLProcessor.jclinit(); ColorAttributePointerVBOOpenGLProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

ColorAttributePointerVBOOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

ColorAttributePointerVBOOpenGLProcessor.jinit_0 <- function(this) {
    ObjectThreedOpenGLProcessor.jinit_0(this)
    ColorAttributePointerVBOOpenGLProcessor.jfields(this)
    invisible(this)
}
ColorAttributePointerVBOOpenGLProcessor.jnew_0 <- function() { this <- JR.newObject(ColorAttributePointerVBOOpenGLProcessor.jclass); ColorAttributePointerVBOOpenGLProcessor.jinit_0(this); this }

ColorAttributePointerVBOOpenGLProcessor.jm_getInstance_0 <- function() {
        return(ColorAttributePointerVBOOpenGLProcessor.jstatic_instance())
}

ColorAttributePointerVBOOpenGLProcessor.jvm_process_2 <- function(this, gl, anyType) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ColorAttributePointerVBOOpenGLProcessor.jclass, "jm_process_2", ColorAttributePointerVBOOpenGLProcessor.jvm_process_2)



