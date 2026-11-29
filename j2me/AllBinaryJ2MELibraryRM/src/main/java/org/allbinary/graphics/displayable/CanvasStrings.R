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
# package org.allbinary.graphics.displayable

CanvasStrings.jclass <- JR.newClass("CanvasStrings", function() JObject.jclass, function() list(),
    list(CONSTRUCTOR = NULL, PAUSE = NULL, UN_PAUSE = NULL, SET_FULL_SCREEN_MODE = NULL, SIZE_CHANGED = NULL, SCALED_IMAGES = NULL, PAINT = NULL, ON_DISPLAY_CHANGE_EVENT = NULL, UPDATE_MEASUREMENT = NULL, FD_WIDTH = NULL, FD_HEIGHT = NULL, EMPTY_CHILD_NAME_LIST = NULL, ABOUT = NULL, OPTIONS = NULL, FONT_ATLAS = NULL, OBJ_MODEL = NULL, MD2_MODEL = NULL, j_PNG = NULL), FALSE)
CanvasStrings.jcell_instance <- NULL
CanvasStrings.jclinitDone <- FALSE
CanvasStrings.jclinit <- function() {
    if (!CanvasStrings.jclinitDone) {
        CanvasStrings.jclinitDone <<- TRUE
        CanvasStrings.jcell_instance <<- CanvasStrings.jnew_0()
    }
    invisible(NULL)
}
CanvasStrings.jstatic_instance <- function() { CanvasStrings.jclinit(); CanvasStrings.jcell_instance }
CanvasStrings.jsetstatic_instance <- function(jvalue) { CanvasStrings.jclinit(); CanvasStrings.jcell_instance <<- jvalue; invisible(jvalue) }

CanvasStrings.jfields <- function(this) {
    this$CONSTRUCTOR <- "MyCanvas::MyCanvas"
    this$PAUSE <- "MyCanvas::pause"
    this$UN_PAUSE <- "MyCanvas::unPause"
    this$SET_FULL_SCREEN_MODE <- "setFullScreenMode"
    this$SIZE_CHANGED <- "sizeChanged"
    this$SCALED_IMAGES <- "scaledImages"
    this$PAINT <- "paint"
    this$ON_DISPLAY_CHANGE_EVENT <- "onDisplayChangeEvent"
    this$UPDATE_MEASUREMENT <- "updateMeasurement"
    this$FD_WIDTH <- " font/display width: "
    this$FD_HEIGHT <- " font/display height: "
    this$EMPTY_CHILD_NAME_LIST <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
    this$ABOUT <- "About"
    this$OPTIONS <- "Options"
    this$FONT_ATLAS <- "/font.png"
    this$OBJ_MODEL <- "_obj"
    this$MD2_MODEL <- "_md2"
    this$j_PNG <- ".png"
    invisible(NULL)
}
CanvasStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CanvasStrings.jfields(this)
    invisible(this)
}
CanvasStrings.jnew_0 <- function() { this <- JR.newObject(CanvasStrings.jclass); CanvasStrings.jinit_0(this); this }

CanvasStrings.jm_getInstance_0 <- function() {
        return(CanvasStrings.jstatic_instance())
}



