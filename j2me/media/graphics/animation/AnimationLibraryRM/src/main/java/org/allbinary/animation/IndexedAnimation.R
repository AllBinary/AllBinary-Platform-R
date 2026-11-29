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
# package org.allbinary.animation

IndexedAnimation.jclass <- JR.newClass("IndexedAnimation", function() Animation.jclass, function() list(IndexedAnimationInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, animationBehaviorP = NULL), FALSE)
IndexedAnimation.jclinitDone <- FALSE
IndexedAnimation.jclinit <- function() {
    if (!IndexedAnimation.jclinitDone) {
        IndexedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IndexedAnimation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

IndexedAnimation.jinit_1 <- function(this, animationBehavior) {
    Animation.jinit_0(this)
    IndexedAnimation.jfields(this)
        this$animationBehaviorP <- animationBehavior
    invisible(this)
}
IndexedAnimation.jnew_1 <- function(jp1) { this <- JR.newObject(IndexedAnimation.jclass); IndexedAnimation.jinit_1(this, jp1); this }

IndexedAnimation.jvm_getAnimationBehavior_0 <- function(this) {
        return(this$animationBehaviorP)
}
JR.defineMethod(IndexedAnimation.jclass, "jm_getAnimationBehavior_0", IndexedAnimation.jvm_getAnimationBehavior_0)

IndexedAnimation.jvm_reset_0 <- function(this) {
        JR.send(this$animationBehaviorP, "jm_reset_0")
        JR.send(this, "jm_setFrame_1", 0)
}
JR.defineMethod(IndexedAnimation.jclass, "jm_reset_0", IndexedAnimation.jvm_reset_0)

IndexedAnimation.jvm_setFrame_1 <- function(this, index) {
}
JR.defineMethod(IndexedAnimation.jclass, "jm_setFrame_1", IndexedAnimation.jvm_setFrame_1)

IndexedAnimation.jvm_getFrame_0 <- function(this) {
        return(0)
}
JR.defineMethod(IndexedAnimation.jclass, "jm_getFrame_0", IndexedAnimation.jvm_getFrame_0)

IndexedAnimation.jvm_getAnimationSize_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(IndexedAnimation.jclass, "jm_getAnimationSize_0", IndexedAnimation.jvm_getAnimationSize_0)

IndexedAnimation.jvm_getSize_0 <- function(this) {
        return(0)
}
JR.defineMethod(IndexedAnimation.jclass, "jm_getSize_0", IndexedAnimation.jvm_getSize_0)

IndexedAnimation.jvm_previousFrame_0 <- function(this) {
}
JR.defineMethod(IndexedAnimation.jclass, "jm_previousFrame_0", IndexedAnimation.jvm_previousFrame_0)

IndexedAnimation.jvm_isLastFrame_0 <- function(this) {
        if (JR.send(this, "jm_getFrame_0") == JR.i32(JR.send(this, "jm_getSize_0") - 1)) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(IndexedAnimation.jclass, "jm_isLastFrame_0", IndexedAnimation.jvm_isLastFrame_0)

IndexedAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(IndexedAnimation.jclass, "jm_setSequence_1", IndexedAnimation.jvm_setSequence_1)

IndexedAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(IndexedAnimation.jclass, "jm_getSequence_0", IndexedAnimation.jvm_getSequence_0)

IndexedAnimation.jvm_setState_1 <- function(this, indexedAnimation) {
        JR.send(this, "jm_setFrame_1", JR.send(indexedAnimation, "jm_getFrame_0"))
        JR.send(this, "jm_setDx_1", JR.send(indexedAnimation, "jm_getDx_0"))
        JR.send(this, "jm_setDy_1", JR.send(indexedAnimation, "jm_getDy_0"))
}
JR.defineMethod(IndexedAnimation.jclass, "jm_setState_1", IndexedAnimation.jvm_setState_1)

IndexedAnimation.jvm_getWidth_0 <- function(this) {
        return(0)
}
JR.defineMethod(IndexedAnimation.jclass, "jm_getWidth_0", IndexedAnimation.jvm_getWidth_0)

IndexedAnimation.jvm_getHeight_0 <- function(this) {
        return(0)
}
JR.defineMethod(IndexedAnimation.jclass, "jm_getHeight_0", IndexedAnimation.jvm_getHeight_0)



