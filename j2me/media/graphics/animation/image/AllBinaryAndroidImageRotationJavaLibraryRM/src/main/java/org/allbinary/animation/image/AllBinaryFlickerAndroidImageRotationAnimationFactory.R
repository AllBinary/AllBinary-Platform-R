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

AllBinaryFlickerAndroidImageRotationAnimationFactory.jclass <- JR.newClass("AllBinaryFlickerAndroidImageRotationAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(image = NULL, angleIncrement = 0, animationBehaviorFactory = NULL), FALSE)
AllBinaryFlickerAndroidImageRotationAnimationFactory.jclinitDone <- FALSE
AllBinaryFlickerAndroidImageRotationAnimationFactory.jclinit <- function() {
    if (!AllBinaryFlickerAndroidImageRotationAnimationFactory.jclinitDone) {
        AllBinaryFlickerAndroidImageRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryFlickerAndroidImageRotationAnimationFactory.jfields <- function(this) {
    this$image <- NullImage.jstatic_NULL_IMAGE()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AllBinaryFlickerAndroidImageRotationAnimationFactory.jinit_5 <- function(this, image, width, height, angleIncrement, animationBehaviorFactory) {
    JObject.jinit_0(this)
    AllBinaryFlickerAndroidImageRotationAnimationFactory.jfields(this)
        JR.send(this, "jm_setImage_1", image)
        this$angleIncrement <- angleIncrement
        this$animationBehaviorFactory <- animationBehaviorFactory
    invisible(this)
}
AllBinaryFlickerAndroidImageRotationAnimationFactory.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AllBinaryFlickerAndroidImageRotationAnimationFactory.jclass); AllBinaryFlickerAndroidImageRotationAnimationFactory.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AllBinaryFlickerAndroidImageRotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        image <- JR.send(ImageCopyUtil.jm_getInstance_0(), "jm_createImage_1", JR.send(this, "jm_getImage_0"))
        return(AllBinaryFlickerAndroidImageRotationAnimation.jnew_5(JR.send(this, "jm_getImage_0"), image, AngleInfo.jm_getInstance_1(this$angleIncrement), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimationFactory.jclass, "jm_getInstance_1", AllBinaryFlickerAndroidImageRotationAnimationFactory.jvm_getInstance_1)

AllBinaryFlickerAndroidImageRotationAnimationFactory.jvm_getAngleIncrement_0 <- function(this) {
        return(this$angleIncrement)
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimationFactory.jclass, "jm_getAngleIncrement_0", AllBinaryFlickerAndroidImageRotationAnimationFactory.jvm_getAngleIncrement_0)

AllBinaryFlickerAndroidImageRotationAnimationFactory.jvm_setImage_1 <- function(this, image) {
        this$image <- image
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimationFactory.jclass, "jm_setImage_1", AllBinaryFlickerAndroidImageRotationAnimationFactory.jvm_setImage_1)

AllBinaryFlickerAndroidImageRotationAnimationFactory.jvm_getImage_0 <- function(this) {
        return(this$image)
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimationFactory.jclass, "jm_getImage_0", AllBinaryFlickerAndroidImageRotationAnimationFactory.jvm_getImage_0)

AllBinaryFlickerAndroidImageRotationAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(AllBinaryFlickerAndroidImageRotationAnimationFactory.jclass, "jm_setInitialScale_1", AllBinaryFlickerAndroidImageRotationAnimationFactory.jvm_setInitialScale_1)



