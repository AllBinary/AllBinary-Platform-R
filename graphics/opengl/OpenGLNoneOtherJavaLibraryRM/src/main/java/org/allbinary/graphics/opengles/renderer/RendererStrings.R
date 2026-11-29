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
# package org.allbinary.graphics.opengles.renderer

RendererStrings.jclass <- JR.newClass("RendererStrings", function() JObject.jclass, function() list(),
    list(ON_SURFACE_CREATED = NULL, ON_SURFACE_CHANGED = NULL, ON_DRAW_FRAME = NULL, ON_DRAW_FRAME_THREED = NULL, ON_DRAW_FRAME_2D = NULL), FALSE)
RendererStrings.jcell_instance <- NULL
RendererStrings.jclinitDone <- FALSE
RendererStrings.jclinit <- function() {
    if (!RendererStrings.jclinitDone) {
        RendererStrings.jclinitDone <<- TRUE
        RendererStrings.jcell_instance <<- RendererStrings.jnew_0()
    }
    invisible(NULL)
}
RendererStrings.jstatic_instance <- function() { RendererStrings.jclinit(); RendererStrings.jcell_instance }
RendererStrings.jsetstatic_instance <- function(jvalue) { RendererStrings.jclinit(); RendererStrings.jcell_instance <<- jvalue; invisible(jvalue) }

RendererStrings.jfields <- function(this) {
    this$ON_SURFACE_CREATED <- "onSurfaceCreated"
    this$ON_SURFACE_CHANGED <- "onSurfaceChanged"
    this$ON_DRAW_FRAME <- "onDrawFrame"
    this$ON_DRAW_FRAME_THREED <- "onDrawFrameThreed"
    this$ON_DRAW_FRAME_2D <- "onDrawFrame2d"
    invisible(NULL)
}
RendererStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RendererStrings.jfields(this)
    invisible(this)
}
RendererStrings.jnew_0 <- function() { this <- JR.newObject(RendererStrings.jclass); RendererStrings.jinit_0(this); this }

RendererStrings.jm_getInstance_0 <- function() {
        return(RendererStrings.jstatic_instance())
}



