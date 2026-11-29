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

NullRotationAnimationFactory.jclass <- JR.newClass("NullRotationAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass, ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(NULL_ROTATION_ANIMATION_ARRAY = NULL, NULL_ANIMATION = NULL), FALSE)
NullRotationAnimationFactory.jcell_NULL_ROTATION_ANIMATION_FACTORY <- NULL
NullRotationAnimationFactory.jclinitDone <- FALSE
NullRotationAnimationFactory.jclinit <- function() {
    if (!NullRotationAnimationFactory.jclinitDone) {
        NullRotationAnimationFactory.jclinitDone <<- TRUE
        NullRotationAnimationFactory.jcell_NULL_ROTATION_ANIMATION_FACTORY <<- NullRotationAnimationFactory.jnew_0()
    }
    invisible(NULL)
}
NullRotationAnimationFactory.jstatic_NULL_ROTATION_ANIMATION_FACTORY <- function() { NullRotationAnimationFactory.jclinit(); NullRotationAnimationFactory.jcell_NULL_ROTATION_ANIMATION_FACTORY }
NullRotationAnimationFactory.jsetstatic_NULL_ROTATION_ANIMATION_FACTORY <- function(jvalue) { NullRotationAnimationFactory.jclinit(); NullRotationAnimationFactory.jcell_NULL_ROTATION_ANIMATION_FACTORY <<- jvalue; invisible(jvalue) }

NullRotationAnimationFactory.jfields <- function(this) {
    this$NULL_ROTATION_ANIMATION_ARRAY <- JR.newArray(NULL, 0)
    this$NULL_ANIMATION <- NullRotationAnimation2.jnew_0()
    invisible(NULL)
}

NullRotationAnimationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullRotationAnimationFactory.jfields(this)
    invisible(this)
}
NullRotationAnimationFactory.jnew_0 <- function() { this <- JR.newObject(NullRotationAnimationFactory.jclass); NullRotationAnimationFactory.jinit_0(this); this }

NullRotationAnimationFactory.jm_getFactoryInstance_0 <- function() {
        return(NullRotationAnimationFactory.jstatic_NULL_ROTATION_ANIMATION_FACTORY())
}

NullRotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(this$NULL_ANIMATION)
}
JR.defineMethod(NullRotationAnimationFactory.jclass, "jm_getInstance_1", NullRotationAnimationFactory.jvm_getInstance_1)

NullRotationAnimationFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        return(this$NULL_ANIMATION)
}
JR.defineMethod(NullRotationAnimationFactory.jclass, "jm_getInstanceAnimation_1", NullRotationAnimationFactory.jvm_getInstanceAnimation_1)

NullRotationAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(NullRotationAnimationFactory.jclass, "jm_setInitialScale_1", NullRotationAnimationFactory.jvm_setInitialScale_1)



