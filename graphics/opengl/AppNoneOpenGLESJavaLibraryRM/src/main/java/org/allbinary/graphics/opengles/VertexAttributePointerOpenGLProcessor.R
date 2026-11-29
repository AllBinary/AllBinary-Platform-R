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

VertexAttributePointerOpenGLProcessor.jclass <- JR.newClass("VertexAttributePointerOpenGLProcessor", function() ObjectThreedOpenGLProcessor.jclass, function() list(),
    list(), FALSE)
VertexAttributePointerOpenGLProcessor.jcell_instance <- NULL
VertexAttributePointerOpenGLProcessor.jclinitDone <- FALSE
VertexAttributePointerOpenGLProcessor.jclinit <- function() {
    if (!VertexAttributePointerOpenGLProcessor.jclinitDone) {
        VertexAttributePointerOpenGLProcessor.jclinitDone <<- TRUE
        VertexAttributePointerOpenGLProcessor.jcell_instance <<- VertexAttributePointerOpenGLProcessor.jnew_0()
    }
    invisible(NULL)
}
VertexAttributePointerOpenGLProcessor.jstatic_instance <- function() { VertexAttributePointerOpenGLProcessor.jclinit(); VertexAttributePointerOpenGLProcessor.jcell_instance }
VertexAttributePointerOpenGLProcessor.jsetstatic_instance <- function(jvalue) { VertexAttributePointerOpenGLProcessor.jclinit(); VertexAttributePointerOpenGLProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

VertexAttributePointerOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

VertexAttributePointerOpenGLProcessor.jinit_0 <- function(this) {
    ObjectThreedOpenGLProcessor.jinit_0(this)
    VertexAttributePointerOpenGLProcessor.jfields(this)
    invisible(this)
}
VertexAttributePointerOpenGLProcessor.jnew_0 <- function() { this <- JR.newObject(VertexAttributePointerOpenGLProcessor.jclass); VertexAttributePointerOpenGLProcessor.jinit_0(this); this }

VertexAttributePointerOpenGLProcessor.jm_getInstance_0 <- function() {
        return(VertexAttributePointerOpenGLProcessor.jstatic_instance())
}

VertexAttributePointerOpenGLProcessor.jvm_process_2 <- function(this, gl, anyType) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(VertexAttributePointerOpenGLProcessor.jclass, "jm_process_2", VertexAttributePointerOpenGLProcessor.jvm_process_2)



