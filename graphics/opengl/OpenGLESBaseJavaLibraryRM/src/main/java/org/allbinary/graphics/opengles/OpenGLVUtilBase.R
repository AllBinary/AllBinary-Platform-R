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

OpenGLVUtilBase.jclass <- JR.newClass("OpenGLVUtilBase", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLVUtilBase.jclinitDone <- FALSE
OpenGLVUtilBase.jclinit <- function() {
    if (!OpenGLVUtilBase.jclinitDone) {
        OpenGLVUtilBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLVUtilBase.jfields <- function(this) {
    invisible(NULL)
}
OpenGLVUtilBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLVUtilBase.jfields(this)
    invisible(this)
}
OpenGLVUtilBase.jnew_0 <- function() { this <- JR.newObject(OpenGLVUtilBase.jclass); OpenGLVUtilBase.jinit_0(this); this }

OpenGLVUtilBase.jvm_glTexEnvix_4 <- function(this, gl, target, pname, param) {
}
JR.defineMethod(OpenGLVUtilBase.jclass, "jm_glTexEnvix_4", OpenGLVUtilBase.jvm_glTexEnvix_4)

OpenGLVUtilBase.jvm_glTexParameterix_4 <- function(this, gl, target, pname, param) {
}
JR.defineMethod(OpenGLVUtilBase.jclass, "jm_glTexParameterix_4", OpenGLVUtilBase.jvm_glTexParameterix_4)

OpenGLVUtilBase.jvm_glGenerateMipmap_4 <- function(this, gl, textureId, target, generateMipMap) {
}
JR.defineMethod(OpenGLVUtilBase.jclass, "jm_glGenerateMipmap_4", OpenGLVUtilBase.jvm_glGenerateMipmap_4)



