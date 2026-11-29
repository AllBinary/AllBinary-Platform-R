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

SWTBlackPaintable.jclass <- JR.newClass("SWTBlackPaintable", function() Paintable.jclass, function() list(),
    list(basicSetColorUtil = NULL, BLACK = NULL), FALSE)
SWTBlackPaintable.jclinitDone <- FALSE
SWTBlackPaintable.jclinit <- function() {
    if (!SWTBlackPaintable.jclinitDone) {
        SWTBlackPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SWTBlackPaintable.jfields <- function(this) {
    this$basicSetColorUtil <- BasicColorSetUtil.jm_getInstance_0()
    this$BLACK <- JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK")
    invisible(NULL)
}
SWTBlackPaintable.jinit_0 <- function(this) {
    Paintable.jinit_0(this)
    SWTBlackPaintable.jfields(this)
    invisible(this)
}
SWTBlackPaintable.jnew_0 <- function() { this <- JR.newObject(SWTBlackPaintable.jclass); SWTBlackPaintable.jinit_0(this); this }

SWTBlackPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, this$BLACK)
}
JR.defineMethod(SWTBlackPaintable.jclass, "jm_paint_1", SWTBlackPaintable.jvm_paint_1)



