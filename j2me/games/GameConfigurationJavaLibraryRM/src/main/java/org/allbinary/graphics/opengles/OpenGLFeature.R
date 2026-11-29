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
# package org.allbinary.graphics.opengles

OpenGLFeature.jclass <- JR.newClass("OpenGLFeature", function() Feature.jclass, function() list(),
    list(), FALSE)
OpenGLFeature.jclinitDone <- FALSE
OpenGLFeature.jclinit <- function() {
    if (!OpenGLFeature.jclinitDone) {
        OpenGLFeature.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OpenGLFeature.jfields <- function(this) {
    invisible(NULL)
}

OpenGLFeature.jinit_1 <- function(this, name) {
        Feature.jinit_1(this, name)
        OpenGLFeature.jfields(this)
    invisible(this)
}
OpenGLFeature.jnew_1 <- function(jp1) { this <- JR.newObject(OpenGLFeature.jclass); OpenGLFeature.jinit_1(this, jp1); this }



