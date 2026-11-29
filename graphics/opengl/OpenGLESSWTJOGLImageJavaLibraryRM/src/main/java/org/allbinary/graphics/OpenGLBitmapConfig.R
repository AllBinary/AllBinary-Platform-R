# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.graphics

OpenGLBitmapConfig.jclass <- JR.newClass("OpenGLBitmapConfig", function() JObject.jclass, function() list(),
    list(bitmapConfig = NULL), FALSE)
OpenGLBitmapConfig.jclinitDone <- FALSE
OpenGLBitmapConfig.jclinit <- function() {
    if (!OpenGLBitmapConfig.jclinitDone) {
        OpenGLBitmapConfig.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLBitmapConfig.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

OpenGLBitmapConfig.jinit_1 <- function(this, bitmapConfig) {
    JObject.jinit_0(this)
    OpenGLBitmapConfig.jfields(this)
        this$bitmapConfig <- bitmapConfig
    invisible(this)
}
OpenGLBitmapConfig.jnew_1 <- function(jp1) { this <- JR.newObject(OpenGLBitmapConfig.jclass); OpenGLBitmapConfig.jinit_1(this, jp1); this }



