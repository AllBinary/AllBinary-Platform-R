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

SimultaneousCompoundIndexedAnimationInterfaceFactory.jclass <- JR.newClass("SimultaneousCompoundIndexedAnimationInterfaceFactory", function() CompoundAnimationInterfaceFactory.jclass, function() list(),
    list(), FALSE)
SimultaneousCompoundIndexedAnimationInterfaceFactory.jclinitDone <- FALSE
SimultaneousCompoundIndexedAnimationInterfaceFactory.jclinit <- function() {
    if (!SimultaneousCompoundIndexedAnimationInterfaceFactory.jclinitDone) {
        SimultaneousCompoundIndexedAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimultaneousCompoundIndexedAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

SimultaneousCompoundIndexedAnimationInterfaceFactory.jinit_2 <- function(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
        CompoundAnimationInterfaceFactory.jinit_2(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        SimultaneousCompoundIndexedAnimationInterfaceFactory.jfields(this)
    invisible(this)
}
SimultaneousCompoundIndexedAnimationInterfaceFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(SimultaneousCompoundIndexedAnimationInterfaceFactory.jclass); SimultaneousCompoundIndexedAnimationInterfaceFactory.jinit_2(this, jp1, jp2); this }

SimultaneousCompoundIndexedAnimationInterfaceFactory.jvm_createArray_1 <- function(this, size) {
        return(JR.newArray(NULL, size))
}
JR.defineMethod(SimultaneousCompoundIndexedAnimationInterfaceFactory.jclass, "jm_createArray_1", SimultaneousCompoundIndexedAnimationInterfaceFactory.jvm_createArray_1)

SimultaneousCompoundIndexedAnimationInterfaceFactory.jvm_createAnimation_1 <- function(this, animationArray) {
        return(SimultaneousCompoundIndexedAnimation.jnew_2(animationArray, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(SimultaneousCompoundIndexedAnimationInterfaceFactory.jclass, "jm_createAnimation_1", SimultaneousCompoundIndexedAnimationInterfaceFactory.jvm_createAnimation_1)



