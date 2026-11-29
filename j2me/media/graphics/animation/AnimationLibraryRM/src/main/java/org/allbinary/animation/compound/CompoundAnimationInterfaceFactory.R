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

CompoundAnimationInterfaceFactory.jclass <- JR.newClass("CompoundAnimationInterfaceFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(basicAnimationInterfaceFactoryInterfaceArrayP = NULL, animationBehaviorFactory = NULL), FALSE)
CompoundAnimationInterfaceFactory.jclinitDone <- FALSE
CompoundAnimationInterfaceFactory.jclinit <- function() {
    if (!CompoundAnimationInterfaceFactory.jclinitDone) {
        CompoundAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompoundAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CompoundAnimationInterfaceFactory.jinit_2 <- function(this, basicAnimationInterfaceFactoryInterfaceArray, animationBehaviorFactory) {
    JObject.jinit_0(this)
    CompoundAnimationInterfaceFactory.jfields(this)
        this$basicAnimationInterfaceFactoryInterfaceArrayP <- basicAnimationInterfaceFactoryInterfaceArray
        this$animationBehaviorFactory <- animationBehaviorFactory
    invisible(this)
}
CompoundAnimationInterfaceFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CompoundAnimationInterfaceFactory.jclass); CompoundAnimationInterfaceFactory.jinit_2(this, jp1, jp2); this }

CompoundAnimationInterfaceFactory.jvm_getInstance_1 <- function(this, instanceId) {
        size <- JR.alength(this$basicAnimationInterfaceFactoryInterfaceArrayP)
        animationInterfaceArray <- JR.send(this, "jm_createArray_1", size)
        {
            index <- 0
            while (index < size) {
            JR.aset(animationInterfaceArray, index, JR.send(JR.aget(this$basicAnimationInterfaceFactoryInterfaceArrayP, index), "jm_getInstance_1", instanceId))
                index <- JR.i32(index + 1)
            }
        }
        return(JR.send(this, "jm_createAnimation_1", animationInterfaceArray))
}
JR.defineMethod(CompoundAnimationInterfaceFactory.jclass, "jm_getInstance_1", CompoundAnimationInterfaceFactory.jvm_getInstance_1)

CompoundAnimationInterfaceFactory.jvm_createArray_1 <- function(this, size) {
        return(JR.get(NullAnimationFactory.jm_getFactoryInstance_0(), "EMPTY_ARRAY"))
}
JR.defineMethod(CompoundAnimationInterfaceFactory.jclass, "jm_createArray_1", CompoundAnimationInterfaceFactory.jvm_createArray_1)

CompoundAnimationInterfaceFactory.jvm_createAnimation_1 <- function(this, animationInterfaceArray) {
        return(JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0))
}
JR.defineMethod(CompoundAnimationInterfaceFactory.jclass, "jm_createAnimation_1", CompoundAnimationInterfaceFactory.jvm_createAnimation_1)

CompoundAnimationInterfaceFactory.jvm_getBasicAnimationInterfaceFactoryInterfaceArray_0 <- function(this) {
        return(this$basicAnimationInterfaceFactoryInterfaceArrayP)
}
JR.defineMethod(CompoundAnimationInterfaceFactory.jclass, "jm_getBasicAnimationInterfaceFactoryInterfaceArray_0", CompoundAnimationInterfaceFactory.jvm_getBasicAnimationInterfaceFactoryInterfaceArray_0)

CompoundAnimationInterfaceFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
        size <- JR.alength(this$basicAnimationInterfaceFactoryInterfaceArrayP)
        {
            index <- 0
            while (index < size) {
            JR.send(JR.aget(this$basicAnimationInterfaceFactoryInterfaceArrayP, index), "jm_setInitialScale_1", scaleProperties)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(CompoundAnimationInterfaceFactory.jclass, "jm_setInitialScale_1", CompoundAnimationInterfaceFactory.jvm_setInitialScale_1)



