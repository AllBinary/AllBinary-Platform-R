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

NullIndexedAnimationFactory.jclass <- JR.newClass("NullIndexedAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass, ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(NULL_ANIMATION = NULL), FALSE)
NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_ARRAY <- NULL
NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_FACTORY <- NULL
NullIndexedAnimationFactory.jclinitDone <- FALSE
NullIndexedAnimationFactory.jclinit <- function() {
    if (!NullIndexedAnimationFactory.jclinitDone) {
        NullIndexedAnimationFactory.jclinitDone <<- TRUE
        NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_ARRAY <<- JR.newArray(NULL, 0)
        NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_FACTORY <<- NullIndexedAnimationFactory.jnew_0()
    }
    invisible(NULL)
}
NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_ARRAY <- function() { NullIndexedAnimationFactory.jclinit(); NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_ARRAY }
NullIndexedAnimationFactory.jsetstatic_NULL_INDEXED_ANIMATION_ARRAY <- function(jvalue) { NullIndexedAnimationFactory.jclinit(); NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_ARRAY <<- jvalue; invisible(jvalue) }
NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_FACTORY <- function() { NullIndexedAnimationFactory.jclinit(); NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_FACTORY }
NullIndexedAnimationFactory.jsetstatic_NULL_INDEXED_ANIMATION_FACTORY <- function(jvalue) { NullIndexedAnimationFactory.jclinit(); NullIndexedAnimationFactory.jcell_NULL_INDEXED_ANIMATION_FACTORY <<- jvalue; invisible(jvalue) }

NullIndexedAnimationFactory.jfields <- function(this) {
    this$NULL_ANIMATION <- NullIndexedAnimationInner.jnew_0()
    invisible(NULL)
}

NullIndexedAnimationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullIndexedAnimationFactory.jfields(this)
    invisible(this)
}
NullIndexedAnimationFactory.jnew_0 <- function() { this <- JR.newObject(NullIndexedAnimationFactory.jclass); NullIndexedAnimationFactory.jinit_0(this); this }

NullIndexedAnimationFactory.jm_getFactoryInstance_0 <- function() {
        return(NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_FACTORY())
}

NullIndexedAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(this$NULL_ANIMATION)
}
JR.defineMethod(NullIndexedAnimationFactory.jclass, "jm_getInstance_1", NullIndexedAnimationFactory.jvm_getInstance_1)

NullIndexedAnimationFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        return(this$NULL_ANIMATION)
}
JR.defineMethod(NullIndexedAnimationFactory.jclass, "jm_getInstanceAnimation_1", NullIndexedAnimationFactory.jvm_getInstanceAnimation_1)

NullIndexedAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(NullIndexedAnimationFactory.jclass, "jm_setInitialScale_1", NullIndexedAnimationFactory.jvm_setInitialScale_1)



