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

SimultaneousCompoundRotationAnimationInterfaceFactory.jclass <- JR.newClass("SimultaneousCompoundRotationAnimationInterfaceFactory", function() CompoundAnimationInterfaceFactory.jclass, function() list(),
    list(), FALSE)
SimultaneousCompoundRotationAnimationInterfaceFactory.jclinitDone <- FALSE
SimultaneousCompoundRotationAnimationInterfaceFactory.jclinit <- function() {
    if (!SimultaneousCompoundRotationAnimationInterfaceFactory.jclinitDone) {
        SimultaneousCompoundRotationAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimultaneousCompoundRotationAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

SimultaneousCompoundRotationAnimationInterfaceFactory.jinit_2 <- function(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
        CompoundAnimationInterfaceFactory.jinit_2(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        SimultaneousCompoundRotationAnimationInterfaceFactory.jfields(this)
        if (JR.same(animationBehaviorFactory, AnimationBehaviorFactory.jm_getInstance_0())) {
            ForcedLogUtil.jm_log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        }
    invisible(this)
}
SimultaneousCompoundRotationAnimationInterfaceFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(SimultaneousCompoundRotationAnimationInterfaceFactory.jclass); SimultaneousCompoundRotationAnimationInterfaceFactory.jinit_2(this, jp1, jp2); this }

SimultaneousCompoundRotationAnimationInterfaceFactory.jvm_createArray_1 <- function(this, size) {
        return(JR.newArray(NULL, size))
}
JR.defineMethod(SimultaneousCompoundRotationAnimationInterfaceFactory.jclass, "jm_createArray_1", SimultaneousCompoundRotationAnimationInterfaceFactory.jvm_createArray_1)

SimultaneousCompoundRotationAnimationInterfaceFactory.jvm_createAnimation_1 <- function(this, animationInterfaceArray) {
        return(SimultaneousCompoundRotationAnimation.jnew_2(animationInterfaceArray, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(SimultaneousCompoundRotationAnimationInterfaceFactory.jclass, "jm_createAnimation_1", SimultaneousCompoundRotationAnimationInterfaceFactory.jvm_createAnimation_1)



