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

NullIndexedAnimationInner.jclass <- JR.newClass("NullIndexedAnimationInner", function() NullIndexedAnimation.jclass, function() list(),
    list(), FALSE)
NullIndexedAnimationInner.jclinitDone <- FALSE
NullIndexedAnimationInner.jclinit <- function() {
    if (!NullIndexedAnimationInner.jclinitDone) {
        NullIndexedAnimationInner.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NullIndexedAnimationInner.jfields <- function(this) {
    invisible(NULL)
}

NullIndexedAnimationInner.jinit_0 <- function(this) {
        NullIndexedAnimation.jinit_1(this, IndexedAnimationBehavior.jnew_2(1, 250))
        NullIndexedAnimationInner.jfields(this)
    invisible(this)
}
NullIndexedAnimationInner.jnew_0 <- function() { this <- JR.newObject(NullIndexedAnimationInner.jclass); NullIndexedAnimationInner.jinit_0(this); this }

NullIndexedAnimationInner.jvm_paintXY_3 <- function(this, graphics, x, y) {
}
JR.defineMethod(NullIndexedAnimationInner.jclass, "jm_paintXY_3", NullIndexedAnimationInner.jvm_paintXY_3)



