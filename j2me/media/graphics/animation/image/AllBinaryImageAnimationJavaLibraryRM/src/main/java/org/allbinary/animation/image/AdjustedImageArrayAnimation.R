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

AdjustedImageArrayAnimation.jclass <- JR.newClass("AdjustedImageArrayAnimation", function() ImageArrayAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AdjustedImageArrayAnimation.jclinitDone <- FALSE
AdjustedImageArrayAnimation.jclinit <- function() {
    if (!AdjustedImageArrayAnimation.jclinitDone) {
        AdjustedImageArrayAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustedImageArrayAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdjustedImageArrayAnimation.jinit_4 <- function(this, imageArray, dx, dy, animationBehavior) {
        ImageArrayAnimation.jinit_2(this, imageArray, animationBehavior)
        AdjustedImageArrayAnimation.jfields(this)
        JR.send(this, "jm_init_2", dx, dy)
    invisible(this)
}
AdjustedImageArrayAnimation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(AdjustedImageArrayAnimation.jclass); AdjustedImageArrayAnimation.jinit_4(this, jp1, jp2, jp3, jp4); this }

AdjustedImageArrayAnimation.jvm_init_2 <- function(this, dx, dy) {
        JR.send(this, "jm_setDx_1", dx)
        JR.send(this, "jm_setDy_1", dy)
}
JR.defineMethod(AdjustedImageArrayAnimation.jclass, "jm_init_2", AdjustedImageArrayAnimation.jvm_init_2)

AdjustedImageArrayAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(AdjustedImageArrayAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(y + this$dy))
}
JR.defineMethod(AdjustedImageArrayAnimation.jclass, "jm_paintXY_3", AdjustedImageArrayAnimation.jvm_paintXY_3)

AdjustedImageArrayAnimation.jvm_setDx_1 <- function(this, dx) {
        this$dx <- dx
}
JR.defineMethod(AdjustedImageArrayAnimation.jclass, "jm_setDx_1", AdjustedImageArrayAnimation.jvm_setDx_1)

AdjustedImageArrayAnimation.jvm_getDx_0 <- function(this) {
        return(this$dx)
}
JR.defineMethod(AdjustedImageArrayAnimation.jclass, "jm_getDx_0", AdjustedImageArrayAnimation.jvm_getDx_0)

AdjustedImageArrayAnimation.jvm_setDy_1 <- function(this, dy) {
        this$dy <- dy
}
JR.defineMethod(AdjustedImageArrayAnimation.jclass, "jm_setDy_1", AdjustedImageArrayAnimation.jvm_setDy_1)

AdjustedImageArrayAnimation.jvm_getDy_0 <- function(this) {
        return(this$dy)
}
JR.defineMethod(AdjustedImageArrayAnimation.jclass, "jm_getDy_0", AdjustedImageArrayAnimation.jvm_getDy_0)



