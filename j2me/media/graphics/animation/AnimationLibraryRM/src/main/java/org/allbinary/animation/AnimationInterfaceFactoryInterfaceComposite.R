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

AnimationInterfaceFactoryInterfaceComposite.jclass <- JR.newClass("AnimationInterfaceFactoryInterfaceComposite", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(animationInterfaceFactoryInterfaceArray = NULL), FALSE)
AnimationInterfaceFactoryInterfaceComposite.jclinitDone <- FALSE
AnimationInterfaceFactoryInterfaceComposite.jclinit <- function() {
    if (!AnimationInterfaceFactoryInterfaceComposite.jclinitDone) {
        AnimationInterfaceFactoryInterfaceComposite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AnimationInterfaceFactoryInterfaceComposite.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AnimationInterfaceFactoryInterfaceComposite.jinit_1 <- function(this, basicAnimationInterfaceFactoryInterfaceArray) {
    JObject.jinit_0(this)
    AnimationInterfaceFactoryInterfaceComposite.jfields(this)
        this$animationInterfaceFactoryInterfaceArray <- basicAnimationInterfaceFactoryInterfaceArray
    invisible(this)
}
AnimationInterfaceFactoryInterfaceComposite.jnew_1 <- function(jp1) { this <- JR.newObject(AnimationInterfaceFactoryInterfaceComposite.jclass); AnimationInterfaceFactoryInterfaceComposite.jinit_1(this, jp1); this }

AnimationInterfaceFactoryInterfaceComposite.jvm_getInstance_1 <- function(this, instanceId) {
        return(JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0))
}
JR.defineMethod(AnimationInterfaceFactoryInterfaceComposite.jclass, "jm_getInstance_1", AnimationInterfaceFactoryInterfaceComposite.jvm_getInstance_1)

AnimationInterfaceFactoryInterfaceComposite.jvm_getAnimationInterfaceFactoryInterfaceArray_0 <- function(this) {
        return(this$animationInterfaceFactoryInterfaceArray)
}
JR.defineMethod(AnimationInterfaceFactoryInterfaceComposite.jclass, "jm_getAnimationInterfaceFactoryInterfaceArray_0", AnimationInterfaceFactoryInterfaceComposite.jvm_getAnimationInterfaceFactoryInterfaceArray_0)

AnimationInterfaceFactoryInterfaceComposite.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(AnimationInterfaceFactoryInterfaceComposite.jclass, "jm_setInitialScale_1", AnimationInterfaceFactoryInterfaceComposite.jvm_setInitialScale_1)



