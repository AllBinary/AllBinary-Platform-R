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
# package org.allbinary.animation.caption

CaptionAnimation.jclass <- JR.newClass("CaptionAnimation", function() Animation.jclass, function() list(),
    list(animationInterface = NULL, overlayAnimationInterface = NULL, captionDx = 0, captionDy = 0, dx = 0, dy = 0), FALSE)
CaptionAnimation.jclinitDone <- FALSE
CaptionAnimation.jclinit <- function() {
    if (!CaptionAnimation.jclinitDone) {
        CaptionAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CaptionAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CaptionAnimation.jinit_6 <- function(this, animationInterface, overlayAnimationInterface, captionDx, captionDy, dx, dy) {
    Animation.jinit_0(this)
    CaptionAnimation.jfields(this)
        this$animationInterface <- animationInterface
        this$overlayAnimationInterface <- overlayAnimationInterface
        this$captionDx <- captionDx
        this$captionDy <- captionDy
        this$dx <- dx
        this$dy <- dy
    invisible(this)
}
CaptionAnimation.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(CaptionAnimation.jclass); CaptionAnimation.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

CaptionAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(CaptionAnimation.jclass, "jm_nextFrame_0", CaptionAnimation.jvm_nextFrame_0)

CaptionAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, JR.i32(x + this$captionDx), JR.i32(y + this$captionDy))
        JR.send(this$overlayAnimationInterface, "jm_paintXY_3", graphics, JR.i32(JR.i32(x + this$captionDx) + this$dx), JR.i32(JR.i32(y + this$captionDy) + this$dy))
}
JR.defineMethod(CaptionAnimation.jclass, "jm_paintXY_3", CaptionAnimation.jvm_paintXY_3)

CaptionAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
        JR.send(this$animationInterface, "jm_paintThreedXYZ_4", graphics, JR.i32(x + this$captionDx), JR.i32(y + this$captionDy), z)
        JR.send(this$overlayAnimationInterface, "jm_paintThreedXYZ_4", graphics, JR.i32(JR.i32(x + this$captionDx) + this$dx), JR.i32(JR.i32(y + this$captionDy) + this$dy), z)
}
JR.defineMethod(CaptionAnimation.jclass, "jm_paintThreedXYZ_4", CaptionAnimation.jvm_paintThreedXYZ_4)



