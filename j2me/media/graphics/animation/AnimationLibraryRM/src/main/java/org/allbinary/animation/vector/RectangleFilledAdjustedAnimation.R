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

RectangleFilledAdjustedAnimation.jclass <- JR.newClass("RectangleFilledAdjustedAnimation", function() RectangleFilledAnimation.jclass, function() list(ColorCompositeInterface.jclass),
    list(offsetX = 0, offsetY = 0), FALSE)
RectangleFilledAdjustedAnimation.jclinitDone <- FALSE
RectangleFilledAdjustedAnimation.jclinit <- function() {
    if (!RectangleFilledAdjustedAnimation.jclinitDone) {
        RectangleFilledAdjustedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RectangleFilledAdjustedAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RectangleFilledAdjustedAnimation.jinit_5 <- function(this, width, height, offsetX, offsetY, basicColor) {
        RectangleFilledAnimation.jinit_3(this, width, height, basicColor)
        RectangleFilledAdjustedAnimation.jfields(this)
        this$offsetX <- offsetX
        this$offsetY <- offsetY
        JR.send(this, "jm_setBasicColorP_1", basicColor)
    invisible(this)
}
RectangleFilledAdjustedAnimation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(RectangleFilledAdjustedAnimation.jclass); RectangleFilledAdjustedAnimation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

RectangleFilledAdjustedAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(RectangleFilledAdjustedAnimation.jclass, "jm_nextFrame_0", RectangleFilledAdjustedAnimation.jvm_nextFrame_0)

RectangleFilledAdjustedAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
        JR.sendSuper(RectangleFilledAdjustedAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$offsetX), JR.i32(y + this$offsetY))
}
JR.defineMethod(RectangleFilledAdjustedAnimation.jclass, "jm_paintXY_3", RectangleFilledAdjustedAnimation.jvm_paintXY_3)

RectangleFilledAdjustedAnimation.jvm_setOffsetX_1 <- function(this, offsetX) {
        this$offsetX <- offsetX
}
JR.defineMethod(RectangleFilledAdjustedAnimation.jclass, "jm_setOffsetX_1", RectangleFilledAdjustedAnimation.jvm_setOffsetX_1)

RectangleFilledAdjustedAnimation.jvm_setOffsetY_1 <- function(this, offsetY) {
        this$offsetY <- offsetY
}
JR.defineMethod(RectangleFilledAdjustedAnimation.jclass, "jm_setOffsetY_1", RectangleFilledAdjustedAnimation.jvm_setOffsetY_1)

RectangleFilledAdjustedAnimation.jvm_getBasicColorP_0 <- function(this) {
        return(JR.sendSuper(RectangleFilledAdjustedAnimation.jclass, this, "jm_getBasicColorP_0"))
}
JR.defineMethod(RectangleFilledAdjustedAnimation.jclass, "jm_getBasicColorP_0", RectangleFilledAdjustedAnimation.jvm_getBasicColorP_0)

RectangleFilledAdjustedAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        JR.sendSuper(RectangleFilledAdjustedAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
}
JR.defineMethod(RectangleFilledAdjustedAnimation.jclass, "jm_setBasicColorP_1", RectangleFilledAdjustedAnimation.jvm_setBasicColorP_1)



