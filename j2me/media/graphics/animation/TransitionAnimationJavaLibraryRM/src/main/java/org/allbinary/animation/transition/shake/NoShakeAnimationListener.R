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
# package org.allbinary.animation.transition.shake

NoShakeAnimationListener.jclass <- JR.newClass("NoShakeAnimationListener", function() ShakeAnimationListener.jclass, function() list(),
    list(), FALSE)
NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER <- NULL
NoShakeAnimationListener.jclinitDone <- FALSE
NoShakeAnimationListener.jclinit <- function() {
    if (!NoShakeAnimationListener.jclinitDone) {
        NoShakeAnimationListener.jclinitDone <<- TRUE
        NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER <<- NoShakeAnimationListener.jnew_0()
    }
    invisible(NULL)
}
NoShakeAnimationListener.jstatic_NO_SHAKE_ANIMATION_LISTENER <- function() { NoShakeAnimationListener.jclinit(); NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER }
NoShakeAnimationListener.jsetstatic_NO_SHAKE_ANIMATION_LISTENER <- function(jvalue) { NoShakeAnimationListener.jclinit(); NoShakeAnimationListener.jcell_NO_SHAKE_ANIMATION_LISTENER <<- jvalue; invisible(jvalue) }

NoShakeAnimationListener.jfields <- function(this) {
    invisible(NULL)
}
NoShakeAnimationListener.jinit_0 <- function(this) {
    ShakeAnimationListener.jinit_0(this)
    NoShakeAnimationListener.jfields(this)
    invisible(this)
}
NoShakeAnimationListener.jnew_0 <- function() { this <- JR.newObject(NoShakeAnimationListener.jclass); NoShakeAnimationListener.jinit_0(this); this }



