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
# package org.allbinary.image.opengles

OpenGLESImageProperties.jclass <- JR.newClass("OpenGLESImageProperties", function() JObject.jclass, function() list(),
    list(textureID = 0, scaleX = 0, scaleY = 0, scaleX2 = 0, scaleY2 = 0, angle = 0, redf = 0, greenf = 0, bluef = 0, alphaf = 0), FALSE)
OpenGLESImageProperties.jclinitDone <- FALSE
OpenGLESImageProperties.jclinit <- function() {
    if (!OpenGLESImageProperties.jclinitDone) {
        OpenGLESImageProperties.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLESImageProperties.jfields <- function(this) {
    this$textureID <- JR.i32(-1)
    this$scaleX <- 1.0
    this$scaleY <- 1.0
    this$scaleX2 <- 1.0
    this$scaleY2 <- 1.0
    invisible(NULL)
    this$redf <- 1.0
    this$greenf <- 1.0
    this$bluef <- 1.0
    this$alphaf <- 1.0
    invisible(NULL)
}
OpenGLESImageProperties.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLESImageProperties.jfields(this)
    invisible(this)
}
OpenGLESImageProperties.jnew_0 <- function() { this <- JR.newObject(OpenGLESImageProperties.jclass); OpenGLESImageProperties.jinit_0(this); this }



