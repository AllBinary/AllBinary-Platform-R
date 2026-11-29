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
# package org.allbinary.device

OpenGLESGraphicsFactory.jclass <- JR.newClass("OpenGLESGraphicsFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLESGraphicsFactory.jclinitDone <- FALSE
OpenGLESGraphicsFactory.jclinit <- function() {
    if (!OpenGLESGraphicsFactory.jclinitDone) {
        OpenGLESGraphicsFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLESGraphicsFactory.jfields <- function(this) {
    invisible(NULL)
}
OpenGLESGraphicsFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLESGraphicsFactory.jfields(this)
    invisible(this)
}
OpenGLESGraphicsFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLESGraphicsFactory.jclass); OpenGLESGraphicsFactory.jinit_0(this); this }

OpenGLESGraphicsFactory.jvm_getOpenGLESGraphicsInstance_0 <- function(this) {
        return(OpenGLESNullGraphicsFactory.jm_getInstance_0())
}
JR.defineMethod(OpenGLESGraphicsFactory.jclass, "jm_getOpenGLESGraphicsInstance_0", OpenGLESGraphicsFactory.jvm_getOpenGLESGraphicsInstance_0)



