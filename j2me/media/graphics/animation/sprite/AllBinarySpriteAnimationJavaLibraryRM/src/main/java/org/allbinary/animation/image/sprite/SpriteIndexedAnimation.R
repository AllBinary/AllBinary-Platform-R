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

SpriteIndexedAnimation.jclass <- JR.newClass("SpriteIndexedAnimation", function() IndexedAnimation.jclass, function() list(ColorCompositeInterface.jclass),
    list(sprite = NULL, image = NULL, basicColorArray = NULL), FALSE)
SpriteIndexedAnimation.jclinitDone <- FALSE
SpriteIndexedAnimation.jclinit <- function() {
    if (!SpriteIndexedAnimation.jclinitDone) {
        SpriteIndexedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpriteIndexedAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SpriteIndexedAnimation.jinit_4 <- function(this, sprite, image, basicColorArray, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        SpriteIndexedAnimation.jfields(this)
        this$sprite <- sprite
        this$image <- image
        this$basicColorArray <- basicColorArray
        if (JR.alength(this$basicColorArray) != 0 && JR.send(this, "jm_getSize_0") != JR.alength(this$basicColorArray)) {
            JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "TOTAL_LABEL")), "jm_appendint_1", JR.send(this, "jm_getSize_0")), "jm_append_1", "!="), "jm_appendint_1", JR.alength(this$basicColorArray)))))
        }
    invisible(this)
}
SpriteIndexedAnimation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(SpriteIndexedAnimation.jclass); SpriteIndexedAnimation.jinit_4(this, jp1, jp2, jp3, jp4); this }

SpriteIndexedAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_getAnimationSize_0", SpriteIndexedAnimation.jvm_getAnimationSize_0)

SpriteIndexedAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        {
            index <- 0
            while (index < JR.alength(this$basicColorArray)) {
            if (JR.same(basicColor, JR.aget(this$basicColorArray, index))) {
                JR.send(this, "jm_setFrame_1", index)
                break
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_setBasicColorP_1", SpriteIndexedAnimation.jvm_setBasicColorP_1)

SpriteIndexedAnimation.jvm_getBasicColorP_0 <- function(this) {
        if (JR.alength(this$basicColorArray) < JR.send(this, "jm_getFrame_0")) {
            return(JR.aget(this$basicColorArray, JR.send(this, "jm_getFrame_0")))
        } else {
            return(JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE"))
        }
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_getBasicColorP_0", SpriteIndexedAnimation.jvm_getBasicColorP_0)

SpriteIndexedAnimation.jvm_paintFrame_4 <- function(this, graphics, frame, x, y) {
        JR.send(this, "jm_setFrame_1", frame)
        JR.send(this$sprite, "jm_setPosition_2", x, y)
        JR.send(this$sprite, "jm_paint_1", graphics)
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_paintFrame_4", SpriteIndexedAnimation.jvm_paintFrame_4)

SpriteIndexedAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$sprite, "jm_setPosition_2", x, y)
        JR.send(this$sprite, "jm_paint_1", graphics)
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_paintXY_3", SpriteIndexedAnimation.jvm_paintXY_3)

SpriteIndexedAnimation.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$sprite, "jm_paint_1", graphics)
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_paint_1", SpriteIndexedAnimation.jvm_paint_1)

SpriteIndexedAnimation.jvm_nextFrame_0 <- function(this) {
        JR.send(this$sprite, "jm_nextFrame_0")
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_nextFrame_0", SpriteIndexedAnimation.jvm_nextFrame_0)

SpriteIndexedAnimation.jvm_previousFrame_0 <- function(this) {
        JR.send(this$sprite, "jm_prevFrame_0")
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_previousFrame_0", SpriteIndexedAnimation.jvm_previousFrame_0)

SpriteIndexedAnimation.jvm_getSize_0 <- function(this) {
        return(JR.send(this$sprite, "jm_getRawFrameCount_0"))
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_getSize_0", SpriteIndexedAnimation.jvm_getSize_0)

SpriteIndexedAnimation.jvm_setFrame_1 <- function(this, frame) {
        JR.send(this$sprite, "jm_setFrame_1", frame)
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_setFrame_1", SpriteIndexedAnimation.jvm_setFrame_1)

SpriteIndexedAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(this$sprite, "jm_getFrame_0"))
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_getFrame_0", SpriteIndexedAnimation.jvm_getFrame_0)

SpriteIndexedAnimation.jvm_isLastFrame_0 <- function(this) {
        if (JR.same(JR.send(this$sprite, "jm_getFrame_0"), JR.i32(JR.send(this, "jm_getSize_0") - 1))) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_isLastFrame_0", SpriteIndexedAnimation.jvm_isLastFrame_0)

SpriteIndexedAnimation.jvm_getLastFrame_0 <- function(this) {
        return(JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_getLastFrame_0", SpriteIndexedAnimation.jvm_getLastFrame_0)

SpriteIndexedAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_setSequence_1", SpriteIndexedAnimation.jvm_setSequence_1)

SpriteIndexedAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_getSequence_0", SpriteIndexedAnimation.jvm_getSequence_0)

SpriteIndexedAnimation.jvm_close_0 <- function(this) {
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_close_0", SpriteIndexedAnimation.jvm_close_0)

SpriteIndexedAnimation.jvm_finalize_0 <- function(this) {
}
JR.defineMethod(SpriteIndexedAnimation.jclass, "jm_finalize_0", SpriteIndexedAnimation.jvm_finalize_0)



