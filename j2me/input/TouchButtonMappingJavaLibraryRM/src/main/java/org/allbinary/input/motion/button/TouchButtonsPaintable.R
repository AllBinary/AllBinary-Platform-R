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
# package org.allbinary.input.motion.button

TouchButtonsPaintable.jclass <- JR.newClass("TouchButtonsPaintable", function() Paintable.jclass, function() list(),
    list(foregroundBasicColor = NULL, foregroundColor = 0, basicSetColorUtil = NULL, touchButtonFactory = NULL), FALSE)
TouchButtonsPaintable.jclinitDone <- FALSE
TouchButtonsPaintable.jclinit <- function() {
    if (!TouchButtonsPaintable.jclinitDone) {
        TouchButtonsPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonsPaintable.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$basicSetColorUtil <- BasicColorSetUtil.jm_getInstance_0()
    this$touchButtonFactory <- TouchButtonFactory.jm_getInstance_0()
    invisible(NULL)
}

TouchButtonsPaintable.jinit_1 <- function(this, basicColor) {
    Paintable.jinit_0(this)
    TouchButtonsPaintable.jfields(this)
        this$foregroundBasicColor <- basicColor
        this$foregroundColor <- JR.send(basicColor, "jm_intValue_0")
    invisible(this)
}
TouchButtonsPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(TouchButtonsPaintable.jclass); TouchButtonsPaintable.jinit_1(this, jp1); this }

TouchButtonsPaintable.jvm_paint_1 <- function(this, graphics) {
        list <- JR.send(this$touchButtonFactory, "jm_getList_0")
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, this$foregroundBasicColor, this$foregroundColor)
        touchButton <- NULL
        {
            index <- JR.send(list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            touchButton <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(touchButton, "jm_paint_1", graphics)
            }
        }
        {
            index <- JR.send(list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            touchButton <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(touchButton, "jm_paintHint_1", graphics)
            }
        }
}
JR.defineMethod(TouchButtonsPaintable.jclass, "jm_paint_1", TouchButtonsPaintable.jvm_paint_1)



