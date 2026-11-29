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
# package org.allbinary.animation.image.sprite

AllBinaryAdjustedSpriteRotationAnimation.jclass <- JR.newClass("AllBinaryAdjustedSpriteRotationAnimation", function() AllBinarySpriteRotationAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AllBinaryAdjustedSpriteRotationAnimation.jclinitDone <- FALSE
AllBinaryAdjustedSpriteRotationAnimation.jclinit <- function() {
    if (!AllBinaryAdjustedSpriteRotationAnimation.jclinitDone) {
        AllBinaryAdjustedSpriteRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryAdjustedSpriteRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AllBinaryAdjustedSpriteRotationAnimation.jinit_5 <- function(this, sprite, image, dx, dy, animationBehavior) {
        AllBinarySpriteRotationAnimation.jinit_3(this, sprite, image, animationBehavior)
        AllBinaryAdjustedSpriteRotationAnimation.jfields(this)
        this$dx <- dx
        this$dy <- dy
    invisible(this)
}
AllBinaryAdjustedSpriteRotationAnimation.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AllBinaryAdjustedSpriteRotationAnimation.jclass); AllBinaryAdjustedSpriteRotationAnimation.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AllBinaryAdjustedSpriteRotationAnimation.jvm_paintXY_3 <- function(this, g, x, y) {
        JR.send(this$sprite, "jm_setPosition_2", JR.i32(x + this$dx), JR.i32(y + this$dy))
        JR.send(this, "jm_paint_1", g)
}
JR.defineMethod(AllBinaryAdjustedSpriteRotationAnimation.jclass, "jm_paintXY_3", AllBinaryAdjustedSpriteRotationAnimation.jvm_paintXY_3)



