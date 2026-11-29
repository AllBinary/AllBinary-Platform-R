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

RectangleAdjustedAnimation.jclass <- JR.newClass("RectangleAdjustedAnimation", function() Animation.jclass, function() list(ColorCompositeInterface.jclass),
    list(width = 0, height = 0, offsetX = 0, offsetY = 0), FALSE)
RectangleAdjustedAnimation.jclinitDone <- FALSE
RectangleAdjustedAnimation.jclinit <- function() {
    if (!RectangleAdjustedAnimation.jclinitDone) {
        RectangleAdjustedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RectangleAdjustedAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RectangleAdjustedAnimation.jinit_5 <- function(this, width, height, offsetX, offsetY, basicColor) {
    Animation.jinit_0(this)
    RectangleAdjustedAnimation.jfields(this)
        this$width <- width
        this$height <- height
        this$offsetX <- offsetX
        this$offsetY <- offsetY
        JR.send(this, "jm_setBasicColorP_1", basicColor)
    invisible(this)
}
RectangleAdjustedAnimation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(RectangleAdjustedAnimation.jclass); RectangleAdjustedAnimation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

RectangleAdjustedAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(RectangleAdjustedAnimation.jclass, "jm_nextFrame_0", RectangleAdjustedAnimation.jvm_nextFrame_0)

RectangleAdjustedAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
        JR.send(graphics, "jm_drawRect_4", JR.i32(x + this$offsetX), JR.i32(y + this$offsetY), this$width, this$height)
}
JR.defineMethod(RectangleAdjustedAnimation.jclass, "jm_paintXY_3", RectangleAdjustedAnimation.jvm_paintXY_3)

RectangleAdjustedAnimation.jvm_setWidth_1 <- function(this, width) {
        this$width <- width
}
JR.defineMethod(RectangleAdjustedAnimation.jclass, "jm_setWidth_1", RectangleAdjustedAnimation.jvm_setWidth_1)

RectangleAdjustedAnimation.jvm_setHeight_1 <- function(this, height) {
        this$height <- height
}
JR.defineMethod(RectangleAdjustedAnimation.jclass, "jm_setHeight_1", RectangleAdjustedAnimation.jvm_setHeight_1)

RectangleAdjustedAnimation.jvm_setOffsetX_1 <- function(this, offsetX) {
        this$offsetX <- offsetX
}
JR.defineMethod(RectangleAdjustedAnimation.jclass, "jm_setOffsetX_1", RectangleAdjustedAnimation.jvm_setOffsetX_1)

RectangleAdjustedAnimation.jvm_setOffsetY_1 <- function(this, offsetY) {
        this$offsetY <- offsetY
}
JR.defineMethod(RectangleAdjustedAnimation.jclass, "jm_setOffsetY_1", RectangleAdjustedAnimation.jvm_setOffsetY_1)

RectangleAdjustedAnimation.jvm_getBasicColorP_0 <- function(this) {
        return(JR.sendSuper(RectangleAdjustedAnimation.jclass, this, "jm_getBasicColorP_0"))
}
JR.defineMethod(RectangleAdjustedAnimation.jclass, "jm_getBasicColorP_0", RectangleAdjustedAnimation.jvm_getBasicColorP_0)

RectangleAdjustedAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        JR.sendSuper(RectangleAdjustedAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
}
JR.defineMethod(RectangleAdjustedAnimation.jclass, "jm_setBasicColorP_1", RectangleAdjustedAnimation.jvm_setBasicColorP_1)



