#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

OpenGLImageSpecificFactory.jclass <- JR.newClass("OpenGLImageSpecificFactory", function() JObject.jclass, function() list(),
    list(updating = FALSE), FALSE)
OpenGLImageSpecificFactory.jcell_instance <- NULL
OpenGLImageSpecificFactory.jclinitDone <- FALSE
OpenGLImageSpecificFactory.jclinit <- function() {
    if (!OpenGLImageSpecificFactory.jclinitDone) {
        OpenGLImageSpecificFactory.jclinitDone <<- TRUE
        OpenGLImageSpecificFactory.jcell_instance <<- OpenGLImageSpecificFactory.jnew_0()
    }
    invisible(NULL)
}
OpenGLImageSpecificFactory.jstatic_instance <- function() { OpenGLImageSpecificFactory.jclinit(); OpenGLImageSpecificFactory.jcell_instance }
OpenGLImageSpecificFactory.jsetstatic_instance <- function(jvalue) { OpenGLImageSpecificFactory.jclinit(); OpenGLImageSpecificFactory.jcell_instance <<- jvalue; invisible(jvalue) }

OpenGLImageSpecificFactory.jfields <- function(this) {
    this$updating <- FALSE
    invisible(NULL)
}
OpenGLImageSpecificFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OpenGLImageSpecificFactory.jfields(this)
    invisible(this)
}
OpenGLImageSpecificFactory.jnew_0 <- function() { this <- JR.newObject(OpenGLImageSpecificFactory.jclass); OpenGLImageSpecificFactory.jinit_0(this); this }

OpenGLImageSpecificFactory.jm_getInstance_0 <- function() {
        return(OpenGLImageSpecificFactory.jstatic_instance())
}



