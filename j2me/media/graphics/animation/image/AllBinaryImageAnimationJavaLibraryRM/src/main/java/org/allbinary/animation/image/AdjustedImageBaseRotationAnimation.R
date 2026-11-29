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

AdjustedImageBaseRotationAnimation.jclass <- JR.newClass("AdjustedImageBaseRotationAnimation", function() ImageBaseRotationAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AdjustedImageBaseRotationAnimation.jclinitDone <- FALSE
AdjustedImageBaseRotationAnimation.jclinit <- function() {
    if (!AdjustedImageBaseRotationAnimation.jclinitDone) {
        AdjustedImageBaseRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustedImageBaseRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdjustedImageBaseRotationAnimation.jinit_6 <- function(this, image, angleInfo, totalAngle, dx, dy, animationBehavior) {
        ImageBaseRotationAnimation.jinit_4(this, image, angleInfo, totalAngle, animationBehavior)
        AdjustedImageBaseRotationAnimation.jfields(this)
        JR.send(this, "jm_init_2", dx, dy)
    invisible(this)
}
AdjustedImageBaseRotationAnimation.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(AdjustedImageBaseRotationAnimation.jclass); AdjustedImageBaseRotationAnimation.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

AdjustedImageBaseRotationAnimation.jvm_init_2 <- function(this, dx, dy) {
        this$dx <- dx
        this$dy <- dy
}
JR.defineMethod(AdjustedImageBaseRotationAnimation.jclass, "jm_init_2", AdjustedImageBaseRotationAnimation.jvm_init_2)

AdjustedImageBaseRotationAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(AdjustedImageBaseRotationAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(y + this$dy))
}
JR.defineMethod(AdjustedImageBaseRotationAnimation.jclass, "jm_paintXY_3", AdjustedImageBaseRotationAnimation.jvm_paintXY_3)



