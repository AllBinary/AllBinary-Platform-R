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
# package org.allbinary.animation.image

AllBinaryAdjustedHTMLImageRotationAnimation.jclass <- JR.newClass("AllBinaryAdjustedHTMLImageRotationAnimation", function() AllBinaryHTMLImageRotationAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AllBinaryAdjustedHTMLImageRotationAnimation.jclinitDone <- FALSE
AllBinaryAdjustedHTMLImageRotationAnimation.jclinit <- function() {
    if (!AllBinaryAdjustedHTMLImageRotationAnimation.jclinitDone) {
        AllBinaryAdjustedHTMLImageRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryAdjustedHTMLImageRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AllBinaryAdjustedHTMLImageRotationAnimation.jinit_7 <- function(this, originalImage, image, angleInfo, totalAngle, dx, dy, animationBehavior) {
        AllBinaryHTMLImageRotationAnimation.jinit_5(this, originalImage, image, angleInfo, totalAngle, animationBehavior)
        AllBinaryAdjustedHTMLImageRotationAnimation.jfields(this)
        JR.send(this, "jm_init_2", dx, dy)
    invisible(this)
}
AllBinaryAdjustedHTMLImageRotationAnimation.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(AllBinaryAdjustedHTMLImageRotationAnimation.jclass); AllBinaryAdjustedHTMLImageRotationAnimation.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

AllBinaryAdjustedHTMLImageRotationAnimation.jvm_init_2 <- function(this, dx, dy) {
        this$dx <- dx
        this$dy <- dy
}
JR.defineMethod(AllBinaryAdjustedHTMLImageRotationAnimation.jclass, "jm_init_2", AllBinaryAdjustedHTMLImageRotationAnimation.jvm_init_2)

AllBinaryAdjustedHTMLImageRotationAnimation.jvm_setDx_1 <- function(this, dx) {
        this$dx <- dx
}
JR.defineMethod(AllBinaryAdjustedHTMLImageRotationAnimation.jclass, "jm_setDx_1", AllBinaryAdjustedHTMLImageRotationAnimation.jvm_setDx_1)

AllBinaryAdjustedHTMLImageRotationAnimation.jvm_getDx_0 <- function(this) {
        return(this$dx)
}
JR.defineMethod(AllBinaryAdjustedHTMLImageRotationAnimation.jclass, "jm_getDx_0", AllBinaryAdjustedHTMLImageRotationAnimation.jvm_getDx_0)

AllBinaryAdjustedHTMLImageRotationAnimation.jvm_setDy_1 <- function(this, dy) {
        this$dy <- dy
}
JR.defineMethod(AllBinaryAdjustedHTMLImageRotationAnimation.jclass, "jm_setDy_1", AllBinaryAdjustedHTMLImageRotationAnimation.jvm_setDy_1)

AllBinaryAdjustedHTMLImageRotationAnimation.jvm_getDy_0 <- function(this) {
        return(this$dy)
}
JR.defineMethod(AllBinaryAdjustedHTMLImageRotationAnimation.jclass, "jm_getDy_0", AllBinaryAdjustedHTMLImageRotationAnimation.jvm_getDy_0)

AllBinaryAdjustedHTMLImageRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(AllBinaryAdjustedHTMLImageRotationAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(y + this$dy))
}
JR.defineMethod(AllBinaryAdjustedHTMLImageRotationAnimation.jclass, "jm_paintXY_3", AllBinaryAdjustedHTMLImageRotationAnimation.jvm_paintXY_3)



