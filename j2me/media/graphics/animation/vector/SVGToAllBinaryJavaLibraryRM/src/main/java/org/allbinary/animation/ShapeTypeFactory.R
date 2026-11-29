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
# package org.allbinary.animation

ShapeTypeFactory.jclass <- JR.newClass("ShapeTypeFactory", function() JObject.jclass, function() list(),
    list(KEY_LINE = NULL, KEY_CIRCLE = NULL, KEY_RECTANGLE = NULL, KEY_RECT = NULL, LINE = NULL, CIRCLE = NULL, RECTANGLE = NULL), FALSE)
ShapeTypeFactory.jcell_instance <- NULL
ShapeTypeFactory.jclinitDone <- FALSE
ShapeTypeFactory.jclinit <- function() {
    if (!ShapeTypeFactory.jclinitDone) {
        ShapeTypeFactory.jclinitDone <<- TRUE
        ShapeTypeFactory.jcell_instance <<- ShapeTypeFactory.jnew_0()
    }
    invisible(NULL)
}
ShapeTypeFactory.jstatic_instance <- function() { ShapeTypeFactory.jclinit(); ShapeTypeFactory.jcell_instance }
ShapeTypeFactory.jsetstatic_instance <- function(jvalue) { ShapeTypeFactory.jclinit(); ShapeTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

ShapeTypeFactory.jfields <- function(this) {
    this$KEY_LINE <- "line"
    this$KEY_CIRCLE <- "circle"
    this$KEY_RECTANGLE <- "rectangle"
    this$KEY_RECT <- "rect"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ShapeTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShapeTypeFactory.jfields(this)
        this$LINE <- ShapeType.jnew_1(this$KEY_LINE)
        this$CIRCLE <- ShapeType.jnew_1(this$KEY_CIRCLE)
        this$RECTANGLE <- ShapeType.jnew_1(this$KEY_RECTANGLE)
    invisible(this)
}
ShapeTypeFactory.jnew_0 <- function() { this <- JR.newObject(ShapeTypeFactory.jclass); ShapeTypeFactory.jinit_0(this); this }

ShapeTypeFactory.jm_getInstance_0 <- function() {
        return(ShapeTypeFactory.jstatic_instance())
}



