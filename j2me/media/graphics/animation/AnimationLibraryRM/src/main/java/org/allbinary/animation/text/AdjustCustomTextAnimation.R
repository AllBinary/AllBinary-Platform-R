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
# package org.allbinary.animation.text

AdjustCustomTextAnimation.jclass <- JR.newClass("AdjustCustomTextAnimation", function() CustomTextAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AdjustCustomTextAnimation.jclinitDone <- FALSE
AdjustCustomTextAnimation.jclinit <- function() {
    if (!AdjustCustomTextAnimation.jclinitDone) {
        AdjustCustomTextAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustCustomTextAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdjustCustomTextAnimation.jinit_5 <- function(this, text, fontSize, dx, dy, animationBehavior) {
        CustomTextAnimation.jinit_3(this, text, fontSize, animationBehavior)
        AdjustCustomTextAnimation.jfields(this)
        this$dx <- dx
        this$dy <- dy
    invisible(this)
}
AdjustCustomTextAnimation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AdjustCustomTextAnimation.jclass); AdjustCustomTextAnimation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AdjustCustomTextAnimation.jvm_getDx_0 <- function(this) {
        return(this$dx)
}
JR.defineMethod(AdjustCustomTextAnimation.jclass, "jm_getDx_0", AdjustCustomTextAnimation.jvm_getDx_0)

AdjustCustomTextAnimation.jvm_setDx_1 <- function(this, dx) {
        this$dx <- dx
}
JR.defineMethod(AdjustCustomTextAnimation.jclass, "jm_setDx_1", AdjustCustomTextAnimation.jvm_setDx_1)

AdjustCustomTextAnimation.jvm_getDy_0 <- function(this) {
        return(this$dy)
}
JR.defineMethod(AdjustCustomTextAnimation.jclass, "jm_getDy_0", AdjustCustomTextAnimation.jvm_getDy_0)

AdjustCustomTextAnimation.jvm_setDy_1 <- function(this, dy) {
        this$dy <- dy
}
JR.defineMethod(AdjustCustomTextAnimation.jclass, "jm_setDy_1", AdjustCustomTextAnimation.jvm_setDy_1)

AdjustCustomTextAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.sendSuper(AdjustCustomTextAnimation.jclass, this, "jm_paintXY_3", graphics, JR.i32(x + this$dx), JR.i32(y + this$dy))
}
JR.defineMethod(AdjustCustomTextAnimation.jclass, "jm_paintXY_3", AdjustCustomTextAnimation.jvm_paintXY_3)



