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
# package org.allbinary.game.layer

LinePathAnimation.jclass <- JR.newClass("LinePathAnimation", function() JObject.jclass, function() list(),
    list(), FALSE)
LinePathAnimation.jcell_instance <- NULL
LinePathAnimation.jclinitDone <- FALSE
LinePathAnimation.jclinit <- function() {
    if (!LinePathAnimation.jclinitDone) {
        LinePathAnimation.jclinitDone <<- TRUE
        LinePathAnimation.jcell_instance <<- LinePathAnimation.jnew_0()
    }
    invisible(NULL)
}
LinePathAnimation.jstatic_instance <- function() { LinePathAnimation.jclinit(); LinePathAnimation.jcell_instance }
LinePathAnimation.jsetstatic_instance <- function(jvalue) { LinePathAnimation.jclinit(); LinePathAnimation.jcell_instance <<- jvalue; invisible(jvalue) }

LinePathAnimation.jfields <- function(this) {
    invisible(NULL)
}
LinePathAnimation.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LinePathAnimation.jfields(this)
    invisible(this)
}
LinePathAnimation.jnew_0 <- function() { this <- JR.newObject(LinePathAnimation.jclass); LinePathAnimation.jinit_0(this); this }

LinePathAnimation.jm_getInstance_0 <- function() {
        return(LinePathAnimation.jstatic_instance())
}

LinePathAnimation.jvm_paint_4 <- function(this, graphics, point, nextPoint, tiledLayer) {
        JR.send(graphics, "jm_drawLine_4", JR.send(nextPoint, "jm_getX_0"), JR.send(nextPoint, "jm_getY_0"), JR.send(point, "jm_getX_0"), JR.send(point, "jm_getY_0"))
}
JR.defineMethod(LinePathAnimation.jclass, "jm_paint_4", LinePathAnimation.jvm_paint_4)



