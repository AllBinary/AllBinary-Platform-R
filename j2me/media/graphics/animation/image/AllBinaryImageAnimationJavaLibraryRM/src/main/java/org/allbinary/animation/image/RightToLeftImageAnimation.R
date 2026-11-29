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

RightToLeftImageAnimation.jclass <- JR.newClass("RightToLeftImageAnimation", function() ImageSegmentAnimation.jclass, function() list(),
    list(startWidth = 0, currentWidth = 0, anchor = 0), FALSE)
RightToLeftImageAnimation.jclinitDone <- FALSE
RightToLeftImageAnimation.jclinit <- function() {
    if (!RightToLeftImageAnimation.jclinitDone) {
        RightToLeftImageAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RightToLeftImageAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

RightToLeftImageAnimation.jinit_2 <- function(this, image, animationBehavior) {
        ImageSegmentAnimation.jinit_3(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), animationBehavior)
        RightToLeftImageAnimation.jfields(this)
        JR.send(this, "jm_setFrame_1", JR.i32(JR.send(this, "jm_getSize_0") - 1))
    invisible(this)
}
RightToLeftImageAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RightToLeftImageAnimation.jclass); RightToLeftImageAnimation.jinit_2(this, jp1, jp2); this }

RightToLeftImageAnimation.jvm_nextFrame_0 <- function(this) {
        JR.sendSuper(RightToLeftImageAnimation.jclass, this, "jm_previousFrame_0")
        JR.send(this, "jm_update_0")
}
JR.defineMethod(RightToLeftImageAnimation.jclass, "jm_nextFrame_0", RightToLeftImageAnimation.jvm_nextFrame_0)

RightToLeftImageAnimation.jvm_previousFrame_0 <- function(this) {
        JR.sendSuper(RightToLeftImageAnimation.jclass, this, "jm_nextFrame_0")
        JR.send(this, "jm_update_0")
}
JR.defineMethod(RightToLeftImageAnimation.jclass, "jm_previousFrame_0", RightToLeftImageAnimation.jvm_previousFrame_0)

RightToLeftImageAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.sendSuper(RightToLeftImageAnimation.jclass, this, "jm_setFrame_1", index)
        JR.send(this, "jm_update_0")
}
JR.defineMethod(RightToLeftImageAnimation.jclass, "jm_setFrame_1", RightToLeftImageAnimation.jvm_setFrame_1)

RightToLeftImageAnimation.jvm_update_0 <- function(this) {
        this$startWidth <- JR.idiv(JR.imul(JR.send(this, "jm_getDrawWidth_0"), JR.send(this, "jm_getFrame_0")), JR.send(this, "jm_getSize_0"))
        this$currentWidth <- JR.i32(JR.send(this, "jm_getDrawWidth_0") - this$startWidth)
}
JR.defineMethod(RightToLeftImageAnimation.jclass, "jm_update_0", RightToLeftImageAnimation.jvm_update_0)

RightToLeftImageAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(graphics, "jm_drawRegion_9", JR.send(this, "jm_getImage_0"), this$startWidth, JR.send(this, "jm_getStartY_0"), this$currentWidth, JR.send(this, "jm_getDrawHeight_0"), Sprite.jstatic_TRANS_NONE(), JR.i32(x + this$startWidth), y, this$anchor)
}
JR.defineMethod(RightToLeftImageAnimation.jclass, "jm_paintXY_3", RightToLeftImageAnimation.jvm_paintXY_3)



