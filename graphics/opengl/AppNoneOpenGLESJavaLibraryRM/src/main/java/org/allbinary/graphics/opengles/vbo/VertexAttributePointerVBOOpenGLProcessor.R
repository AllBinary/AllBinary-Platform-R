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

VertexAttributePointerVBOOpenGLProcessor.jclass <- JR.newClass("VertexAttributePointerVBOOpenGLProcessor", function() ObjectThreedOpenGLProcessor.jclass, function() list(),
    list(), FALSE)
VertexAttributePointerVBOOpenGLProcessor.jcell_instance <- NULL
VertexAttributePointerVBOOpenGLProcessor.jclinitDone <- FALSE
VertexAttributePointerVBOOpenGLProcessor.jclinit <- function() {
    if (!VertexAttributePointerVBOOpenGLProcessor.jclinitDone) {
        VertexAttributePointerVBOOpenGLProcessor.jclinitDone <<- TRUE
        VertexAttributePointerVBOOpenGLProcessor.jcell_instance <<- VertexAttributePointerVBOOpenGLProcessor.jnew_0()
    }
    invisible(NULL)
}
VertexAttributePointerVBOOpenGLProcessor.jstatic_instance <- function() { VertexAttributePointerVBOOpenGLProcessor.jclinit(); VertexAttributePointerVBOOpenGLProcessor.jcell_instance }
VertexAttributePointerVBOOpenGLProcessor.jsetstatic_instance <- function(jvalue) { VertexAttributePointerVBOOpenGLProcessor.jclinit(); VertexAttributePointerVBOOpenGLProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

VertexAttributePointerVBOOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

VertexAttributePointerVBOOpenGLProcessor.jinit_0 <- function(this) {
    ObjectThreedOpenGLProcessor.jinit_0(this)
    VertexAttributePointerVBOOpenGLProcessor.jfields(this)
    invisible(this)
}
VertexAttributePointerVBOOpenGLProcessor.jnew_0 <- function() { this <- JR.newObject(VertexAttributePointerVBOOpenGLProcessor.jclass); VertexAttributePointerVBOOpenGLProcessor.jinit_0(this); this }

VertexAttributePointerVBOOpenGLProcessor.jm_getInstance_0 <- function() {
        return(VertexAttributePointerVBOOpenGLProcessor.jstatic_instance())
}

VertexAttributePointerVBOOpenGLProcessor.jvm_process_2 <- function(this, gl, anyType) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(VertexAttributePointerVBOOpenGLProcessor.jclass, "jm_process_2", VertexAttributePointerVBOOpenGLProcessor.jvm_process_2)



