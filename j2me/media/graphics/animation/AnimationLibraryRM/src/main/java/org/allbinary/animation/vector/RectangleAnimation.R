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

RectangleAnimation.jclass <- JR.newClass("RectangleAnimation", function() Animation.jclass, function() list(ColorCompositeInterface.jclass),
    list(width = 0, height = 0), FALSE)
RectangleAnimation.jclinitDone <- FALSE
RectangleAnimation.jclinit <- function() {
    if (!RectangleAnimation.jclinitDone) {
        RectangleAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RectangleAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RectangleAnimation.jinit_3 <- function(this, width, height, basicColor) {
    Animation.jinit_0(this)
    RectangleAnimation.jfields(this)
        this$width <- width
        this$height <- height
        JR.send(this, "jm_setBasicColorP_1", basicColor)
    invisible(this)
}
RectangleAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(RectangleAnimation.jclass); RectangleAnimation.jinit_3(this, jp1, jp2, jp3); this }

RectangleAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(RectangleAnimation.jclass, "jm_nextFrame_0", RectangleAnimation.jvm_nextFrame_0)

RectangleAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
        JR.send(graphics, "jm_drawRect_4", x, y, this$width, this$height)
}
JR.defineMethod(RectangleAnimation.jclass, "jm_paintXY_3", RectangleAnimation.jvm_paintXY_3)

RectangleAnimation.jvm_setWidth_1 <- function(this, width) {
        this$width <- width
}
JR.defineMethod(RectangleAnimation.jclass, "jm_setWidth_1", RectangleAnimation.jvm_setWidth_1)

RectangleAnimation.jvm_setHeight_1 <- function(this, height) {
        this$height <- height
}
JR.defineMethod(RectangleAnimation.jclass, "jm_setHeight_1", RectangleAnimation.jvm_setHeight_1)

RectangleAnimation.jvm_getBasicColorP_0 <- function(this) {
        return(JR.sendSuper(RectangleAnimation.jclass, this, "jm_getBasicColorP_0"))
}
JR.defineMethod(RectangleAnimation.jclass, "jm_getBasicColorP_0", RectangleAnimation.jvm_getBasicColorP_0)

RectangleAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        JR.sendSuper(RectangleAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
}
JR.defineMethod(RectangleAnimation.jclass, "jm_setBasicColorP_1", RectangleAnimation.jvm_setBasicColorP_1)



