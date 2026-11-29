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

GameCanvasPaintHelper.jclass <- JR.newClass("GameCanvasPaintHelper", function() ProcessPaintable.jclass, function() list(),
    list(gameCanvas = NULL), FALSE)
GameCanvasPaintHelper.jclinitDone <- FALSE
GameCanvasPaintHelper.jclinit <- function() {
    if (!GameCanvasPaintHelper.jclinitDone) {
        GameCanvasPaintHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameCanvasPaintHelper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

GameCanvasPaintHelper.jinit_1 <- function(this, gameCanvas) {
    ProcessPaintable.jinit_0(this)
    GameCanvasPaintHelper.jfields(this)
        this$gameCanvas <- gameCanvas
    invisible(this)
}
GameCanvasPaintHelper.jnew_1 <- function(jp1) { this <- JR.newObject(GameCanvasPaintHelper.jclass); GameCanvasPaintHelper.jinit_1(this, jp1); this }

GameCanvasPaintHelper.jvm_process_0 <- function(this) {
}
JR.defineMethod(GameCanvasPaintHelper.jclass, "jm_process_0", GameCanvasPaintHelper.jvm_process_0)

GameCanvasPaintHelper.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$gameCanvas, "jm_draw_1", graphics)
}
JR.defineMethod(GameCanvasPaintHelper.jclass, "jm_paint_1", GameCanvasPaintHelper.jvm_paint_1)



