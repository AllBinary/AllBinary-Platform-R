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

AdjustedRightToLeftImageAnimation.jclass <- JR.newClass("AdjustedRightToLeftImageAnimation", function() RightToLeftImageAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AdjustedRightToLeftImageAnimation.jclinitDone <- FALSE
AdjustedRightToLeftImageAnimation.jclinit <- function() {
    if (!AdjustedRightToLeftImageAnimation.jclinitDone) {
        AdjustedRightToLeftImageAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustedRightToLeftImageAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdjustedRightToLeftImageAnimation.jinit_4 <- function(this, image, dx, dy, animationBehavior) {
        RightToLeftImageAnimation.jinit_2(this, image, animationBehavior)
        AdjustedRightToLeftImageAnimation.jfields(this)
        JR.send(this, "jm_init_2", dx, dy)
    invisible(this)
}
AdjustedRightToLeftImageAnimation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(AdjustedRightToLeftImageAnimation.jclass); AdjustedRightToLeftImageAnimation.jinit_4(this, jp1, jp2, jp3, jp4); this }

AdjustedRightToLeftImageAnimation.jvm_init_2 <- function(this, dx, dy) {
        this$dx <- dx
        this$dy <- dy
}
JR.defineMethod(AdjustedRightToLeftImageAnimation.jclass, "jm_init_2", AdjustedRightToLeftImageAnimation.jvm_init_2)

AdjustedRightToLeftImageAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(AdjustedRightToLeftImageAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(y + this$dy))
}
JR.defineMethod(AdjustedRightToLeftImageAnimation.jclass, "jm_paintXY_3", AdjustedRightToLeftImageAnimation.jvm_paintXY_3)



