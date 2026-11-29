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
# package org.allbinary.graphics.canvas.transition.progress

ProgressPaintable.jclass <- JR.newClass("ProgressPaintable", function() Paintable.jclass, function() list(),
    list(progressCanvas = NULL), FALSE)
ProgressPaintable.jclinitDone <- FALSE
ProgressPaintable.jclinit <- function() {
    if (!ProgressPaintable.jclinitDone) {
        ProgressPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProgressPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ProgressPaintable.jinit_1 <- function(this, progressCanvas) {
    Paintable.jinit_0(this)
    ProgressPaintable.jfields(this)
        this$progressCanvas <- progressCanvas
    invisible(this)
}
ProgressPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(ProgressPaintable.jclass); ProgressPaintable.jinit_1(this, jp1); this }

ProgressPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$progressCanvas, "jm_paint2_1", graphics)
}
JR.defineMethod(ProgressPaintable.jclass, "jm_paint_1", ProgressPaintable.jvm_paint_1)



