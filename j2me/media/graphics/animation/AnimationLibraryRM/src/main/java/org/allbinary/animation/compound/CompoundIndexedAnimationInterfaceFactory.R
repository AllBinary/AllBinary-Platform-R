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

CompoundIndexedAnimationInterfaceFactory.jclass <- JR.newClass("CompoundIndexedAnimationInterfaceFactory", function() CompoundAnimationInterfaceFactory.jclass, function() list(),
    list(), FALSE)
CompoundIndexedAnimationInterfaceFactory.jclinitDone <- FALSE
CompoundIndexedAnimationInterfaceFactory.jclinit <- function() {
    if (!CompoundIndexedAnimationInterfaceFactory.jclinitDone) {
        CompoundIndexedAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompoundIndexedAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

CompoundIndexedAnimationInterfaceFactory.jinit_2 <- function(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
        CompoundAnimationInterfaceFactory.jinit_2(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory)
        CompoundIndexedAnimationInterfaceFactory.jfields(this)
    invisible(this)
}
CompoundIndexedAnimationInterfaceFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CompoundIndexedAnimationInterfaceFactory.jclass); CompoundIndexedAnimationInterfaceFactory.jinit_2(this, jp1, jp2); this }

CompoundIndexedAnimationInterfaceFactory.jvm_createArray_1 <- function(this, size) {
        return(JR.newArray(NULL, size))
}
JR.defineMethod(CompoundIndexedAnimationInterfaceFactory.jclass, "jm_createArray_1", CompoundIndexedAnimationInterfaceFactory.jvm_createArray_1)

CompoundIndexedAnimationInterfaceFactory.jvm_createAnimation_1 <- function(this, animationArray) {
        return(CompoundIndexedAnimation.jnew_2(animationArray, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(CompoundIndexedAnimationInterfaceFactory.jclass, "jm_createAnimation_1", CompoundIndexedAnimationInterfaceFactory.jvm_createAnimation_1)



