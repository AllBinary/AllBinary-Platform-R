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

OpenGLVUtil.jclass <- JR.newClass("OpenGLVUtil", function() OpenGLVUtilBase.jclass, function() list(),
    list(), FALSE)
OpenGLVUtil.jcell_instance <- NULL
OpenGLVUtil.jclinitDone <- FALSE
OpenGLVUtil.jclinit <- function() {
    if (!OpenGLVUtil.jclinitDone) {
        OpenGLVUtil.jclinitDone <<- TRUE
        OpenGLVUtil.jcell_instance <<- OpenGLVUtil.jnew_0()
    }
    invisible(NULL)
}
OpenGLVUtil.jstatic_instance <- function() { OpenGLVUtil.jclinit(); OpenGLVUtil.jcell_instance }
OpenGLVUtil.jsetstatic_instance <- function(jvalue) { OpenGLVUtil.jclinit(); OpenGLVUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLVUtil.jfields <- function(this) {
    invisible(NULL)
}
OpenGLVUtil.jinit_0 <- function(this) {
    OpenGLVUtilBase.jinit_0(this)
    OpenGLVUtil.jfields(this)
    invisible(this)
}
OpenGLVUtil.jnew_0 <- function() { this <- JR.newObject(OpenGLVUtil.jclass); OpenGLVUtil.jinit_0(this); this }

OpenGLVUtil.jm_getInstance_0 <- function() {
        return(OpenGLVUtil.jstatic_instance())
}



