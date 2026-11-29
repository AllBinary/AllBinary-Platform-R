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

OpenGLESImageDraw.jclass <- JR.newClass("OpenGLESImageDraw", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLESImageDraw.jcell_instance <- NULL
OpenGLESImageDraw.jclinitDone <- FALSE
OpenGLESImageDraw.jclinit <- function() {
    if (!OpenGLESImageDraw.jclinitDone) {
        OpenGLESImageDraw.jclinitDone <<- TRUE
        OpenGLESImageDraw.jcell_instance <<- OpenGLESImageDraw.jnew_0()
    }
    invisible(NULL)
}
OpenGLESImageDraw.jstatic_instance <- function() { OpenGLESImageDraw.jclinit(); OpenGLESImageDraw.jcell_instance }
OpenGLESImageDraw.jsetstatic_instance <- function(jvalue) { OpenGLESImageDraw.jclinit(); OpenGLESImageDraw.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLESImageDraw.jfields <- function(this) {
    invisible(NULL)
}
OpenGLESImageDraw.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLESImageDraw.jfields(this)
    invisible(this)
}
OpenGLESImageDraw.jnew_0 <- function() { this <- JR.newObject(OpenGLESImageDraw.jclass); OpenGLESImageDraw.jinit_0(this); this }

OpenGLESImageDraw.jm_getInstance_0 <- function() {
        return(OpenGLESImageDraw.jstatic_instance())
}

OpenGLESImageDraw.jvm_drawRegion_9 <- function(this, gl, viewHeight, x_src, y_src, width, height, x, y, z) {
}
JR.defineMethod(OpenGLESImageDraw.jclass, "jm_drawRegion_9", OpenGLESImageDraw.jvm_drawRegion_9)

OpenGLESImageDraw.jvm_draw_4 <- function(this, gl, x, y, z) {
}
JR.defineMethod(OpenGLESImageDraw.jclass, "jm_draw_4", OpenGLESImageDraw.jvm_draw_4)



