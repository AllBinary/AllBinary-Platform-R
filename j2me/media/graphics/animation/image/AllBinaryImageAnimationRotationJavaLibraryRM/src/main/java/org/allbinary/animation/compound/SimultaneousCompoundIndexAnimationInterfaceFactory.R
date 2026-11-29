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

SimultaneousCompoundIndexAnimationInterfaceFactory.jclass <- JR.newClass("SimultaneousCompoundIndexAnimationInterfaceFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(basicAnimationInterfaceFactoryInterfaceArray = NULL, animationBehaviorFactory = NULL), FALSE)
SimultaneousCompoundIndexAnimationInterfaceFactory.jclinitDone <- FALSE
SimultaneousCompoundIndexAnimationInterfaceFactory.jclinit <- function() {
    if (!SimultaneousCompoundIndexAnimationInterfaceFactory.jclinitDone) {
        SimultaneousCompoundIndexAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimultaneousCompoundIndexAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SimultaneousCompoundIndexAnimationInterfaceFactory.jinit_2 <- function(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
    JObject.jinit_0(this)
    SimultaneousCompoundIndexAnimationInterfaceFactory.jfields(this)
        this$basicAnimationInterfaceFactoryInterfaceArray <- basicAnimationInterfaceFactoryInterfaceArray
        this$animationBehaviorFactory <- animationBehaviorFactory
    invisible(this)
}
SimultaneousCompoundIndexAnimationInterfaceFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(SimultaneousCompoundIndexAnimationInterfaceFactory.jclass); SimultaneousCompoundIndexAnimationInterfaceFactory.jinit_2(this, jp1, jp2); this }

SimultaneousCompoundIndexAnimationInterfaceFactory.jvm_getInstance_1 <- function(this, instanceId) {
        size <- JR.alength(this$basicAnimationInterfaceFactoryInterfaceArray)
        animationInterfaceArray <- JR.newArray(NULL, size)
        {
            index <- 0
            while (index < size) {
            JR.aset(animationInterfaceArray, index, JR.send(JR.aget(this$basicAnimationInterfaceFactoryInterfaceArray, index), "jm_getInstance_1", instanceId))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.send(this, "jm_getOrCreate_1", animationInterfaceArray))
}
JR.defineMethod(SimultaneousCompoundIndexAnimationInterfaceFactory.jclass, "jm_getInstance_1", SimultaneousCompoundIndexAnimationInterfaceFactory.jvm_getInstance_1)

SimultaneousCompoundIndexAnimationInterfaceFactory.jvm_getOrCreate_1 <- function(this, animationInterfaceArray) {
        return(SimultaneousCompoundIndexAnimation.jnew_2(animationInterfaceArray, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(SimultaneousCompoundIndexAnimationInterfaceFactory.jclass, "jm_getOrCreate_1", SimultaneousCompoundIndexAnimationInterfaceFactory.jvm_getOrCreate_1)

SimultaneousCompoundIndexAnimationInterfaceFactory.jvm_getBasicAnimationInterfaceFactoryInterfaceArray_0 <- function(this) {
        return(this$basicAnimationInterfaceFactoryInterfaceArray)
}
JR.defineMethod(SimultaneousCompoundIndexAnimationInterfaceFactory.jclass, "jm_getBasicAnimationInterfaceFactoryInterfaceArray_0", SimultaneousCompoundIndexAnimationInterfaceFactory.jvm_getBasicAnimationInterfaceFactoryInterfaceArray_0)

SimultaneousCompoundIndexAnimationInterfaceFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(SimultaneousCompoundIndexAnimationInterfaceFactory.jclass, "jm_setInitialScale_1", SimultaneousCompoundIndexAnimationInterfaceFactory.jvm_setInitialScale_1)



