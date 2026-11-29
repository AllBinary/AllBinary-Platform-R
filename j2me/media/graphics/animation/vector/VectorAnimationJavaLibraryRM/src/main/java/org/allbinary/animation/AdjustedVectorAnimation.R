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
# package org.allbinary.animation

AdjustedVectorAnimation.jclass <- JR.newClass("AdjustedVectorAnimation", function() VectorAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AdjustedVectorAnimation.jclinitDone <- FALSE
AdjustedVectorAnimation.jclinit <- function() {
    if (!AdjustedVectorAnimation.jclinitDone) {
        AdjustedVectorAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustedVectorAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdjustedVectorAnimation.jinit_5 <- function(this, currentPoints, basicColor, dx, dy, animationBehavior) {
        VectorAnimation.jinit_3(this, currentPoints, basicColor, animationBehavior)
        AdjustedVectorAnimation.jfields(this)
        this$dx <- dx
        this$dy <- dy
    invisible(this)
}
AdjustedVectorAnimation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AdjustedVectorAnimation.jclass); AdjustedVectorAnimation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AdjustedVectorAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(AdjustedVectorAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(y + this$dy))
}
JR.defineMethod(AdjustedVectorAnimation.jclass, "jm_paintXY_3", AdjustedVectorAnimation.jvm_paintXY_3)



