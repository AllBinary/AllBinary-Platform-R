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

ColorAttributePointerOpenGLProcessor.jclass <- JR.newClass("ColorAttributePointerOpenGLProcessor", function() ObjectThreedOpenGLProcessor.jclass, function() list(),
    list(), FALSE)
ColorAttributePointerOpenGLProcessor.jcell_instance <- NULL
ColorAttributePointerOpenGLProcessor.jclinitDone <- FALSE
ColorAttributePointerOpenGLProcessor.jclinit <- function() {
    if (!ColorAttributePointerOpenGLProcessor.jclinitDone) {
        ColorAttributePointerOpenGLProcessor.jclinitDone <<- TRUE
        ColorAttributePointerOpenGLProcessor.jcell_instance <<- ColorAttributePointerOpenGLProcessor.jnew_0()
    }
    invisible(NULL)
}
ColorAttributePointerOpenGLProcessor.jstatic_instance <- function() { ColorAttributePointerOpenGLProcessor.jclinit(); ColorAttributePointerOpenGLProcessor.jcell_instance }
ColorAttributePointerOpenGLProcessor.jsetstatic_instance <- function(jvalue) { ColorAttributePointerOpenGLProcessor.jclinit(); ColorAttributePointerOpenGLProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

ColorAttributePointerOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

ColorAttributePointerOpenGLProcessor.jinit_0 <- function(this) {
    ObjectThreedOpenGLProcessor.jinit_0(this)
    ColorAttributePointerOpenGLProcessor.jfields(this)
    invisible(this)
}
ColorAttributePointerOpenGLProcessor.jnew_0 <- function() { this <- JR.newObject(ColorAttributePointerOpenGLProcessor.jclass); ColorAttributePointerOpenGLProcessor.jinit_0(this); this }

ColorAttributePointerOpenGLProcessor.jm_getInstance_0 <- function() {
        return(ColorAttributePointerOpenGLProcessor.jstatic_instance())
}

ColorAttributePointerOpenGLProcessor.jvm_process_2 <- function(this, gl, anyType) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ColorAttributePointerOpenGLProcessor.jclass, "jm_process_2", ColorAttributePointerOpenGLProcessor.jvm_process_2)



