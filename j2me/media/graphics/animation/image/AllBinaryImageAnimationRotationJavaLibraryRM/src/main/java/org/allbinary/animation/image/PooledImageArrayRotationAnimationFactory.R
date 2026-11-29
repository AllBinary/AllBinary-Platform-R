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
# package org.allbinary.animation.image

#TWB - Adjustments should be done in the resource creation and not at the animation level
PooledImageArrayRotationAnimationFactory.jclass <- JR.newClass("PooledImageArrayRotationAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(allBinaryImageRotationAnimationInfo = NULL, animationBehaviorFactory = NULL), FALSE)
PooledImageArrayRotationAnimationFactory.jclinitDone <- FALSE
PooledImageArrayRotationAnimationFactory.jclinit <- function() {
    if (!PooledImageArrayRotationAnimationFactory.jclinitDone) {
        PooledImageArrayRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PooledImageArrayRotationAnimationFactory.jfields <- function(this) {
    this$allBinaryImageRotationAnimationInfo <- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    invisible(NULL)
    invisible(NULL)
}

PooledImageArrayRotationAnimationFactory.jinit_7 <- function(this, image, width, height, dx, dy, angleIncrement, animationBehaviorFactory) {
    JObject.jinit_0(this)
    PooledImageArrayRotationAnimationFactory.jfields(this)
        this$animationBehaviorFactory <- animationBehaviorFactory
        totalAngle <- JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE")
        imageArray <- JR.send(ImageToRotationImageArrayUtil.jm_getInstance_0(), "jm_generate_3", image, angleIncrement, totalAngle)
        this$allBinaryImageRotationAnimationInfo <- ImageArrayRotationAnimationInfo.jnew_5(imageArray, angleIncrement, totalAngle, dx, dy)
    invisible(this)
}
PooledImageArrayRotationAnimationFactory.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(PooledImageArrayRotationAnimationFactory.jclass); PooledImageArrayRotationAnimationFactory.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

PooledImageArrayRotationAnimationFactory.jm_createFactory_2 <- function(image, animationBehaviorFactory) {
        totalAngle <- JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE")
        angleIncrement <- (JR.idiv(totalAngle, JR.send(GameConfigurationCentral.jm_getInstance_0(), "jm_getGameControlFidelity_0")))
        return(PooledImageArrayRotationAnimationFactory.jnew_7(image, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), JR.i32(-(JR.shr(JR.send(image, "jm_getWidth_0"), 2))), JR.i32(-(JR.shr(JR.send(image, "jm_getHeight_0"), 2))), angleIncrement, animationBehaviorFactory))
}

PooledImageArrayRotationAnimationFactory.jm_createDXY_4 <- function(image, dx, dy, animationBehaviorFactory) {
        totalAngle <- JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE")
        angleIncrement <- (JR.idiv(totalAngle, JR.send(GameConfigurationCentral.jm_getInstance_0(), "jm_getGameControlFidelity_0")))
        return(PooledImageArrayRotationAnimationFactory.jnew_7(image, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), dx, dy, angleIncrement, animationBehaviorFactory))
}

PooledImageArrayRotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(AdjustedImageArrayRotationAnimation.jm_createAdjustedImageArrayRotationAnimationInfo_2(this$allBinaryImageRotationAnimationInfo, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(PooledImageArrayRotationAnimationFactory.jclass, "jm_getInstance_1", PooledImageArrayRotationAnimationFactory.jvm_getInstance_1)

PooledImageArrayRotationAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(PooledImageArrayRotationAnimationFactory.jclass, "jm_setInitialScale_1", PooledImageArrayRotationAnimationFactory.jvm_setInitialScale_1)



