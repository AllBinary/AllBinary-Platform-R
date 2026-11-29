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
# package org.allbinary.graphics.paint

PaintableComposite.jclass <- JR.newClass("PaintableComposite", function() Paintable.jclass, function() list(),
    list(paintableArray = NULL), FALSE)
PaintableComposite.jclinitDone <- FALSE
PaintableComposite.jclinit <- function() {
    if (!PaintableComposite.jclinitDone) {
        PaintableComposite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaintableComposite.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PaintableComposite.jinit_1 <- function(this, paintableArray) {
    Paintable.jinit_0(this)
    PaintableComposite.jfields(this)
        this$paintableArray <- paintableArray
    invisible(this)
}
PaintableComposite.jnew_1 <- function(jp1) { this <- JR.newObject(PaintableComposite.jclass); PaintableComposite.jinit_1(this, jp1); this }

PaintableComposite.jvm_paint_1 <- function(this, graphics) {
        {
            index <- JR.i32(JR.alength(this$paintableArray) - 1)
            while (index >= 0) {
            JR.send(JR.aget(this$paintableArray, index), "jm_paint_1", graphics)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(PaintableComposite.jclass, "jm_paint_1", PaintableComposite.jvm_paint_1)

PaintableComposite.jvm_paintThreed_1 <- function(this, graphics) {
        {
            index <- JR.i32(JR.alength(this$paintableArray) - 1)
            while (index >= 0) {
            JR.send(JR.aget(this$paintableArray, index), "jm_paintThreed_1", graphics)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(PaintableComposite.jclass, "jm_paintThreed_1", PaintableComposite.jvm_paintThreed_1)



