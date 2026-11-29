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

NullAnimationFactory.jclass <- JR.newClass("NullAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass, ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(NULL_ANIMATION = NULL, EMPTY_ARRAY = NULL), FALSE)
NullAnimationFactory.jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY <- NULL
NullAnimationFactory.jcell_NULL_ANIMATION_FACTORY <- NULL
NullAnimationFactory.jclinitDone <- FALSE
NullAnimationFactory.jclinit <- function() {
    if (!NullAnimationFactory.jclinitDone) {
        NullAnimationFactory.jclinitDone <<- TRUE
        NullAnimationFactory.jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY <<- NullAnimationFactory.jnew_0()
        NullAnimationFactory.jcell_NULL_ANIMATION_FACTORY <<- NullAnimationFactory.jnew_0()
    }
    invisible(NULL)
}
NullAnimationFactory.jstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY <- function() { NullAnimationFactory.jclinit(); NullAnimationFactory.jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY }
NullAnimationFactory.jsetstatic_NULL_NOT_FOR_USE_ANIMATION_FACTORY <- function(jvalue) { NullAnimationFactory.jclinit(); NullAnimationFactory.jcell_NULL_NOT_FOR_USE_ANIMATION_FACTORY <<- jvalue; invisible(jvalue) }
NullAnimationFactory.jstatic_NULL_ANIMATION_FACTORY <- function() { NullAnimationFactory.jclinit(); NullAnimationFactory.jcell_NULL_ANIMATION_FACTORY }
NullAnimationFactory.jsetstatic_NULL_ANIMATION_FACTORY <- function(jvalue) { NullAnimationFactory.jclinit(); NullAnimationFactory.jcell_NULL_ANIMATION_FACTORY <<- jvalue; invisible(jvalue) }

NullAnimationFactory.jfields <- function(this) {
    this$NULL_ANIMATION <- local({
        jaclass <- JR.newClass("NullAnimationFactory$Anonymous", function() Animation.jclass, function() list(), list(), FALSE)
        JR.defineMethod(jaclass, "jm_paintXY_3", function(this, graphics, x, y) {
})
        jself <- JR.newObject(jaclass)
        jself$.jouter <- this
        Animation.jinit_0(jself)
        jself
    })
    this$EMPTY_ARRAY <- JR.newArray(NULL, 0)
    invisible(NULL)
}

NullAnimationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullAnimationFactory.jfields(this)
    invisible(this)
}
NullAnimationFactory.jnew_0 <- function() { this <- JR.newObject(NullAnimationFactory.jclass); NullAnimationFactory.jinit_0(this); this }

NullAnimationFactory.jm_getFactoryInstance_0 <- function() {
        return(NullAnimationFactory.jstatic_NULL_ANIMATION_FACTORY())
}

NullAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(this$NULL_ANIMATION)
}
JR.defineMethod(NullAnimationFactory.jclass, "jm_getInstance_1", NullAnimationFactory.jvm_getInstance_1)

NullAnimationFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        return(this$NULL_ANIMATION)
}
JR.defineMethod(NullAnimationFactory.jclass, "jm_getInstanceAnimation_1", NullAnimationFactory.jvm_getInstanceAnimation_1)

NullAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(NullAnimationFactory.jclass, "jm_setInitialScale_1", NullAnimationFactory.jvm_setInitialScale_1)



