# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

AdjustedImageAnimation.jclass <- JR.newClass("AdjustedImageAnimation", function() ImageAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AdjustedImageAnimation.jclinitDone <- FALSE
AdjustedImageAnimation.jclinit <- function() {
    if (!AdjustedImageAnimation.jclinitDone) {
        AdjustedImageAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustedImageAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdjustedImageAnimation.jinit_4 <- function(this, image, dx, dy, animationBehavior) {
        ImageAnimation.jinit_2(this, image, animationBehavior)
        AdjustedImageAnimation.jfields(this)
        JR.send(this, "jm_init_2", dx, dy)
    invisible(this)
}
AdjustedImageAnimation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(AdjustedImageAnimation.jclass); AdjustedImageAnimation.jinit_4(this, jp1, jp2, jp3, jp4); this }

AdjustedImageAnimation.jvm_init_2 <- function(this, dx, dy) {
        JR.send(this, "jm_setDx_1", dx)
        JR.send(this, "jm_setDy_1", dy)
}
JR.defineMethod(AdjustedImageAnimation.jclass, "jm_init_2", AdjustedImageAnimation.jvm_init_2)

AdjustedImageAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(AdjustedImageAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(y + this$dy))
}
JR.defineMethod(AdjustedImageAnimation.jclass, "jm_paintXY_3", AdjustedImageAnimation.jvm_paintXY_3)

AdjustedImageAnimation.jvm_setDx_1 <- function(this, dx) {
        this$dx <- dx
}
JR.defineMethod(AdjustedImageAnimation.jclass, "jm_setDx_1", AdjustedImageAnimation.jvm_setDx_1)

AdjustedImageAnimation.jvm_getDx_0 <- function(this) {
        return(this$dx)
}
JR.defineMethod(AdjustedImageAnimation.jclass, "jm_getDx_0", AdjustedImageAnimation.jvm_getDx_0)

AdjustedImageAnimation.jvm_setDy_1 <- function(this, dy) {
        this$dy <- dy
}
JR.defineMethod(AdjustedImageAnimation.jclass, "jm_setDy_1", AdjustedImageAnimation.jvm_setDy_1)

AdjustedImageAnimation.jvm_getDy_0 <- function(this) {
        return(this$dy)
}
JR.defineMethod(AdjustedImageAnimation.jclass, "jm_getDy_0", AdjustedImageAnimation.jvm_getDy_0)



