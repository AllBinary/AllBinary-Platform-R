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

LeftToRightImageAnimation.jclass <- JR.newClass("LeftToRightImageAnimation", function() ImageSegmentAnimation.jclass, function() list(),
    list(currentWidth = 0, anchor = 0), FALSE)
LeftToRightImageAnimation.jclinitDone <- FALSE
LeftToRightImageAnimation.jclinit <- function() {
    if (!LeftToRightImageAnimation.jclinitDone) {
        LeftToRightImageAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LeftToRightImageAnimation.jfields <- function(this) {
    invisible(NULL)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

LeftToRightImageAnimation.jinit_3 <- function(this, image, sequenceArray, animationBehavior) {
        ImageSegmentAnimation.jinit_3(this, image, sequenceArray, animationBehavior)
        LeftToRightImageAnimation.jfields(this)
        this$currentWidth <- 0
        if (JR.same(JR.aget(JR.send(this, "jm_getSequence_0"), 0), JR.i32(-1))) {
            JR.send(this, "jm_setFrame_1", JR.i32(JR.send(this, "jm_getSize_0") - 1))
        }
    invisible(this)
}
LeftToRightImageAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(LeftToRightImageAnimation.jclass); LeftToRightImageAnimation.jinit_3(this, jp1, jp2, jp3); this }

LeftToRightImageAnimation.jvm_nextFrame_0 <- function(this) {
        if (JR.same(JR.aget(JR.send(this, "jm_getSequence_0"), 0), JR.i32(-1))) {
            JR.sendSuper(LeftToRightImageAnimation.jclass, this, "jm_previousFrame_0")
        } else {
            JR.sendSuper(LeftToRightImageAnimation.jclass, this, "jm_nextFrame_0")
        }
        JR.send(this, "jm_update_0")
}
JR.defineMethod(LeftToRightImageAnimation.jclass, "jm_nextFrame_0", LeftToRightImageAnimation.jvm_nextFrame_0)

LeftToRightImageAnimation.jvm_previousFrame_0 <- function(this) {
        if (JR.same(JR.aget(JR.send(this, "jm_getSequence_0"), 0), JR.i32(-1))) {
            JR.sendSuper(LeftToRightImageAnimation.jclass, this, "jm_nextFrame_0")
        } else {
            JR.sendSuper(LeftToRightImageAnimation.jclass, this, "jm_previousFrame_0")
        }
        JR.send(this, "jm_update_0")
}
JR.defineMethod(LeftToRightImageAnimation.jclass, "jm_previousFrame_0", LeftToRightImageAnimation.jvm_previousFrame_0)

LeftToRightImageAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.sendSuper(LeftToRightImageAnimation.jclass, this, "jm_setFrame_1", index)
        JR.send(this, "jm_update_0")
}
JR.defineMethod(LeftToRightImageAnimation.jclass, "jm_setFrame_1", LeftToRightImageAnimation.jvm_setFrame_1)

LeftToRightImageAnimation.jvm_update_0 <- function(this) {
        this$currentWidth <- JR.idiv(JR.imul(JR.send(this, "jm_getDrawWidth_0"), JR.send(this, "jm_getFrame_0")), JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(LeftToRightImageAnimation.jclass, "jm_update_0", LeftToRightImageAnimation.jvm_update_0)

LeftToRightImageAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(graphics, "jm_drawRegion_9", JR.send(this, "jm_getImage_0"), JR.send(this, "jm_getStartX_0"), JR.send(this, "jm_getStartY_0"), this$currentWidth, JR.send(this, "jm_getDrawHeight_0"), Sprite.jstatic_TRANS_NONE(), x, y, this$anchor)
}
JR.defineMethod(LeftToRightImageAnimation.jclass, "jm_paintXY_3", LeftToRightImageAnimation.jvm_paintXY_3)



