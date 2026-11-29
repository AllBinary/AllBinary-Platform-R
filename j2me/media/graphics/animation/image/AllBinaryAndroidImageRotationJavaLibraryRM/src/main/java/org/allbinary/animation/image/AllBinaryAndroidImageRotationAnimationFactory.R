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

AllBinaryAndroidImageRotationAnimationFactory.jclass <- JR.newClass("AllBinaryAndroidImageRotationAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(angleIncrement = 0, resizeCanvasForRotation = FALSE), FALSE)
AllBinaryAndroidImageRotationAnimationFactory.jclinitDone <- FALSE
AllBinaryAndroidImageRotationAnimationFactory.jclinit <- function() {
    if (!AllBinaryAndroidImageRotationAnimationFactory.jclinitDone) {
        AllBinaryAndroidImageRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryAndroidImageRotationAnimationFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AllBinaryAndroidImageRotationAnimationFactory.jinit_6 <- function(this, image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) {
        BaseImageAnimationFactory.jinit_7(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory)
        AllBinaryAndroidImageRotationAnimationFactory.jfields(this)
        this$angleIncrement <- angleIncrement
        this$resizeCanvasForRotation <- resizeCanvasForRotation
    invisible(this)
}
AllBinaryAndroidImageRotationAnimationFactory.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(AllBinaryAndroidImageRotationAnimationFactory.jclass); AllBinaryAndroidImageRotationAnimationFactory.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

AllBinaryAndroidImageRotationAnimationFactory.jm_createFactory_4 <- function(image, width, height, animationBehaviorFactory) {
        return(AllBinaryAndroidImageRotationAnimationFactory.jnew_6(image, width, height, JR.i16((JR.idiv(JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(GameConfigurationCentral.jm_getInstance_0(), "jm_getGameControlFidelity_0")))), animationBehaviorFactory, FALSE))
}

AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryA_5 <- function(image, width, height, angleIncrement, animationBehaviorFactory) {
        return(AllBinaryAndroidImageRotationAnimationFactory.jnew_6(image, width, height, angleIncrement, animationBehaviorFactory, FALSE))
}

AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryU_2 <- function(image, animationBehaviorFactory) {
        androidImageRotationAnimationFactory <- AllBinaryAndroidImageRotationAnimationFactory.jnew_6(image, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), JR.i16((JR.idiv(JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(GameConfigurationCentral.jm_getInstance_0(), "jm_getGameControlFidelity_0")))), animationBehaviorFactory, FALSE)
        JR.send(androidImageRotationAnimationFactory, "jm_init_2", JR.i32(-(JR.shr(JR.send(image, "jm_getWidth_0"), 2))), JR.i32(-(JR.shr(JR.send(image, "jm_getHeight_0"), 2))))
        return(androidImageRotationAnimationFactory)
}

AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryDXYU_4 <- function(image, dx, dy, animationBehaviorFactory) {
        androidImageRotationAnimationFactory <- AllBinaryAndroidImageRotationAnimationFactory.jnew_6(image, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), JR.i16((JR.idiv(JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(GameConfigurationCentral.jm_getInstance_0(), "jm_getGameControlFidelity_0")))), animationBehaviorFactory, FALSE)
        JR.send(androidImageRotationAnimationFactory, "jm_init_2", dx, dy)
        return(androidImageRotationAnimationFactory)
}

AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryADXY_8 <- function(image, width, height, dx, dy, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) {
        androidImageRotationAnimationFactory <- AllBinaryAndroidImageRotationAnimationFactory.jnew_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)
        JR.send(androidImageRotationAnimationFactory, "jm_init_2", dx, dy)
        return(androidImageRotationAnimationFactory)
}

AllBinaryAndroidImageRotationAnimationFactory.jvm_init_2 <- function(this, dx, dy) {
        JR.set(this$animationFactoryInitializationVisitor, "dx", dx)
        JR.set(this$animationFactoryInitializationVisitor, "dy", dy)
        JR.set(this$animationFactoryInitializationVisitor, "originalDx", dx)
        JR.set(this$animationFactoryInitializationVisitor, "originalDy", dy)
}
JR.defineMethod(AllBinaryAndroidImageRotationAnimationFactory.jclass, "jm_init_2", AllBinaryAndroidImageRotationAnimationFactory.jvm_init_2)

AllBinaryAndroidImageRotationAnimationFactory.jvm_getCanvasImage_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        if (this$resizeCanvasForRotation && !JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
            return(JR.send(ImageCopyUtil.jm_getInstance_0(), "jm_createImageScale_3", JR.send(this, "jm_getImage_0"), 1.44, FALSE))
        } else {
            return(JR.send(this, "jm_getImage_0"))
        }
}
JR.defineMethod(AllBinaryAndroidImageRotationAnimationFactory.jclass, "jm_getCanvasImage_0", AllBinaryAndroidImageRotationAnimationFactory.jvm_getCanvasImage_0)

AllBinaryAndroidImageRotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        canvasImage <- JR.send(this, "jm_getCanvasImage_0")
        scaledImage <- JR.send(this$animationFactoryImageScaleUtil, "jm_createImage_5", canvasImage, JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        copyOfScaledImage <- JR.send(ImageCopyUtil.jm_getInstance_0(), "jm_createImage_1", scaledImage)
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            JR.send(this$animationFactoryImageScaleUtil, "jm_processAdjust_1", this)
            return(AllBinaryAdjustedAndroidImageRotationAnimation.jnew_7(scaledImage, copyOfScaledImage, AngleInfo.jm_getInstance_1(this$angleIncrement), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(AllBinaryFlickerAndroidImageRotationAnimation.jnew_5(scaledImage, copyOfScaledImage, AngleInfo.jm_getInstance_1(this$angleIncrement), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(AllBinaryAndroidImageRotationAnimationFactory.jclass, "jm_getInstance_1", AllBinaryAndroidImageRotationAnimationFactory.jvm_getInstance_1)



