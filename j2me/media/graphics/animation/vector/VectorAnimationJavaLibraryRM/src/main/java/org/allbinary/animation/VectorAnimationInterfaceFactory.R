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

VectorAnimationInterfaceFactory.jclass <- JR.newClass("VectorAnimationInterfaceFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(currentPoints = NULL, basicColor = NULL, animationBehaviorFactory = NULL), FALSE)
VectorAnimationInterfaceFactory.jclinitDone <- FALSE
VectorAnimationInterfaceFactory.jclinit <- function() {
    if (!VectorAnimationInterfaceFactory.jclinitDone) {
        VectorAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VectorAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")
    invisible(NULL)
    invisible(NULL)
}

VectorAnimationInterfaceFactory.jinit_3 <- function(this, currentPoints, basicColor, animationBehaviorFactory) {
    JObject.jinit_0(this)
    VectorAnimationInterfaceFactory.jfields(this)
        this$currentPoints <- currentPoints
        JR.send(this, "jm_setBasicColorP_1", basicColor)
        this$animationBehaviorFactory <- animationBehaviorFactory
    invisible(this)
}
VectorAnimationInterfaceFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(VectorAnimationInterfaceFactory.jclass); VectorAnimationInterfaceFactory.jinit_3(this, jp1, jp2, jp3); this }

VectorAnimationInterfaceFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(VectorAnimation.jnew_3(this$currentPoints, JR.send(this, "jm_getBasicColorP_0"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(VectorAnimationInterfaceFactory.jclass, "jm_getInstance_1", VectorAnimationInterfaceFactory.jvm_getInstance_1)

VectorAnimationInterfaceFactory.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
}
JR.defineMethod(VectorAnimationInterfaceFactory.jclass, "jm_setBasicColorP_1", VectorAnimationInterfaceFactory.jvm_setBasicColorP_1)

VectorAnimationInterfaceFactory.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(VectorAnimationInterfaceFactory.jclass, "jm_getBasicColorP_0", VectorAnimationInterfaceFactory.jvm_getBasicColorP_0)

VectorAnimationInterfaceFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(VectorAnimationInterfaceFactory.jclass, "jm_setInitialScale_1", VectorAnimationInterfaceFactory.jvm_setInitialScale_1)



