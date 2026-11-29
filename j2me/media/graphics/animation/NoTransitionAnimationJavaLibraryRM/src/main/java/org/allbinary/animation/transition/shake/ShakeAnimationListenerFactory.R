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

ShakeAnimationListenerFactory.jclass <- JR.newClass("ShakeAnimationListenerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ShakeAnimationListenerFactory.jclinitDone <- FALSE
ShakeAnimationListenerFactory.jclinit <- function() {
    if (!ShakeAnimationListenerFactory.jclinitDone) {
        ShakeAnimationListenerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShakeAnimationListenerFactory.jfields <- function(this) {
    invisible(NULL)
}
ShakeAnimationListenerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShakeAnimationListenerFactory.jfields(this)
    invisible(this)
}
ShakeAnimationListenerFactory.jnew_0 <- function() { this <- JR.newObject(ShakeAnimationListenerFactory.jclass); ShakeAnimationListenerFactory.jinit_0(this); this }

ShakeAnimationListenerFactory.jm_getInstance_0 <- function() {
        return(NoShakeAnimationListener.jnew_0())
}



