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
# package org.allbinary.animation.vector

LineAnimationFactory.jclass <- JR.newClass("LineAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(basicColor = NULL), FALSE)
LineAnimationFactory.jclinitDone <- FALSE
LineAnimationFactory.jclinit <- function() {
    if (!LineAnimationFactory.jclinitDone) {
        LineAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LineAnimationFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

LineAnimationFactory.jinit_1 <- function(this, basicColor) {
    JObject.jinit_0(this)
    LineAnimationFactory.jfields(this)
        this$basicColor <- basicColor
    invisible(this)
}
LineAnimationFactory.jnew_1 <- function(jp1) { this <- JR.newObject(LineAnimationFactory.jclass); LineAnimationFactory.jinit_1(this, jp1); this }

LineAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(LineAnimation.jnew_1(this$basicColor))
}
JR.defineMethod(LineAnimationFactory.jclass, "jm_getInstance_1", LineAnimationFactory.jvm_getInstance_1)

LineAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(LineAnimationFactory.jclass, "jm_setInitialScale_1", LineAnimationFactory.jvm_setInitialScale_1)



