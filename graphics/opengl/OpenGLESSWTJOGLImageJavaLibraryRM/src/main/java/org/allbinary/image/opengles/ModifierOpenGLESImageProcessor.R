# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.image.opengles

ModifierOpenGLESImageProcessor.jclass <- JR.newClass("ModifierOpenGLESImageProcessor", function() OpenGLESImageProcessor.jclass, function() list(),
    list(), FALSE)
ModifierOpenGLESImageProcessor.jcell_instanceC <- NULL
ModifierOpenGLESImageProcessor.jclinitDone <- FALSE
ModifierOpenGLESImageProcessor.jclinit <- function() {
    if (!ModifierOpenGLESImageProcessor.jclinitDone) {
        ModifierOpenGLESImageProcessor.jclinitDone <<- TRUE
        ModifierOpenGLESImageProcessor.jcell_instanceC <<- ModifierOpenGLESImageProcessor.jnew_0()
    }
    invisible(NULL)
}
ModifierOpenGLESImageProcessor.jstatic_instanceC <- function() { ModifierOpenGLESImageProcessor.jclinit(); ModifierOpenGLESImageProcessor.jcell_instanceC }
ModifierOpenGLESImageProcessor.jsetstatic_instanceC <- function(jvalue) { ModifierOpenGLESImageProcessor.jclinit(); ModifierOpenGLESImageProcessor.jcell_instanceC <<- jvalue; invisible(jvalue) }

ModifierOpenGLESImageProcessor.jfields <- function(this) {
    invisible(NULL)
}
ModifierOpenGLESImageProcessor.jinit_0 <- function(this) {
    OpenGLESImageProcessor.jinit_0(this)
    ModifierOpenGLESImageProcessor.jfields(this)
    invisible(this)
}
ModifierOpenGLESImageProcessor.jnew_0 <- function() { this <- JR.newObject(ModifierOpenGLESImageProcessor.jclass); ModifierOpenGLESImageProcessor.jinit_0(this); this }

ModifierOpenGLESImageProcessor.jm_getInstance_0 <- function() {
        return(ModifierOpenGLESImageProcessor.jstatic_instanceC())
}

ModifierOpenGLESImageProcessor.jvm_colorMask_5 <- function(this, gl, red, green, blue, alpha) {
        JR.send(gl, "jm_glColor4f_4", red, green, blue, alpha)
}
JR.defineMethod(ModifierOpenGLESImageProcessor.jclass, "jm_colorMask_5", ModifierOpenGLESImageProcessor.jvm_colorMask_5)



