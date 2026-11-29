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

BasicPaintablesCanvas.jclass <- JR.newClass("BasicPaintablesCanvas", function() GameCommandCanvas.jclass, function() list(),
    list(paintableArray = NULL, colorFillPaintable = NULL), FALSE)
BasicPaintablesCanvas.jclinitDone <- FALSE
BasicPaintablesCanvas.jclinit <- function() {
    if (!BasicPaintablesCanvas.jclinitDone) {
        BasicPaintablesCanvas.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicPaintablesCanvas.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicPaintablesCanvas.jinit_4 <- function(this, cmdListener, name, allBinaryGameLayerManager, paintableArray) {
        GameCommandCanvas.jinit_4(this, cmdListener, name, JR.send(allBinaryGameLayerManager, "jm_getBackgroundBasicColor_0"), JR.send(allBinaryGameLayerManager, "jm_getForegroundBasicColor_0"))
        BasicPaintablesCanvas.jfields(this)
        this$paintableArray <- paintableArray
        this$colorFillPaintable <- JR.send(ColorFillPaintableFactory.jm_getInstance_0(), "jm_getInstance_2", JR.send(allBinaryGameLayerManager, "jm_getBackgroundBasicColor_0"), FALSE)
    invisible(this)
}
BasicPaintablesCanvas.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(BasicPaintablesCanvas.jclass); BasicPaintablesCanvas.jinit_4(this, jp1, jp2, jp3, jp4); this }

BasicPaintablesCanvas.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$colorFillPaintable, "jm_paint_1", graphics)
        JR.send(graphics, "jm_setColor_1", this$foregroundColor)
        {
            index <- JR.i32(JR.alength(this$paintableArray) - 1)
            while (index >= 0) {
            JR.send(JR.aget(this$paintableArray, index), "jm_paint_1", graphics)
                index <- JR.i32(index - 1)
            }
        }
        JR.sendSuper(BasicPaintablesCanvas.jclass, this, "jm_paint_1", graphics)
}
JR.defineMethod(BasicPaintablesCanvas.jclass, "jm_paint_1", BasicPaintablesCanvas.jvm_paint_1)



