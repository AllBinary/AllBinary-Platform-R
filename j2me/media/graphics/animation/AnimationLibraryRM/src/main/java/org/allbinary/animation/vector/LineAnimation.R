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
# package org.allbinary.animation.vector

LineAnimation.jclass <- JR.newClass("LineAnimation", function() Animation.jclass, function() list(ColorCompositeInterface.jclass, PositionInterface.jclass),
    list(newLine = NULL, tempLine = NULL, line = NULL), FALSE)
LineAnimation.jclinitDone <- FALSE
LineAnimation.jclinit <- function() {
    if (!LineAnimation.jclinitDone) {
        LineAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LineAnimation.jfields <- function(this) {
    this$newLine <- JR.newArray(0, 2, 2)
    this$tempLine <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY_ARRAY")
    this$line <- JR.newArray(0, 2, 2)
    invisible(NULL)
}

LineAnimation.jinit_1 <- function(this, basicColor) {
    Animation.jinit_0(this)
    LineAnimation.jfields(this)
        JR.send(this, "jm_setBasicColorP_1", basicColor)
    invisible(this)
}
LineAnimation.jnew_1 <- function(jp1) { this <- JR.newObject(LineAnimation.jclass); LineAnimation.jinit_1(this, jp1); this }

LineAnimation.jvm_init_2 <- function(this, x, y) {
        JR.aset(JR.aget(this$newLine, 0), 0, x)
        JR.aset(JR.aget(this$newLine, 0), 1, y)
        JR.aset(JR.aget(this$newLine, 1), 0, x)
        JR.aset(JR.aget(this$newLine, 1), 1, y)
        this$tempLine <- this$line
        this$line <- this$newLine
        this$newLine <- this$tempLine
}
JR.defineMethod(LineAnimation.jclass, "jm_init_2", LineAnimation.jvm_init_2)

LineAnimation.jvm_setPosition_3 <- function(this, x, y, z) {
        JR.aset(JR.aget(this$newLine, 0), 0, JR.aget(JR.aget(this$line, 1), 0))
        JR.aset(JR.aget(this$newLine, 0), 1, JR.aget(JR.aget(this$line, 1), 1))
        JR.aset(JR.aget(this$newLine, 1), 0, x)
        JR.aset(JR.aget(this$newLine, 1), 1, y)
        this$tempLine <- this$line
        this$line <- this$newLine
        this$newLine <- this$tempLine
}
JR.defineMethod(LineAnimation.jclass, "jm_setPosition_3", LineAnimation.jvm_setPosition_3)

LineAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        currentLine <- this$line
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
        JR.send(graphics, "jm_drawLine_4", JR.aget(JR.aget(currentLine, 0), 0), JR.aget(JR.aget(currentLine, 0), 1), JR.aget(JR.aget(currentLine, 1), 0), JR.aget(JR.aget(currentLine, 1), 1))
}
JR.defineMethod(LineAnimation.jclass, "jm_paintXY_3", LineAnimation.jvm_paintXY_3)

LineAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(LineAnimation.jclass, "jm_nextFrame_0", LineAnimation.jvm_nextFrame_0)

LineAnimation.jvm_getBasicColorP_0 <- function(this) {
        return(JR.sendSuper(LineAnimation.jclass, this, "jm_getBasicColorP_0"))
}
JR.defineMethod(LineAnimation.jclass, "jm_getBasicColorP_0", LineAnimation.jvm_getBasicColorP_0)

LineAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        JR.sendSuper(LineAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
}
JR.defineMethod(LineAnimation.jclass, "jm_setBasicColorP_1", LineAnimation.jvm_setBasicColorP_1)



