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

BottomToTopImageAnimation.jclass <- JR.newClass("BottomToTopImageAnimation", function() ImageSegmentAnimation.jclass, function() list(),
    list(startHeight = 0, currentHeight = 0, anchor = 0), FALSE)
BottomToTopImageAnimation.jclinitDone <- FALSE
BottomToTopImageAnimation.jclinit <- function() {
    if (!BottomToTopImageAnimation.jclinitDone) {
        BottomToTopImageAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BottomToTopImageAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

BottomToTopImageAnimation.jinit_2 <- function(this, image, animationBehavior) {
        ImageSegmentAnimation.jinit_3(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), animationBehavior)
        BottomToTopImageAnimation.jfields(this)
        JR.send(this, "jm_setFrame_1", JR.i32(JR.send(this, "jm_getSize_0") - 1))
    invisible(this)
}
BottomToTopImageAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BottomToTopImageAnimation.jclass); BottomToTopImageAnimation.jinit_2(this, jp1, jp2); this }

BottomToTopImageAnimation.jvm_nextFrame_0 <- function(this) {
        JR.sendSuper(BottomToTopImageAnimation.jclass, this, "jm_previousFrame_0")
        JR.send(this, "jm_update_0")
}
JR.defineMethod(BottomToTopImageAnimation.jclass, "jm_nextFrame_0", BottomToTopImageAnimation.jvm_nextFrame_0)

BottomToTopImageAnimation.jvm_previousFrame_0 <- function(this) {
        JR.sendSuper(BottomToTopImageAnimation.jclass, this, "jm_nextFrame_0")
        JR.send(this, "jm_update_0")
}
JR.defineMethod(BottomToTopImageAnimation.jclass, "jm_previousFrame_0", BottomToTopImageAnimation.jvm_previousFrame_0)

BottomToTopImageAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.sendSuper(BottomToTopImageAnimation.jclass, this, "jm_setFrame_1", index)
        JR.send(this, "jm_update_0")
}
JR.defineMethod(BottomToTopImageAnimation.jclass, "jm_setFrame_1", BottomToTopImageAnimation.jvm_setFrame_1)

BottomToTopImageAnimation.jvm_update_0 <- function(this) {
        this$startHeight <- JR.idiv(JR.imul(JR.send(this, "jm_getDrawHeight_0"), JR.send(this, "jm_getFrame_0")), JR.send(this, "jm_getSize_0"))
        this$currentHeight <- JR.i32(JR.send(this, "jm_getDrawHeight_0") - this$startHeight)
}
JR.defineMethod(BottomToTopImageAnimation.jclass, "jm_update_0", BottomToTopImageAnimation.jvm_update_0)

BottomToTopImageAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(graphics, "jm_drawRegion_9", JR.send(this, "jm_getImage_0"), JR.send(this, "jm_getStartX_0"), this$startHeight, JR.send(this, "jm_getDrawWidth_0"), this$currentHeight, Sprite.jstatic_TRANS_NONE(), x, JR.i32(y + this$startHeight), this$anchor)
}
JR.defineMethod(BottomToTopImageAnimation.jclass, "jm_paintXY_3", BottomToTopImageAnimation.jvm_paintXY_3)



