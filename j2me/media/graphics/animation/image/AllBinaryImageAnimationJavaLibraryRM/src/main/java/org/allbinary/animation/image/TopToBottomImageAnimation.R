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

TopToBottomImageAnimation.jclass <- JR.newClass("TopToBottomImageAnimation", function() ImageSegmentAnimation.jclass, function() list(),
    list(currentHeight = 0, anchor = 0), FALSE)
TopToBottomImageAnimation.jclinitDone <- FALSE
TopToBottomImageAnimation.jclinit <- function() {
    if (!TopToBottomImageAnimation.jclinitDone) {
        TopToBottomImageAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TopToBottomImageAnimation.jfields <- function(this) {
    invisible(NULL)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

TopToBottomImageAnimation.jinit_3 <- function(this, image, sequenceArray, animationBehavior) {
        ImageSegmentAnimation.jinit_3(this, image, sequenceArray, animationBehavior)
        TopToBottomImageAnimation.jfields(this)
        this$currentHeight <- 0
        if (JR.same(JR.aget(JR.send(this, "jm_getSequence_0"), 0), JR.i32(-1))) {
            JR.send(this, "jm_setFrame_1", JR.i32(JR.send(this, "jm_getSize_0") - 1))
        }
    invisible(this)
}
TopToBottomImageAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(TopToBottomImageAnimation.jclass); TopToBottomImageAnimation.jinit_3(this, jp1, jp2, jp3); this }

TopToBottomImageAnimation.jvm_nextFrame_0 <- function(this) {
        if (JR.same(JR.aget(JR.send(this, "jm_getSequence_0"), 0), JR.i32(-1))) {
            JR.sendSuper(TopToBottomImageAnimation.jclass, this, "jm_previousFrame_0")
        } else {
            JR.sendSuper(TopToBottomImageAnimation.jclass, this, "jm_nextFrame_0")
        }
        JR.send(this, "jm_update_0")
}
JR.defineMethod(TopToBottomImageAnimation.jclass, "jm_nextFrame_0", TopToBottomImageAnimation.jvm_nextFrame_0)

TopToBottomImageAnimation.jvm_previousFrame_0 <- function(this) {
        if (JR.same(JR.aget(JR.send(this, "jm_getSequence_0"), 0), JR.i32(-1))) {
            JR.sendSuper(TopToBottomImageAnimation.jclass, this, "jm_nextFrame_0")
        } else {
            JR.sendSuper(TopToBottomImageAnimation.jclass, this, "jm_previousFrame_0")
        }
        JR.send(this, "jm_update_0")
}
JR.defineMethod(TopToBottomImageAnimation.jclass, "jm_previousFrame_0", TopToBottomImageAnimation.jvm_previousFrame_0)

TopToBottomImageAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.sendSuper(TopToBottomImageAnimation.jclass, this, "jm_setFrame_1", index)
        JR.send(this, "jm_update_0")
}
JR.defineMethod(TopToBottomImageAnimation.jclass, "jm_setFrame_1", TopToBottomImageAnimation.jvm_setFrame_1)

TopToBottomImageAnimation.jvm_update_0 <- function(this) {
        this$currentHeight <- JR.idiv(JR.imul(JR.send(this, "jm_getDrawHeight_0"), JR.send(this, "jm_getFrame_0")), JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(TopToBottomImageAnimation.jclass, "jm_update_0", TopToBottomImageAnimation.jvm_update_0)

TopToBottomImageAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(graphics, "jm_drawRegion_9", JR.send(this, "jm_getImage_0"), JR.send(this, "jm_getStartX_0"), JR.send(this, "jm_getStartY_0"), JR.send(this, "jm_getDrawWidth_0"), this$currentHeight, Sprite.jstatic_TRANS_NONE(), x, y, this$anchor)
}
JR.defineMethod(TopToBottomImageAnimation.jclass, "jm_paintXY_3", TopToBottomImageAnimation.jvm_paintXY_3)



