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

DemoCanvasProgressUtil.jclass <- JR.newClass("DemoCanvasProgressUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
DemoCanvasProgressUtil.jclinitDone <- FALSE
DemoCanvasProgressUtil.jclinit <- function() {
    if (!DemoCanvasProgressUtil.jclinitDone) {
        DemoCanvasProgressUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DemoCanvasProgressUtil.jfields <- function(this) {
    invisible(NULL)
}
DemoCanvasProgressUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DemoCanvasProgressUtil.jfields(this)
    invisible(this)
}
DemoCanvasProgressUtil.jnew_0 <- function() { this <- JR.newObject(DemoCanvasProgressUtil.jclass); DemoCanvasProgressUtil.jinit_0(this); this }

DemoCanvasProgressUtil.jm_showProgress_1 <- function(demoCanvas) {
        DemoCanvasProgressUtil.jm_showProgressOptionallyInTheBackground_2(demoCanvas, FALSE)
}

DemoCanvasProgressUtil.jm_showProgressOptionallyInTheBackground_2 <- function(demoCanvas, background) {
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        JR.send(progressCanvas, "jm_startBackground_1", background)
        paintableArray <- JR.newArray(NULL, 2)
        JR.aset(paintableArray, 0, progressCanvas)
        JR.aset(paintableArray, 1, JR.send(demoCanvas, "jm_getDefaultPaintableInterface_0"))
        JR.send(demoCanvas, "jm_setDefaultPaintableInterface_1", PaintableComposite.jnew_1(paintableArray))
        JR.send(demoCanvas, "jm_setPaintableInterface_1", JR.send(demoCanvas, "jm_getDefaultPaintableInterface_0"))
}



