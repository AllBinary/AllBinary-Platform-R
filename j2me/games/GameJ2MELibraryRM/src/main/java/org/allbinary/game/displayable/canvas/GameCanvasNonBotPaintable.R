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

GameCanvasNonBotPaintable.jclass <- JR.newClass("GameCanvasNonBotPaintable", function() Paintable.jclass, function() list(),
    list(gameCanvas = NULL), FALSE)
GameCanvasNonBotPaintable.jclinitDone <- FALSE
GameCanvasNonBotPaintable.jclinit <- function() {
    if (!GameCanvasNonBotPaintable.jclinitDone) {
        GameCanvasNonBotPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameCanvasNonBotPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

GameCanvasNonBotPaintable.jinit_1 <- function(this, gameCanvas) {
    Paintable.jinit_0(this)
    GameCanvasNonBotPaintable.jfields(this)
        this$gameCanvas <- gameCanvas
    invisible(this)
}
GameCanvasNonBotPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(GameCanvasNonBotPaintable.jclass); GameCanvasNonBotPaintable.jinit_1(this, jp1); this }

GameCanvasNonBotPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$gameCanvas, "jm_nonBotPaint_1", graphics)
}
JR.defineMethod(GameCanvasNonBotPaintable.jclass, "jm_paint_1", GameCanvasNonBotPaintable.jvm_paint_1)



