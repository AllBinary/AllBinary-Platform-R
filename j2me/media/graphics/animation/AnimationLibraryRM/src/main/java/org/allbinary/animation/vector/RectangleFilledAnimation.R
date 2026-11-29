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

RectangleFilledAnimation.jclass <- JR.newClass("RectangleFilledAnimation", function() Animation.jclass, function() list(ColorCompositeInterface.jclass),
    list(widthP = 0, heightP = 0), FALSE)
RectangleFilledAnimation.jclinitDone <- FALSE
RectangleFilledAnimation.jclinit <- function() {
    if (!RectangleFilledAnimation.jclinitDone) {
        RectangleFilledAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RectangleFilledAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RectangleFilledAnimation.jinit_3 <- function(this, width, height, basicColor) {
    Animation.jinit_0(this)
    RectangleFilledAnimation.jfields(this)
        this$widthP <- width
        this$heightP <- height
        JR.send(this, "jm_setBasicColorP_1", basicColor)
    invisible(this)
}
RectangleFilledAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(RectangleFilledAnimation.jclass); RectangleFilledAnimation.jinit_3(this, jp1, jp2, jp3); this }

RectangleFilledAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(RectangleFilledAnimation.jclass, "jm_nextFrame_0", RectangleFilledAnimation.jvm_nextFrame_0)

RectangleFilledAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
        JR.send(graphics, "jm_fillRect_4", x, y, this$widthP, this$heightP)
}
JR.defineMethod(RectangleFilledAnimation.jclass, "jm_paintXY_3", RectangleFilledAnimation.jvm_paintXY_3)

RectangleFilledAnimation.jvm_setWidth_1 <- function(this, width) {
        this$widthP <- width
}
JR.defineMethod(RectangleFilledAnimation.jclass, "jm_setWidth_1", RectangleFilledAnimation.jvm_setWidth_1)

RectangleFilledAnimation.jvm_setHeight_1 <- function(this, height) {
        this$heightP <- height
}
JR.defineMethod(RectangleFilledAnimation.jclass, "jm_setHeight_1", RectangleFilledAnimation.jvm_setHeight_1)

RectangleFilledAnimation.jvm_getBasicColorP_0 <- function(this) {
        return(JR.sendSuper(RectangleFilledAnimation.jclass, this, "jm_getBasicColorP_0"))
}
JR.defineMethod(RectangleFilledAnimation.jclass, "jm_getBasicColorP_0", RectangleFilledAnimation.jvm_getBasicColorP_0)

RectangleFilledAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        JR.sendSuper(RectangleFilledAnimation.jclass, this, "jm_setBasicColorP_1", basicColor)
}
JR.defineMethod(RectangleFilledAnimation.jclass, "jm_setBasicColorP_1", RectangleFilledAnimation.jvm_setBasicColorP_1)



