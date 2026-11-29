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

VectorRotationAnimationInterfaceFactory.jclass <- JR.newClass("VectorRotationAnimationInterfaceFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(currentPoints = NULL, basicColor = NULL, animationBehaviorFactory = NULL), FALSE)
VectorRotationAnimationInterfaceFactory.jclinitDone <- FALSE
VectorRotationAnimationInterfaceFactory.jclinit <- function() {
    if (!VectorRotationAnimationInterfaceFactory.jclinitDone) {
        VectorRotationAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VectorRotationAnimationInterfaceFactory.jfields <- function(this) {
    this$currentPoints <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY_ARRAY_ARRAY")
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")
    invisible(NULL)
    invisible(NULL)
}

VectorRotationAnimationInterfaceFactory.jinit_3 <- function(this, currentPoints, basicColor, animationBehaviorFactory) {
    JObject.jinit_0(this)
    VectorRotationAnimationInterfaceFactory.jfields(this)
        this$currentPoints <- currentPoints
        JR.send(this, "jm_setBasicColorP_1", basicColor)
        this$animationBehaviorFactory <- animationBehaviorFactory
    invisible(this)
}
VectorRotationAnimationInterfaceFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(VectorRotationAnimationInterfaceFactory.jclass); VectorRotationAnimationInterfaceFactory.jinit_3(this, jp1, jp2, jp3); this }

VectorRotationAnimationInterfaceFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(VectorRotationAnimation.jnew_3(this$currentPoints, JR.send(this, "jm_getBasicColorP_0"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(VectorRotationAnimationInterfaceFactory.jclass, "jm_getInstance_1", VectorRotationAnimationInterfaceFactory.jvm_getInstance_1)

VectorRotationAnimationInterfaceFactory.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
}
JR.defineMethod(VectorRotationAnimationInterfaceFactory.jclass, "jm_setBasicColorP_1", VectorRotationAnimationInterfaceFactory.jvm_setBasicColorP_1)

VectorRotationAnimationInterfaceFactory.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(VectorRotationAnimationInterfaceFactory.jclass, "jm_getBasicColorP_0", VectorRotationAnimationInterfaceFactory.jvm_getBasicColorP_0)

VectorRotationAnimationInterfaceFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(VectorRotationAnimationInterfaceFactory.jclass, "jm_setInitialScale_1", VectorRotationAnimationInterfaceFactory.jvm_setInitialScale_1)



