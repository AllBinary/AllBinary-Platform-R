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

ShakeAnimationListener.jclass <- JR.newClass("ShakeAnimationListener", function() JObject.jclass, function() list(),
    list(), FALSE)
ShakeAnimationListener.jclinitDone <- FALSE
ShakeAnimationListener.jclinit <- function() {
    if (!ShakeAnimationListener.jclinitDone) {
        ShakeAnimationListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShakeAnimationListener.jfields <- function(this) {
    invisible(NULL)
}
ShakeAnimationListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShakeAnimationListener.jfields(this)
    invisible(this)
}
ShakeAnimationListener.jnew_0 <- function() { this <- JR.newObject(ShakeAnimationListener.jclass); ShakeAnimationListener.jinit_0(this); this }

ShakeAnimationListener.jvm_onSmallShakeEvent_0 <- function(this) {
}
JR.defineMethod(ShakeAnimationListener.jclass, "jm_onSmallShakeEvent_0", ShakeAnimationListener.jvm_onSmallShakeEvent_0)

ShakeAnimationListener.jvm_onMediumShakeEvent_0 <- function(this) {
}
JR.defineMethod(ShakeAnimationListener.jclass, "jm_onMediumShakeEvent_0", ShakeAnimationListener.jvm_onMediumShakeEvent_0)

ShakeAnimationListener.jvm_onLargeShakeEvent_0 <- function(this) {
}
JR.defineMethod(ShakeAnimationListener.jclass, "jm_onLargeShakeEvent_0", ShakeAnimationListener.jvm_onLargeShakeEvent_0)

ShakeAnimationListener.jvm_onShakeEvent_1 <- function(this, shakeEvent) {
}
JR.defineMethod(ShakeAnimationListener.jclass, "jm_onShakeEvent_1", ShakeAnimationListener.jvm_onShakeEvent_1)

ShakeAnimationListener.jvm_getType_0 <- function(this) {
        return(0)
}
JR.defineMethod(ShakeAnimationListener.jclass, "jm_getType_0", ShakeAnimationListener.jvm_getType_0)



