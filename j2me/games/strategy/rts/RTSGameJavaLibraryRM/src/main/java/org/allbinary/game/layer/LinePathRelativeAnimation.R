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

LinePathRelativeAnimation.jclass <- JR.newClass("LinePathRelativeAnimation", function() LinePathAnimation.jclass, function() list(),
    list(), FALSE)
LinePathRelativeAnimation.jcell_instanceC <- NULL
LinePathRelativeAnimation.jclinitDone <- FALSE
LinePathRelativeAnimation.jclinit <- function() {
    if (!LinePathRelativeAnimation.jclinitDone) {
        LinePathRelativeAnimation.jclinitDone <<- TRUE
        LinePathRelativeAnimation.jcell_instanceC <<- LinePathRelativeAnimation.jnew_0()
    }
    invisible(NULL)
}
LinePathRelativeAnimation.jstatic_instanceC <- function() { LinePathRelativeAnimation.jclinit(); LinePathRelativeAnimation.jcell_instanceC }
LinePathRelativeAnimation.jsetstatic_instanceC <- function(jvalue) { LinePathRelativeAnimation.jclinit(); LinePathRelativeAnimation.jcell_instanceC <<- jvalue; invisible(jvalue) }

LinePathRelativeAnimation.jfields <- function(this) {
    invisible(NULL)
}
LinePathRelativeAnimation.jinit_0 <- function(this) {
    LinePathAnimation.jinit_0(this)
    LinePathRelativeAnimation.jfields(this)
    invisible(this)
}
LinePathRelativeAnimation.jnew_0 <- function() { this <- JR.newObject(LinePathRelativeAnimation.jclass); LinePathRelativeAnimation.jinit_0(this); this }

LinePathRelativeAnimation.jm_getInstance_0 <- function() {
        return(LinePathRelativeAnimation.jstatic_instanceC())
}

LinePathRelativeAnimation.jvm_paint_4 <- function(this, graphics, point, nextPoint, tiledLayer) {
        JR.send(graphics, "jm_drawLine_4", JR.i32(JR.send(nextPoint, "jm_getX_0") - JR.send(tiledLayer, "jm_getXP_0")), JR.i32(JR.send(nextPoint, "jm_getY_0") - JR.send(tiledLayer, "jm_getYP_0")), JR.i32(JR.send(point, "jm_getX_0") - JR.send(tiledLayer, "jm_getXP_0")), JR.i32(JR.send(point, "jm_getY_0") - JR.send(tiledLayer, "jm_getYP_0")))
}
JR.defineMethod(LinePathRelativeAnimation.jclass, "jm_paint_4", LinePathRelativeAnimation.jvm_paint_4)



