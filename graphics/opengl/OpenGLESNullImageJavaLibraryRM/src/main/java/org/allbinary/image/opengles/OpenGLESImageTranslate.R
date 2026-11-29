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

OpenGLESImageTranslate.jclass <- JR.newClass("OpenGLESImageTranslate", function() JObject.jclass, function() list(),
    list(), FALSE)
OpenGLESImageTranslate.jcell_instance <- NULL
OpenGLESImageTranslate.jclinitDone <- FALSE
OpenGLESImageTranslate.jclinit <- function() {
    if (!OpenGLESImageTranslate.jclinitDone) {
        OpenGLESImageTranslate.jclinitDone <<- TRUE
        OpenGLESImageTranslate.jcell_instance <<- OpenGLESImageTranslate.jnew_0()
    }
    invisible(NULL)
}
OpenGLESImageTranslate.jstatic_instance <- function() { OpenGLESImageTranslate.jclinit(); OpenGLESImageTranslate.jcell_instance }
OpenGLESImageTranslate.jsetstatic_instance <- function(jvalue) { OpenGLESImageTranslate.jclinit(); OpenGLESImageTranslate.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLESImageTranslate.jfields <- function(this) {
    invisible(NULL)
}
OpenGLESImageTranslate.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLESImageTranslate.jfields(this)
    invisible(this)
}
OpenGLESImageTranslate.jnew_0 <- function() { this <- JR.newObject(OpenGLESImageTranslate.jclass); OpenGLESImageTranslate.jinit_0(this); this }

OpenGLESImageTranslate.jm_getInstance_0 <- function() {
        return(OpenGLESImageTranslate.jstatic_instance())
}

OpenGLESImageTranslate.jvm_translate_4 <- function(this, gl, openGLESImage, x, y) {
        JR.send(JR.get(openGLESImage, "imageProcessor"), "jm_translate_3", gl, x, y)
}
JR.defineMethod(OpenGLESImageTranslate.jclass, "jm_translate_4", OpenGLESImageTranslate.jvm_translate_4)

OpenGLESImageTranslate.jvm_translate2_2 <- function(this, gl, openGLESImage) {
}
JR.defineMethod(OpenGLESImageTranslate.jclass, "jm_translate2_2", OpenGLESImageTranslate.jvm_translate2_2)



