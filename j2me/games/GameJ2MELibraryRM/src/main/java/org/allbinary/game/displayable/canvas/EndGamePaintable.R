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
# package org.allbinary.game.displayable.canvas

EndGamePaintable.jclass <- JR.newClass("EndGamePaintable", function() Paintable.jclass, function() list(),
    list(gameCanvas = NULL), FALSE)
EndGamePaintable.jclinitDone <- FALSE
EndGamePaintable.jclinit <- function() {
    if (!EndGamePaintable.jclinitDone) {
        EndGamePaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EndGamePaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

EndGamePaintable.jinit_1 <- function(this, gameCanvas) {
    Paintable.jinit_0(this)
    EndGamePaintable.jfields(this)
        this$gameCanvas <- gameCanvas
    invisible(this)
}
EndGamePaintable.jnew_1 <- function(jp1) { this <- JR.newObject(EndGamePaintable.jclass); EndGamePaintable.jinit_1(this, jp1); this }

EndGamePaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$gameCanvas, "jm_paintGameOver_1", graphics)
}
JR.defineMethod(EndGamePaintable.jclass, "jm_paint_1", EndGamePaintable.jvm_paint_1)



