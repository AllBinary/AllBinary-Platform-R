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

BufferedGameCanvasPaintHelper.jclass <- JR.newClass("BufferedGameCanvasPaintHelper", function() ProcessPaintable.jclass, function() list(),
    list(gameCanvas = NULL, offScreenImage = NULL, previousImage = NULL, circularIndexUtil = NULL, drawCircularIndexUtil = NULL, anchor = 0), FALSE)
BufferedGameCanvasPaintHelper.jcell_MAX_IMAGES <- 0
BufferedGameCanvasPaintHelper.jclinitDone <- FALSE
BufferedGameCanvasPaintHelper.jclinit <- function() {
    if (!BufferedGameCanvasPaintHelper.jclinitDone) {
        BufferedGameCanvasPaintHelper.jclinitDone <<- TRUE
        BufferedGameCanvasPaintHelper.jcell_MAX_IMAGES <<- 4
    }
    invisible(NULL)
}
BufferedGameCanvasPaintHelper.jstatic_MAX_IMAGES <- function() { BufferedGameCanvasPaintHelper.jclinit(); BufferedGameCanvasPaintHelper.jcell_MAX_IMAGES }
BufferedGameCanvasPaintHelper.jsetstatic_MAX_IMAGES <- function(jvalue) { BufferedGameCanvasPaintHelper.jclinit(); BufferedGameCanvasPaintHelper.jcell_MAX_IMAGES <<- jvalue; invisible(jvalue) }

BufferedGameCanvasPaintHelper.jfields <- function(this) {
    this$gameCanvas <- NullCanvas.jstatic_NULL_CANVAS()
    this$offScreenImage <- JR.newArray(NULL, BufferedGameCanvasPaintHelper.jstatic_MAX_IMAGES())
    this$previousImage <- NullImage.jstatic_NULL_IMAGE()
    this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(BufferedGameCanvasPaintHelper.jstatic_MAX_IMAGES())
    this$drawCircularIndexUtil <- CircularIndexUtil.jm_createInstanceAt_2(JR.i32(BufferedGameCanvasPaintHelper.jstatic_MAX_IMAGES() - 1), BufferedGameCanvasPaintHelper.jstatic_MAX_IMAGES())
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

BufferedGameCanvasPaintHelper.jinit_1 <- function(this, gameCanvas) {
    ProcessPaintable.jinit_0(this)
    BufferedGameCanvasPaintHelper.jfields(this)
        JR.throw(Exception.jnew_1("No Longer Used"))
    invisible(this)
}
BufferedGameCanvasPaintHelper.jnew_1 <- function(jp1) { this <- JR.newObject(BufferedGameCanvasPaintHelper.jclass); BufferedGameCanvasPaintHelper.jinit_1(this, jp1); this }

BufferedGameCanvasPaintHelper.jvm_process_0 <- function(this) {
        myCanvas <- (this$gameCanvas)
        JR.send(myCanvas, "jm_draw_1", JR.send(JR.aget(this$offScreenImage, JR.send(this$circularIndexUtil, "jm_getIndex_0")), "jm_getGraphics_0"))
        JR.send(this$circularIndexUtil, "jm_next_0")
        JR.send(this$drawCircularIndexUtil, "jm_next_0")
}
JR.defineMethod(BufferedGameCanvasPaintHelper.jclass, "jm_process_0", BufferedGameCanvasPaintHelper.jvm_process_0)

BufferedGameCanvasPaintHelper.jvm_paint_1 <- function(this, graphics) {
        this$previousImage <- JR.aget(this$offScreenImage, JR.send(this$drawCircularIndexUtil, "jm_getIndex_0"))
        JR.send(graphics, "jm_drawImage_4", this$previousImage, 0, 0, this$anchor)
}
JR.defineMethod(BufferedGameCanvasPaintHelper.jclass, "jm_paint_1", BufferedGameCanvasPaintHelper.jvm_paint_1)



