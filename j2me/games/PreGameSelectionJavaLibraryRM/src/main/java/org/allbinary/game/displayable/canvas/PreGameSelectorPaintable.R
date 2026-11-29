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

PreGameSelectorPaintable.jclass <- JR.newClass("PreGameSelectorPaintable", function() InitUpdatePaintable.jclass, function() list(),
    list(title = NULL, canvasDrawLineString = NULL, preGameScrollSelectionForm = NULL), FALSE)
PreGameSelectorPaintable.jclinitDone <- FALSE
PreGameSelectorPaintable.jclinit <- function() {
    if (!PreGameSelectorPaintable.jclinitDone) {
        PreGameSelectorPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PreGameSelectorPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PreGameSelectorPaintable.jinit_2 <- function(this, title, preGameScrollSelectionForm) {
    InitUpdatePaintable.jinit_0(this)
    PreGameSelectorPaintable.jfields(this)
        this$title <- title
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        this$canvasDrawLineString <- CanvasDrawLineString.jnew_2(JR.send(displayInfo, "jm_getLastHalfWidth_0"), 0)
        this$preGameScrollSelectionForm <- preGameScrollSelectionForm
    invisible(this)
}
PreGameSelectorPaintable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PreGameSelectorPaintable.jclass); PreGameSelectorPaintable.jinit_2(this, jp1, jp2); this }

PreGameSelectorPaintable.jvm_update_0 <- function(this) {
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        this$canvasDrawLineString <- CanvasDrawLineString.jnew_2(JR.send(displayInfo, "jm_getLastHalfWidth_0"), 0)
}
JR.defineMethod(PreGameSelectorPaintable.jclass, "jm_update_0", PreGameSelectorPaintable.jvm_update_0)

PreGameSelectorPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(graphics, "jm_setColor_1", JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"), "jm_intValue_0"))
        JR.send(this$canvasDrawLineString, "jm_paint_3", graphics, this$title, 0)
        JR.send(JR.send(this, "jm_getPreGameSelectionForm_0"), "jm_paint_1", graphics)
}
JR.defineMethod(PreGameSelectorPaintable.jclass, "jm_paint_1", PreGameSelectorPaintable.jvm_paint_1)

PreGameSelectorPaintable.jvm_getPreGameSelectionForm_0 <- function(this) {
        return(this$preGameScrollSelectionForm)
}
JR.defineMethod(PreGameSelectorPaintable.jclass, "jm_getPreGameSelectionForm_0", PreGameSelectorPaintable.jvm_getPreGameSelectionForm_0)



