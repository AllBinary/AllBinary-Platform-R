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

AllBinaryAdjustedJ2SEImageRotationAnimation.jclass <- JR.newClass("AllBinaryAdjustedJ2SEImageRotationAnimation", function() AllBinaryJ2SEImageRotationAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AllBinaryAdjustedJ2SEImageRotationAnimation.jclinitDone <- FALSE
AllBinaryAdjustedJ2SEImageRotationAnimation.jclinit <- function() {
    if (!AllBinaryAdjustedJ2SEImageRotationAnimation.jclinitDone) {
        AllBinaryAdjustedJ2SEImageRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryAdjustedJ2SEImageRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AllBinaryAdjustedJ2SEImageRotationAnimation.jinit_7 <- function(this, originalImage, image, angleInfo, totalAngle, dx, dy, animationBehavior) {
        AllBinaryJ2SEImageRotationAnimation.jinit_5(this, originalImage, image, angleInfo, totalAngle, animationBehavior)
        AllBinaryAdjustedJ2SEImageRotationAnimation.jfields(this)
        JR.send(this, "jm_init_2", dx, dy)
    invisible(this)
}
AllBinaryAdjustedJ2SEImageRotationAnimation.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(AllBinaryAdjustedJ2SEImageRotationAnimation.jclass); AllBinaryAdjustedJ2SEImageRotationAnimation.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_init_2 <- function(this, dx, dy) {
        this$dx <- dx
        this$dy <- dy
}
JR.defineMethod(AllBinaryAdjustedJ2SEImageRotationAnimation.jclass, "jm_init_2", AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_init_2)

AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_setDx_1 <- function(this, dx) {
        this$dx <- dx
}
JR.defineMethod(AllBinaryAdjustedJ2SEImageRotationAnimation.jclass, "jm_setDx_1", AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_setDx_1)

AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_getDx_0 <- function(this) {
        return(this$dx)
}
JR.defineMethod(AllBinaryAdjustedJ2SEImageRotationAnimation.jclass, "jm_getDx_0", AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_getDx_0)

AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_setDy_1 <- function(this, dy) {
        this$dy <- dy
}
JR.defineMethod(AllBinaryAdjustedJ2SEImageRotationAnimation.jclass, "jm_setDy_1", AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_setDy_1)

AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_getDy_0 <- function(this) {
        return(this$dy)
}
JR.defineMethod(AllBinaryAdjustedJ2SEImageRotationAnimation.jclass, "jm_getDy_0", AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_getDy_0)

AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(AllBinaryAdjustedJ2SEImageRotationAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(y + this$dy))
}
JR.defineMethod(AllBinaryAdjustedJ2SEImageRotationAnimation.jclass, "jm_paintXY_3", AllBinaryAdjustedJ2SEImageRotationAnimation.jvm_paintXY_3)



