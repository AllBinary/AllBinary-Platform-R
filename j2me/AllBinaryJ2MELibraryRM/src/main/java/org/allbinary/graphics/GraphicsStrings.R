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
# package org.allbinary.graphics

GraphicsStrings.jclass <- JR.newClass("GraphicsStrings", function() JObject.jclass, function() list(),
    list(ANIMATION = NULL, ANGLE = NULL, MOVEMENT_ANGLE = NULL, ROTATION = NULL, OPACITY = NULL, HTML = NULL, WIDTH = NULL, HEIGHT = NULL), FALSE)
GraphicsStrings.jcell_instance <- NULL
GraphicsStrings.jclinitDone <- FALSE
GraphicsStrings.jclinit <- function() {
    if (!GraphicsStrings.jclinitDone) {
        GraphicsStrings.jclinitDone <<- TRUE
        GraphicsStrings.jcell_instance <<- GraphicsStrings.jnew_0()
    }
    invisible(NULL)
}
GraphicsStrings.jstatic_instance <- function() { GraphicsStrings.jclinit(); GraphicsStrings.jcell_instance }
GraphicsStrings.jsetstatic_instance <- function(jvalue) { GraphicsStrings.jclinit(); GraphicsStrings.jcell_instance <<- jvalue; invisible(jvalue) }

GraphicsStrings.jfields <- function(this) {
    this$ANIMATION <- "animation"
    this$ANGLE <- "angle"
    this$MOVEMENT_ANGLE <- "movement_angle"
    this$ROTATION <- "rotation"
    this$OPACITY <- "opacity"
    this$HTML <- "HTML"
    this$WIDTH <- "width"
    this$HEIGHT <- "height"
    invisible(NULL)
}
GraphicsStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GraphicsStrings.jfields(this)
    invisible(this)
}
GraphicsStrings.jnew_0 <- function() { this <- JR.newObject(GraphicsStrings.jclass); GraphicsStrings.jinit_0(this); this }

GraphicsStrings.jm_getInstance_0 <- function() {
        return(GraphicsStrings.jstatic_instance())
}



