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
# package org.allbinary.graphics.draw

CanvasDrawLineString.jclass <- JR.newClass("CanvasDrawLineString", function() JObject.jclass, function() list(UpdateMyFontInterface.jclass),
    list(drawStringUtil = NULL, myFontProcessor = NULL, x = 0, y = 0, fontHeight = 0), FALSE)
CanvasDrawLineString.jcell_NULL_CANVAS_DRAW_LINE_STRING <- NULL
CanvasDrawLineString.jclinitDone <- FALSE
CanvasDrawLineString.jclinit <- function() {
    if (!CanvasDrawLineString.jclinitDone) {
        CanvasDrawLineString.jclinitDone <<- TRUE
        CanvasDrawLineString.jcell_NULL_CANVAS_DRAW_LINE_STRING <<- CanvasDrawLineString.jnew_2(0, 0)
    }
    invisible(NULL)
}
CanvasDrawLineString.jstatic_NULL_CANVAS_DRAW_LINE_STRING <- function() { CanvasDrawLineString.jclinit(); CanvasDrawLineString.jcell_NULL_CANVAS_DRAW_LINE_STRING }
CanvasDrawLineString.jsetstatic_NULL_CANVAS_DRAW_LINE_STRING <- function(jvalue) { CanvasDrawLineString.jclinit(); CanvasDrawLineString.jcell_NULL_CANVAS_DRAW_LINE_STRING <<- jvalue; invisible(jvalue) }

CanvasDrawLineString.jfields <- function(this) {
    this$drawStringUtil <- DrawStringUtil.jm_getInstance_0()
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    invisible(NULL)
    invisible(NULL)
    this$fontHeight <- 0
    invisible(NULL)
}

CanvasDrawLineString.jinit_2 <- function(this, x, y) {
    JObject.jinit_0(this)
    CanvasDrawLineString.jfields(this)
        this$x <- x
        this$y <- y
    invisible(this)
}
CanvasDrawLineString.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CanvasDrawLineString.jclass); CanvasDrawLineString.jinit_2(this, jp1, jp2); this }

CanvasDrawLineString.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$fontHeight <- JR.send(font, "jm_getHeight_0")
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(CanvasDrawLineString.jclass, "jm_updateMeasurement_1", CanvasDrawLineString.jvm_updateMeasurement_1)

CanvasDrawLineString.jvm_paint_3 <- function(this, graphics, string, line) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(this$drawStringUtil, "jm_drawCenterString_6", graphics, string, 0, JR.length(string), this$x, JR.i32(this$y + (JR.imul(line, this$fontHeight))))
}
JR.defineMethod(CanvasDrawLineString.jclass, "jm_paint_3", CanvasDrawLineString.jvm_paint_3)



