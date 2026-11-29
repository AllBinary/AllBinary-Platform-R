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

#TWB - Adjustments should be done in the resource creation and not at the animation level
AdjustedImageArrayRotationAnimation.jclass <- JR.newClass("AdjustedImageArrayRotationAnimation", function() ImageArrayRotationAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AdjustedImageArrayRotationAnimation.jclinitDone <- FALSE
AdjustedImageArrayRotationAnimation.jclinit <- function() {
    if (!AdjustedImageArrayRotationAnimation.jclinitDone) {
        AdjustedImageArrayRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustedImageArrayRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdjustedImageArrayRotationAnimation.jinit_6 <- function(this, imageArray, angleInfo, totalAngle, dx, dy, animationBehavior) {
        ImageArrayRotationAnimation.jinit_4(this, imageArray, angleInfo, totalAngle, animationBehavior)
        AdjustedImageArrayRotationAnimation.jfields(this)
        JR.send(this, "jm_init_2", dx, dy)
    invisible(this)
}
AdjustedImageArrayRotationAnimation.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(AdjustedImageArrayRotationAnimation.jclass); AdjustedImageArrayRotationAnimation.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

AdjustedImageArrayRotationAnimation.jm_createAdjustedImageArrayRotationAnimationInfo_2 <- function(anyType, animationBehavior) {
        imageRotationAnimationInfo <- anyType
        return(AdjustedImageArrayRotationAnimation.jnew_6(JR.send(imageRotationAnimationInfo, "jm_getImageArray_0"), JR.send(imageRotationAnimationInfo, "jm_getAngleInfoP_0"), JR.send(imageRotationAnimationInfo, "jm_getTotalAngle_0"), JR.send(imageRotationAnimationInfo, "jm_getDx_0"), JR.send(imageRotationAnimationInfo, "jm_getDy_0"), animationBehavior))
}

AdjustedImageArrayRotationAnimation.jm_createAnimation_4 <- function(imageArray, angleInfo, totalAngle, animationBehavior) {
        return(AdjustedImageArrayRotationAnimation.jnew_6(imageArray, angleInfo, totalAngle, JR.i32(-(JR.shr(JR.send(JR.aget(imageArray, 0), "jm_getWidth_0"), 2))), JR.i32(-(JR.shr(JR.send(JR.aget(imageArray, 0), "jm_getHeight_0"), 2))), animationBehavior))
}

AdjustedImageArrayRotationAnimation.jvm_init_2 <- function(this, dx, dy) {
        JR.send(this, "jm_setDx_1", dx)
        JR.send(this, "jm_setDy_1", dy)
}
JR.defineMethod(AdjustedImageArrayRotationAnimation.jclass, "jm_init_2", AdjustedImageArrayRotationAnimation.jvm_init_2)

AdjustedImageArrayRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(AdjustedImageArrayRotationAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(y + this$dy))
}
JR.defineMethod(AdjustedImageArrayRotationAnimation.jclass, "jm_paintXY_3", AdjustedImageArrayRotationAnimation.jvm_paintXY_3)

AdjustedImageArrayRotationAnimation.jvm_setDx_1 <- function(this, dx) {
        this$dx <- dx
}
JR.defineMethod(AdjustedImageArrayRotationAnimation.jclass, "jm_setDx_1", AdjustedImageArrayRotationAnimation.jvm_setDx_1)

AdjustedImageArrayRotationAnimation.jvm_getDx_0 <- function(this) {
        return(this$dx)
}
JR.defineMethod(AdjustedImageArrayRotationAnimation.jclass, "jm_getDx_0", AdjustedImageArrayRotationAnimation.jvm_getDx_0)

AdjustedImageArrayRotationAnimation.jvm_setDy_1 <- function(this, dy) {
        this$dy <- dy
}
JR.defineMethod(AdjustedImageArrayRotationAnimation.jclass, "jm_setDy_1", AdjustedImageArrayRotationAnimation.jvm_setDy_1)

AdjustedImageArrayRotationAnimation.jvm_getDy_0 <- function(this) {
        return(this$dy)
}
JR.defineMethod(AdjustedImageArrayRotationAnimation.jclass, "jm_getDy_0", AdjustedImageArrayRotationAnimation.jvm_getDy_0)



