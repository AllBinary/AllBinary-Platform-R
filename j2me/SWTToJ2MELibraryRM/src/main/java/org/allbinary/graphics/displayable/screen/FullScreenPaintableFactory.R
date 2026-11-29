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
# package org.allbinary.graphics.displayable.screen

FullScreenPaintableFactory.jclass <- JR.newClass("FullScreenPaintableFactory", function() JObject.jclass, function() list(),
    list(paintable = NULL), FALSE)
FullScreenPaintableFactory.jcell_instance <- NULL
FullScreenPaintableFactory.jclinitDone <- FALSE
FullScreenPaintableFactory.jclinit <- function() {
    if (!FullScreenPaintableFactory.jclinitDone) {
        FullScreenPaintableFactory.jclinitDone <<- TRUE
        FullScreenPaintableFactory.jcell_instance <<- FullScreenPaintableFactory.jnew_0()
    }
    invisible(NULL)
}
FullScreenPaintableFactory.jstatic_instance <- function() { FullScreenPaintableFactory.jclinit(); FullScreenPaintableFactory.jcell_instance }
FullScreenPaintableFactory.jsetstatic_instance <- function(jvalue) { FullScreenPaintableFactory.jclinit(); FullScreenPaintableFactory.jcell_instance <<- jvalue; invisible(jvalue) }

FullScreenPaintableFactory.jfields <- function(this) {
    this$paintable <- FullScreenPaintable.jm_getInstance_0()
    invisible(NULL)
}
FullScreenPaintableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    FullScreenPaintableFactory.jfields(this)
    invisible(this)
}
FullScreenPaintableFactory.jnew_0 <- function() { this <- JR.newObject(FullScreenPaintableFactory.jclass); FullScreenPaintableFactory.jinit_0(this); this }

FullScreenPaintableFactory.jm_getInstance_0 <- function() {
        return(FullScreenPaintableFactory.jstatic_instance())
}



