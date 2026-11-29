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

OpenGLVersionValidator.jclass <- JR.newClass("OpenGLVersionValidator", function() JObject.jclass, function() list(),
    list(EGL_CONTEXT_CLIENT_VERSION_VALUE = 0), FALSE)
OpenGLVersionValidator.jcell_instance <- NULL
OpenGLVersionValidator.jclinitDone <- FALSE
OpenGLVersionValidator.jclinit <- function() {
    if (!OpenGLVersionValidator.jclinitDone) {
        OpenGLVersionValidator.jclinitDone <<- TRUE
        OpenGLVersionValidator.jcell_instance <<- OpenGLVersionValidator.jnew_0()
    }
    invisible(NULL)
}
OpenGLVersionValidator.jstatic_instance <- function() { OpenGLVersionValidator.jclinit(); OpenGLVersionValidator.jcell_instance }
OpenGLVersionValidator.jsetstatic_instance <- function(jvalue) { OpenGLVersionValidator.jclinit(); OpenGLVersionValidator.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLVersionValidator.jfields <- function(this) {
    this$EGL_CONTEXT_CLIENT_VERSION_VALUE <- JR.i32(-1)
    invisible(NULL)
}
OpenGLVersionValidator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLVersionValidator.jfields(this)
    invisible(this)
}
OpenGLVersionValidator.jnew_0 <- function() { this <- JR.newObject(OpenGLVersionValidator.jclass); OpenGLVersionValidator.jinit_0(this); this }

OpenGLVersionValidator.jm_getInstance_0 <- function() {
        return(OpenGLVersionValidator.jstatic_instance())
}

OpenGLVersionValidator.jvm_isGL31OrHigher_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(OpenGLVersionValidator.jclass, "jm_isGL31OrHigher_0", OpenGLVersionValidator.jvm_isGL31OrHigher_0)

OpenGLVersionValidator.jvm_isAvailable_1 <- function(this, glVersionRequired) {
        return(FALSE)
}
JR.defineMethod(OpenGLVersionValidator.jclass, "jm_isAvailable_1", OpenGLVersionValidator.jvm_isAvailable_1)

OpenGLVersionValidator.jvm_setShaderComposite_2 <- function(this, shaderComposite, anyType) {
}
JR.defineMethod(OpenGLVersionValidator.jclass, "jm_setShaderComposite_2", OpenGLVersionValidator.jvm_setShaderComposite_2)



