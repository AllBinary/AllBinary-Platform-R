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

AdjustedSpriteIndexedAnimation.jclass <- JR.newClass("AdjustedSpriteIndexedAnimation", function() SpriteIndexedAnimation.jclass, function() list(),
    list(dx = 0, dy = 0), FALSE)
AdjustedSpriteIndexedAnimation.jclinitDone <- FALSE
AdjustedSpriteIndexedAnimation.jclinit <- function() {
    if (!AdjustedSpriteIndexedAnimation.jclinitDone) {
        AdjustedSpriteIndexedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustedSpriteIndexedAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdjustedSpriteIndexedAnimation.jinit_6 <- function(this, sprite, image, basicColorArray, dx, dy, animationBehavior) {
        SpriteIndexedAnimation.jinit_4(this, sprite, image, basicColorArray, animationBehavior)
        AdjustedSpriteIndexedAnimation.jfields(this)
        this$dx <- dx
        this$dy <- dy
    invisible(this)
}
AdjustedSpriteIndexedAnimation.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(AdjustedSpriteIndexedAnimation.jclass); AdjustedSpriteIndexedAnimation.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

AdjustedSpriteIndexedAnimation.jvm_paintFrame_4 <- function(this, graphics, frame, x, y) {
        JR.send(this, "jm_setFrame_1", frame)
        JR.send(this$sprite, "jm_setPosition_2", JR.i32(x + this$dx), JR.i32(y + this$dy))
        JR.sendSuper(AdjustedSpriteIndexedAnimation.jclass, this, "jm_paint_1", graphics)
}
JR.defineMethod(AdjustedSpriteIndexedAnimation.jclass, "jm_paintFrame_4", AdjustedSpriteIndexedAnimation.jvm_paintFrame_4)

AdjustedSpriteIndexedAnimation.jvm_paintXY_3 <- function(this, g, x, y) {
        JR.send(this$sprite, "jm_setPosition_2", JR.i32(x + this$dx), JR.i32(y + this$dy))
        JR.sendSuper(AdjustedSpriteIndexedAnimation.jclass, this, "jm_paint_1", g)
}
JR.defineMethod(AdjustedSpriteIndexedAnimation.jclass, "jm_paintXY_3", AdjustedSpriteIndexedAnimation.jvm_paintXY_3)

AdjustedSpriteIndexedAnimation.jvm_paint_1 <- function(this, g) {
        JR.send(this$sprite, "jm_setPosition_2", this$dx, this$dy)
        JR.sendSuper(AdjustedSpriteIndexedAnimation.jclass, this, "jm_paint_1", g)
}
JR.defineMethod(AdjustedSpriteIndexedAnimation.jclass, "jm_paint_1", AdjustedSpriteIndexedAnimation.jvm_paint_1)



