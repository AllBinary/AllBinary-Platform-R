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
# package org.allbinary.animation.special

SpecialAnimation.jclass <- JR.newClass("SpecialAnimation", function() IndexedAnimation.jclass, function() list(SpecialAnimationInterface.jclass),
    list(), FALSE)
SpecialAnimation.jcell_NULL_SPECIAL_ANIMATION <- NULL
SpecialAnimation.jclinitDone <- FALSE
SpecialAnimation.jclinit <- function() {
    if (!SpecialAnimation.jclinitDone) {
        SpecialAnimation.jclinitDone <<- TRUE
        SpecialAnimation.jcell_NULL_SPECIAL_ANIMATION <<- SpecialAnimation.jnew_1(IndexedAnimationBehavior.jnew_2(1, 250))
    }
    invisible(NULL)
}
SpecialAnimation.jstatic_NULL_SPECIAL_ANIMATION <- function() { SpecialAnimation.jclinit(); SpecialAnimation.jcell_NULL_SPECIAL_ANIMATION }
SpecialAnimation.jsetstatic_NULL_SPECIAL_ANIMATION <- function(jvalue) { SpecialAnimation.jclinit(); SpecialAnimation.jcell_NULL_SPECIAL_ANIMATION <<- jvalue; invisible(jvalue) }

SpecialAnimation.jfields <- function(this) {
    invisible(NULL)
}

SpecialAnimation.jinit_1 <- function(this, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        SpecialAnimation.jfields(this)
    invisible(this)
}
SpecialAnimation.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialAnimation.jclass); SpecialAnimation.jinit_1(this, jp1); this }

SpecialAnimation.jm_getInstance_0 <- function() {
        return(SpecialAnimation.jstatic_NULL_SPECIAL_ANIMATION())
}

SpecialAnimation.jvm_nextFrame_0 <- function(this) {
        indexedAnimationBehavior <- (this$animationBehaviorP)
        JR.set(indexedAnimationBehavior, "loopIndex", JR.i32(JR.get(indexedAnimationBehavior, "loopIndex") + 1))
}
JR.defineMethod(SpecialAnimation.jclass, "jm_nextFrame_0", SpecialAnimation.jvm_nextFrame_0)

SpecialAnimation.jvm_setLastFrame_0 <- function(this) {
}
JR.defineMethod(SpecialAnimation.jclass, "jm_setLastFrame_0", SpecialAnimation.jvm_setLastFrame_0)

SpecialAnimation.jvm_isComplete_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(SpecialAnimation.jclass, "jm_isComplete_0", SpecialAnimation.jvm_isComplete_0)

SpecialAnimation.jvm_open_0 <- function(this) {
}
JR.defineMethod(SpecialAnimation.jclass, "jm_open_0", SpecialAnimation.jvm_open_0)

SpecialAnimation.jvm_close_0 <- function(this) {
}
JR.defineMethod(SpecialAnimation.jclass, "jm_close_0", SpecialAnimation.jvm_close_0)

SpecialAnimation.jvm_process_0 <- function(this) {
}
JR.defineMethod(SpecialAnimation.jclass, "jm_process_0", SpecialAnimation.jvm_process_0)



