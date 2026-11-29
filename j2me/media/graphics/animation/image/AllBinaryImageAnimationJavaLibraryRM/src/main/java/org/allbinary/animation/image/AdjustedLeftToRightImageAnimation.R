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

AdjustedLeftToRightImageAnimation.jclass <- JR.newClass("AdjustedLeftToRightImageAnimation", function() LeftToRightImageAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AdjustedLeftToRightImageAnimation.jclinitDone <- FALSE
AdjustedLeftToRightImageAnimation.jclinit <- function() {
    if (!AdjustedLeftToRightImageAnimation.jclinitDone) {
        AdjustedLeftToRightImageAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustedLeftToRightImageAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdjustedLeftToRightImageAnimation.jinit_5 <- function(this, image, sequenceArray, dx, dy, animationBehavior) {
        LeftToRightImageAnimation.jinit_3(this, image, sequenceArray, animationBehavior)
        AdjustedLeftToRightImageAnimation.jfields(this)
        JR.send(this, "jm_init_2", dx, dy)
    invisible(this)
}
AdjustedLeftToRightImageAnimation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AdjustedLeftToRightImageAnimation.jclass); AdjustedLeftToRightImageAnimation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AdjustedLeftToRightImageAnimation.jvm_init_2 <- function(this, dx, dy) {
        this$dx <- dx
        this$dy <- dy
}
JR.defineMethod(AdjustedLeftToRightImageAnimation.jclass, "jm_init_2", AdjustedLeftToRightImageAnimation.jvm_init_2)

AdjustedLeftToRightImageAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(AdjustedLeftToRightImageAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(y + this$dy))
}
JR.defineMethod(AdjustedLeftToRightImageAnimation.jclass, "jm_paintXY_3", AdjustedLeftToRightImageAnimation.jvm_paintXY_3)



