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
# package org.allbinary.game.layer

PaintableLayerComposite.jclass <- JR.newClass("PaintableLayerComposite", function() Paintable.jclass, function() list(),
    list(paintableArray = NULL), FALSE)
PaintableLayerComposite.jclinitDone <- FALSE
PaintableLayerComposite.jclinit <- function() {
    if (!PaintableLayerComposite.jclinitDone) {
        PaintableLayerComposite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaintableLayerComposite.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PaintableLayerComposite.jinit_1 <- function(this, paintableArray) {
    Paintable.jinit_0(this)
    PaintableLayerComposite.jfields(this)
        this$paintableArray <- paintableArray
    invisible(this)
}
PaintableLayerComposite.jnew_1 <- function(jp1) { this <- JR.newObject(PaintableLayerComposite.jclass); PaintableLayerComposite.jinit_1(this, jp1); this }

PaintableLayerComposite.jvm_paint_1 <- function(this, graphics) {
        {
            index <- JR.alength(this$paintableArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(JR.aget(this$paintableArray, index), "jm_paint_1", graphics)
            }
        }
}
JR.defineMethod(PaintableLayerComposite.jclass, "jm_paint_1", PaintableLayerComposite.jvm_paint_1)

PaintableLayerComposite.jvm_paintThreed_1 <- function(this, graphics) {
        paintableInterface <- NULL
        {
            index <- JR.alength(this$paintableArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            paintableInterface <- JR.aget(this$paintableArray, index)
            JR.send(paintableInterface, "jm_paintThreed_1", graphics)
            }
        }
}
JR.defineMethod(PaintableLayerComposite.jclass, "jm_paintThreed_1", PaintableLayerComposite.jvm_paintThreed_1)



