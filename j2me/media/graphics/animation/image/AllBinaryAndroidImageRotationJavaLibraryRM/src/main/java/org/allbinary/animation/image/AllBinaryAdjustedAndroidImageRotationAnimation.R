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

AllBinaryAdjustedAndroidImageRotationAnimation.jclass <- JR.newClass("AllBinaryAdjustedAndroidImageRotationAnimation", function() AllBinaryFlickerAndroidImageRotationAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AllBinaryAdjustedAndroidImageRotationAnimation.jclinitDone <- FALSE
AllBinaryAdjustedAndroidImageRotationAnimation.jclinit <- function() {
    if (!AllBinaryAdjustedAndroidImageRotationAnimation.jclinitDone) {
        AllBinaryAdjustedAndroidImageRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryAdjustedAndroidImageRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AllBinaryAdjustedAndroidImageRotationAnimation.jinit_7 <- function(this, originalImage, image, angleInfo, totalAngle, dx, dy, animationBehavior) {
        AllBinaryFlickerAndroidImageRotationAnimation.jinit_5(this, originalImage, image, angleInfo, totalAngle, animationBehavior)
        AllBinaryAdjustedAndroidImageRotationAnimation.jfields(this)
        JR.send(this, "jm_init_2", dx, dy)
    invisible(this)
}
AllBinaryAdjustedAndroidImageRotationAnimation.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(AllBinaryAdjustedAndroidImageRotationAnimation.jclass); AllBinaryAdjustedAndroidImageRotationAnimation.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

AllBinaryAdjustedAndroidImageRotationAnimation.jvm_init_2 <- function(this, dx, dy) {
        this$dx <- dx
        this$dy <- dy
}
JR.defineMethod(AllBinaryAdjustedAndroidImageRotationAnimation.jclass, "jm_init_2", AllBinaryAdjustedAndroidImageRotationAnimation.jvm_init_2)

AllBinaryAdjustedAndroidImageRotationAnimation.jvm_setDx_1 <- function(this, dx) {
        this$dx <- dx
}
JR.defineMethod(AllBinaryAdjustedAndroidImageRotationAnimation.jclass, "jm_setDx_1", AllBinaryAdjustedAndroidImageRotationAnimation.jvm_setDx_1)

AllBinaryAdjustedAndroidImageRotationAnimation.jvm_getDx_0 <- function(this) {
        return(this$dx)
}
JR.defineMethod(AllBinaryAdjustedAndroidImageRotationAnimation.jclass, "jm_getDx_0", AllBinaryAdjustedAndroidImageRotationAnimation.jvm_getDx_0)

AllBinaryAdjustedAndroidImageRotationAnimation.jvm_setDy_1 <- function(this, dy) {
        this$dy <- dy
}
JR.defineMethod(AllBinaryAdjustedAndroidImageRotationAnimation.jclass, "jm_setDy_1", AllBinaryAdjustedAndroidImageRotationAnimation.jvm_setDy_1)

AllBinaryAdjustedAndroidImageRotationAnimation.jvm_getDy_0 <- function(this) {
        return(this$dy)
}
JR.defineMethod(AllBinaryAdjustedAndroidImageRotationAnimation.jclass, "jm_getDy_0", AllBinaryAdjustedAndroidImageRotationAnimation.jvm_getDy_0)

AllBinaryAdjustedAndroidImageRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(AllBinaryAdjustedAndroidImageRotationAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(y + this$dy))
}
JR.defineMethod(AllBinaryAdjustedAndroidImageRotationAnimation.jclass, "jm_paintXY_3", AllBinaryAdjustedAndroidImageRotationAnimation.jvm_paintXY_3)



