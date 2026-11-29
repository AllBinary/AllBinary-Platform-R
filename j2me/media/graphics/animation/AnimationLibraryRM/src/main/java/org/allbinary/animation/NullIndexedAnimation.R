# Generated Code Do Not Modify
# package org.allbinary.animation

NullIndexedAnimation.jclass <- JR.newClass("NullIndexedAnimation", function() IndexedAnimation.jclass, function() list(),
    list(), FALSE)
NullIndexedAnimation.jclinitDone <- FALSE
NullIndexedAnimation.jclinit <- function() {
    if (!NullIndexedAnimation.jclinitDone) {
        NullIndexedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NullIndexedAnimation.jfields <- function(this) {
    invisible(NULL)
}

NullIndexedAnimation.jinit_1 <- function(this, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        NullIndexedAnimation.jfields(this)
    invisible(this)
}
NullIndexedAnimation.jnew_1 <- function(jp1) { this <- JR.newObject(NullIndexedAnimation.jclass); NullIndexedAnimation.jinit_1(this, jp1); this }

NullIndexedAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(0)
}
JR.defineMethod(NullIndexedAnimation.jclass, "jm_getAnimationSize_0", NullIndexedAnimation.jvm_getAnimationSize_0)



