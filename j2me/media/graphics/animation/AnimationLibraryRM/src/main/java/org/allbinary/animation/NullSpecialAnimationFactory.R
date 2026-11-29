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

NullSpecialAnimationFactory.jclass <- JR.newClass("NullSpecialAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass, ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(), FALSE)
NullSpecialAnimationFactory.jcell_NULL_SPECIAL_ANIMATION_FACTORY <- NULL
NullSpecialAnimationFactory.jclinitDone <- FALSE
NullSpecialAnimationFactory.jclinit <- function() {
    if (!NullSpecialAnimationFactory.jclinitDone) {
        NullSpecialAnimationFactory.jclinitDone <<- TRUE
        NullSpecialAnimationFactory.jcell_NULL_SPECIAL_ANIMATION_FACTORY <<- NullSpecialAnimationFactory.jnew_0()
    }
    invisible(NULL)
}
NullSpecialAnimationFactory.jstatic_NULL_SPECIAL_ANIMATION_FACTORY <- function() { NullSpecialAnimationFactory.jclinit(); NullSpecialAnimationFactory.jcell_NULL_SPECIAL_ANIMATION_FACTORY }
NullSpecialAnimationFactory.jsetstatic_NULL_SPECIAL_ANIMATION_FACTORY <- function(jvalue) { NullSpecialAnimationFactory.jclinit(); NullSpecialAnimationFactory.jcell_NULL_SPECIAL_ANIMATION_FACTORY <<- jvalue; invisible(jvalue) }

NullSpecialAnimationFactory.jfields <- function(this) {
    invisible(NULL)
}

NullSpecialAnimationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullSpecialAnimationFactory.jfields(this)
    invisible(this)
}
NullSpecialAnimationFactory.jnew_0 <- function() { this <- JR.newObject(NullSpecialAnimationFactory.jclass); NullSpecialAnimationFactory.jinit_0(this); this }

NullSpecialAnimationFactory.jm_getFactoryInstance_0 <- function() {
        return(NullSpecialAnimationFactory.jstatic_NULL_SPECIAL_ANIMATION_FACTORY())
}

NullSpecialAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(SpecialAnimation.jm_getInstance_0())
}
JR.defineMethod(NullSpecialAnimationFactory.jclass, "jm_getInstance_1", NullSpecialAnimationFactory.jvm_getInstance_1)

NullSpecialAnimationFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        return(SpecialAnimation.jm_getInstance_0())
}
JR.defineMethod(NullSpecialAnimationFactory.jclass, "jm_getInstanceAnimation_1", NullSpecialAnimationFactory.jvm_getInstanceAnimation_1)

NullSpecialAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(NullSpecialAnimationFactory.jclass, "jm_setInitialScale_1", NullSpecialAnimationFactory.jvm_setInitialScale_1)



