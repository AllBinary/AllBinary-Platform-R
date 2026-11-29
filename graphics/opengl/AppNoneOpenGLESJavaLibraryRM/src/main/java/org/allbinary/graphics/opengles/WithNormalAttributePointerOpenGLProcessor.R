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

WithNormalAttributePointerOpenGLProcessor.jclass <- JR.newClass("WithNormalAttributePointerOpenGLProcessor", function() ObjectThreedOpenGLProcessor.jclass, function() list(),
    list(), FALSE)
WithNormalAttributePointerOpenGLProcessor.jcell_instance <- NULL
WithNormalAttributePointerOpenGLProcessor.jclinitDone <- FALSE
WithNormalAttributePointerOpenGLProcessor.jclinit <- function() {
    if (!WithNormalAttributePointerOpenGLProcessor.jclinitDone) {
        WithNormalAttributePointerOpenGLProcessor.jclinitDone <<- TRUE
        WithNormalAttributePointerOpenGLProcessor.jcell_instance <<- WithNormalAttributePointerOpenGLProcessor.jnew_0()
    }
    invisible(NULL)
}
WithNormalAttributePointerOpenGLProcessor.jstatic_instance <- function() { WithNormalAttributePointerOpenGLProcessor.jclinit(); WithNormalAttributePointerOpenGLProcessor.jcell_instance }
WithNormalAttributePointerOpenGLProcessor.jsetstatic_instance <- function(jvalue) { WithNormalAttributePointerOpenGLProcessor.jclinit(); WithNormalAttributePointerOpenGLProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

WithNormalAttributePointerOpenGLProcessor.jfields <- function(this) {
    invisible(NULL)
}

WithNormalAttributePointerOpenGLProcessor.jinit_0 <- function(this) {
    ObjectThreedOpenGLProcessor.jinit_0(this)
    WithNormalAttributePointerOpenGLProcessor.jfields(this)
    invisible(this)
}
WithNormalAttributePointerOpenGLProcessor.jnew_0 <- function() { this <- JR.newObject(WithNormalAttributePointerOpenGLProcessor.jclass); WithNormalAttributePointerOpenGLProcessor.jinit_0(this); this }

WithNormalAttributePointerOpenGLProcessor.jm_getInstance_0 <- function() {
        return(WithNormalAttributePointerOpenGLProcessor.jstatic_instance())
}

WithNormalAttributePointerOpenGLProcessor.jvm_process_2 <- function(this, gl, aObject3d) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WithNormalAttributePointerOpenGLProcessor.jclass, "jm_process_2", WithNormalAttributePointerOpenGLProcessor.jvm_process_2)



