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
# package org.allbinary.game.health

HealthBarAnimationInterfaceFactory.jclass <- JR.newClass("HealthBarAnimationInterfaceFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass, ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(), FALSE)
HealthBarAnimationInterfaceFactory.jclinitDone <- FALSE
HealthBarAnimationInterfaceFactory.jclinit <- function() {
    if (!HealthBarAnimationInterfaceFactory.jclinitDone) {
        HealthBarAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealthBarAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

HealthBarAnimationInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HealthBarAnimationInterfaceFactory.jfields(this)
    invisible(this)
}
HealthBarAnimationInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(HealthBarAnimationInterfaceFactory.jclass); HealthBarAnimationInterfaceFactory.jinit_0(this); this }

HealthBarAnimationInterfaceFactory.jvm_getInstanceByLocation_2 <- function(this, layerInterface, location) {
        return(HealthBarThreedAnimation.jnew_2(layerInterface, location))
}
JR.defineMethod(HealthBarAnimationInterfaceFactory.jclass, "jm_getInstanceByLocation_2", HealthBarAnimationInterfaceFactory.jvm_getInstanceByLocation_2)

HealthBarAnimationInterfaceFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(NULL)
}
JR.defineMethod(HealthBarAnimationInterfaceFactory.jclass, "jm_getInstance_1", HealthBarAnimationInterfaceFactory.jvm_getInstance_1)

HealthBarAnimationInterfaceFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        return(NULL)
}
JR.defineMethod(HealthBarAnimationInterfaceFactory.jclass, "jm_getInstanceAnimation_1", HealthBarAnimationInterfaceFactory.jvm_getInstanceAnimation_1)

HealthBarAnimationInterfaceFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(HealthBarAnimationInterfaceFactory.jclass, "jm_setInitialScale_1", HealthBarAnimationInterfaceFactory.jvm_setInitialScale_1)



