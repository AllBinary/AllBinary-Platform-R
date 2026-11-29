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

AllBinaryArrayImageRotationAnimationFactory.jclass <- JR.newClass("AllBinaryArrayImageRotationAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(imageArray = NULL, angleIncrement = 0), FALSE)
AllBinaryArrayImageRotationAnimationFactory.jclinitDone <- FALSE
AllBinaryArrayImageRotationAnimationFactory.jclinit <- function() {
    if (!AllBinaryArrayImageRotationAnimationFactory.jclinitDone) {
        AllBinaryArrayImageRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryArrayImageRotationAnimationFactory.jfields <- function(this) {
    this$imageArray <- NullImage.jstatic_NULL_IMAGE_ARRAY()
    invisible(NULL)
    invisible(NULL)
}

AllBinaryArrayImageRotationAnimationFactory.jinit_5 <- function(this, image, width, height, angleIncrement, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory)
        AllBinaryArrayImageRotationAnimationFactory.jfields(this)
        this$angleIncrement <- angleIncrement
        JR.send(this, "jm_init_0")
    invisible(this)
}
AllBinaryArrayImageRotationAnimationFactory.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AllBinaryArrayImageRotationAnimationFactory.jclass); AllBinaryArrayImageRotationAnimationFactory.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AllBinaryArrayImageRotationAnimationFactory.jm_createFactory_3 <- function(image, dx, dy) {
        arrayImageRotationAnimationFactory <- AllBinaryArrayImageRotationAnimationFactory.jnew_5(image, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), JR.idiv(JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(GameConfigurationCentral.jm_getInstance_0(), "jm_getGameControlFidelity_0")), AnimationBehaviorFactory.jm_getInstance_0())
        JR.send(arrayImageRotationAnimationFactory, "jm_initDXY_2", dx, dy)
        return(arrayImageRotationAnimationFactory)
}

AllBinaryArrayImageRotationAnimationFactory.jm_createFactoryA_4 <- function(image, dx, dy, angleIncrement) {
        arrayImageRotationAnimationFactory <- AllBinaryArrayImageRotationAnimationFactory.jnew_5(image, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), angleIncrement, AnimationBehaviorFactory.jm_getInstance_0())
        JR.send(arrayImageRotationAnimationFactory, "jm_initDXY_2", dx, dy)
        return(arrayImageRotationAnimationFactory)
}

AllBinaryArrayImageRotationAnimationFactory.jvm_init_0 <- function(this) {
        JR.send(this, "jm_setImageArray_1", JR.send(ImageToRotationImageArrayUtil.jm_getInstance_0(), "jm_generate_3", JR.send(this, "jm_getImage_0"), JR.send(this, "jm_getAngleIncrement_0"), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE")))
}
JR.defineMethod(AllBinaryArrayImageRotationAnimationFactory.jclass, "jm_init_0", AllBinaryArrayImageRotationAnimationFactory.jvm_init_0)

AllBinaryArrayImageRotationAnimationFactory.jvm_initDXY_2 <- function(this, dx, dy) {
        JR.set(this$animationFactoryInitializationVisitor, "dx", dx)
        JR.set(this$animationFactoryInitializationVisitor, "dy", dy)
        JR.set(this$animationFactoryInitializationVisitor, "originalDx", dx)
        JR.set(this$animationFactoryInitializationVisitor, "originalDy", dy)
}
JR.defineMethod(AllBinaryArrayImageRotationAnimationFactory.jclass, "jm_initDXY_2", AllBinaryArrayImageRotationAnimationFactory.jvm_initDXY_2)

AllBinaryArrayImageRotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        scaledImageArray <- JR.newArray(NULL, JR.alength(this$imageArray))
        size <- JR.alength(scaledImageArray)
        image <- JR.send(this, "jm_getImage_0")
        {
            index <- 0
            while (index < size) {
            JR.aset(scaledImageArray, index, JR.send(this$animationFactoryImageScaleUtil, "jm_createImage_5", image, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight")))
                index <- JR.i32(index + 1)
            }
        }
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            JR.send(this$animationFactoryImageScaleUtil, "jm_processAdjust_1", this)
            return(AdjustedImageArrayRotationAnimation.jnew_6(scaledImageArray, AngleInfo.jm_getInstance_1(JR.i16(JR.send(this, "jm_getAngleIncrement_0"))), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(ImageArrayRotationAnimation.jnew_4(scaledImageArray, AngleInfo.jm_getInstance_1(JR.i16(JR.send(this, "jm_getAngleIncrement_0"))), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(AllBinaryArrayImageRotationAnimationFactory.jclass, "jm_getInstance_1", AllBinaryArrayImageRotationAnimationFactory.jvm_getInstance_1)

AllBinaryArrayImageRotationAnimationFactory.jvm_setImageArray_1 <- function(this, imageArray) {
        this$imageArray <- imageArray
}
JR.defineMethod(AllBinaryArrayImageRotationAnimationFactory.jclass, "jm_setImageArray_1", AllBinaryArrayImageRotationAnimationFactory.jvm_setImageArray_1)

AllBinaryArrayImageRotationAnimationFactory.jvm_getAngleIncrement_0 <- function(this) {
        return(this$angleIncrement)
}
JR.defineMethod(AllBinaryArrayImageRotationAnimationFactory.jclass, "jm_getAngleIncrement_0", AllBinaryArrayImageRotationAnimationFactory.jvm_getAngleIncrement_0)



