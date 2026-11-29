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

OrthogonalLightingOpenGLProcessorFactory.jclass <- JR.newClass("OrthogonalLightingOpenGLProcessorFactory", function() JObject.jclass, function() list(),
    list(sceneLightingOrthogonalModeOpenGLProcessor = NULL, sceneLightsOrthogonalModeOpenGLProcessor = NULL), FALSE)
OrthogonalLightingOpenGLProcessorFactory.jcell_instance <- NULL
OrthogonalLightingOpenGLProcessorFactory.jclinitDone <- FALSE
OrthogonalLightingOpenGLProcessorFactory.jclinit <- function() {
    if (!OrthogonalLightingOpenGLProcessorFactory.jclinitDone) {
        OrthogonalLightingOpenGLProcessorFactory.jclinitDone <<- TRUE
        OrthogonalLightingOpenGLProcessorFactory.jcell_instance <<- OrthogonalLightingOpenGLProcessorFactory.jnew_0()
    }
    invisible(NULL)
}
OrthogonalLightingOpenGLProcessorFactory.jstatic_instance <- function() { OrthogonalLightingOpenGLProcessorFactory.jclinit(); OrthogonalLightingOpenGLProcessorFactory.jcell_instance }
OrthogonalLightingOpenGLProcessorFactory.jsetstatic_instance <- function(jvalue) { OrthogonalLightingOpenGLProcessorFactory.jclinit(); OrthogonalLightingOpenGLProcessorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

OrthogonalLightingOpenGLProcessorFactory.jfields <- function(this) {
    this$sceneLightingOrthogonalModeOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    this$sceneLightsOrthogonalModeOpenGLProcessor <- NullOpenGLProcessorFactory.jm_getInstance_0()
    invisible(NULL)
}
OrthogonalLightingOpenGLProcessorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrthogonalLightingOpenGLProcessorFactory.jfields(this)
    invisible(this)
}
OrthogonalLightingOpenGLProcessorFactory.jnew_0 <- function() { this <- JR.newObject(OrthogonalLightingOpenGLProcessorFactory.jclass); OrthogonalLightingOpenGLProcessorFactory.jinit_0(this); this }

OrthogonalLightingOpenGLProcessorFactory.jm_getInstance_0 <- function() {
        return(OrthogonalLightingOpenGLProcessorFactory.jstatic_instance())
}



