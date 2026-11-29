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
# package org.allbinary.animation.compound

CompoundRotationAnimationInterfaceFactory.jclass <- JR.newClass("CompoundRotationAnimationInterfaceFactory", function() CompoundAnimationInterfaceFactory.jclass, function() list(),
    list(), FALSE)
CompoundRotationAnimationInterfaceFactory.jclinitDone <- FALSE
CompoundRotationAnimationInterfaceFactory.jclinit <- function() {
    if (!CompoundRotationAnimationInterfaceFactory.jclinitDone) {
        CompoundRotationAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompoundRotationAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

CompoundRotationAnimationInterfaceFactory.jinit_2 <- function(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
        CompoundAnimationInterfaceFactory.jinit_2(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        CompoundRotationAnimationInterfaceFactory.jfields(this)
        if (JR.same(animationBehaviorFactory, AnimationBehaviorFactory.jm_getInstance_0())) {
            ForcedLogUtil.jm_log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        }
    invisible(this)
}
CompoundRotationAnimationInterfaceFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CompoundRotationAnimationInterfaceFactory.jclass); CompoundRotationAnimationInterfaceFactory.jinit_2(this, jp1, jp2); this }

CompoundRotationAnimationInterfaceFactory.jvm_createArray_1 <- function(this, size) {
        return(JR.newArray(NULL, size))
}
JR.defineMethod(CompoundRotationAnimationInterfaceFactory.jclass, "jm_createArray_1", CompoundRotationAnimationInterfaceFactory.jvm_createArray_1)

CompoundRotationAnimationInterfaceFactory.jvm_createAnimation_1 <- function(this, animationInterfaceArray) {
        return(CompoundRotationAnimation.jnew_2(animationInterfaceArray, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(CompoundRotationAnimationInterfaceFactory.jclass, "jm_createAnimation_1", CompoundRotationAnimationInterfaceFactory.jvm_createAnimation_1)



