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

RotationAnimationFactory.jclass <- JR.newClass("RotationAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass, ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(totalAngle = 0, angleIncrement = 0), FALSE)
RotationAnimationFactory.jclinitDone <- FALSE
RotationAnimationFactory.jclinit <- function() {
    if (!RotationAnimationFactory.jclinitDone) {
        RotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RotationAnimationFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RotationAnimationFactory.jinit_2 <- function(this, totalAngle, angleIncrement) {
    JObject.jinit_0(this)
    RotationAnimationFactory.jfields(this)
        this$totalAngle <- totalAngle
        this$angleIncrement <- angleIncrement
    invisible(this)
}
RotationAnimationFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RotationAnimationFactory.jclass); RotationAnimationFactory.jinit_2(this, jp1, jp2); this }

RotationAnimationFactory.jm_createFactory_0 <- function() {
        totalAngle <- JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE")
        return(RotationAnimationFactory.jnew_2(totalAngle, JR.i16((JR.idiv(totalAngle, JR.send(GameConfigurationCentral.jm_getInstance_0(), "jm_getGameControlFidelity_0"))))))
}

RotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(NullRotationAnimation.jm_createTotalAngle_3(AngleInfo.jm_getInstance_1(this$angleIncrement), this$totalAngle, AnimationBehavior.jm_getInstance_0()))
}
JR.defineMethod(RotationAnimationFactory.jclass, "jm_getInstance_1", RotationAnimationFactory.jvm_getInstance_1)

RotationAnimationFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        return(NullRotationAnimation.jm_createTotalAngle_3(AngleInfo.jm_getInstance_1(this$angleIncrement), this$totalAngle, AnimationBehavior.jm_getInstance_0()))
}
JR.defineMethod(RotationAnimationFactory.jclass, "jm_getInstanceAnimation_1", RotationAnimationFactory.jvm_getInstanceAnimation_1)

RotationAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(RotationAnimationFactory.jclass, "jm_setInitialScale_1", RotationAnimationFactory.jvm_setInitialScale_1)



