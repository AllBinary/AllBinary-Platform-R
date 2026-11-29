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

SingletonAnimationInterfaceFactory.jclass <- JR.newClass("SingletonAnimationInterfaceFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass, ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(animationInterface = NULL), FALSE)
SingletonAnimationInterfaceFactory.jclinitDone <- FALSE
SingletonAnimationInterfaceFactory.jclinit <- function() {
    if (!SingletonAnimationInterfaceFactory.jclinitDone) {
        SingletonAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SingletonAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SingletonAnimationInterfaceFactory.jinit_1 <- function(this, animationInterface) {
    JObject.jinit_0(this)
    SingletonAnimationInterfaceFactory.jfields(this)
        this$animationInterface <- animationInterface
    invisible(this)
}
SingletonAnimationInterfaceFactory.jnew_1 <- function(jp1) { this <- JR.newObject(SingletonAnimationInterfaceFactory.jclass); SingletonAnimationInterfaceFactory.jinit_1(this, jp1); this }

SingletonAnimationInterfaceFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(this$animationInterface)
}
JR.defineMethod(SingletonAnimationInterfaceFactory.jclass, "jm_getInstance_1", SingletonAnimationInterfaceFactory.jvm_getInstance_1)

SingletonAnimationInterfaceFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        return(this$animationInterface)
}
JR.defineMethod(SingletonAnimationInterfaceFactory.jclass, "jm_getInstanceAnimation_1", SingletonAnimationInterfaceFactory.jvm_getInstanceAnimation_1)

SingletonAnimationInterfaceFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(SingletonAnimationInterfaceFactory.jclass, "jm_setInitialScale_1", SingletonAnimationInterfaceFactory.jvm_setInitialScale_1)



