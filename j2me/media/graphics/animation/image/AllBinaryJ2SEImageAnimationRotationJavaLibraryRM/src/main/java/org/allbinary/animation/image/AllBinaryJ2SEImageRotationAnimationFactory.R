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

AllBinaryJ2SEImageRotationAnimationFactory.jclass <- JR.newClass("AllBinaryJ2SEImageRotationAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(angleIncrementP = 0, resizeCanvasForRotation = FALSE), FALSE)
AllBinaryJ2SEImageRotationAnimationFactory.jclinitDone <- FALSE
AllBinaryJ2SEImageRotationAnimationFactory.jclinit <- function() {
    if (!AllBinaryJ2SEImageRotationAnimationFactory.jclinitDone) {
        AllBinaryJ2SEImageRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryJ2SEImageRotationAnimationFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AllBinaryJ2SEImageRotationAnimationFactory.jinit_6 <- function(this, image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) {
        BaseImageAnimationFactory.jinit_7(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory)
        AllBinaryJ2SEImageRotationAnimationFactory.jfields(this)
        this$angleIncrementP <- angleIncrement
        this$resizeCanvasForRotation <- resizeCanvasForRotation
    invisible(this)
}
AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(AllBinaryJ2SEImageRotationAnimationFactory.jclass); AllBinaryJ2SEImageRotationAnimationFactory.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

AllBinaryJ2SEImageRotationAnimationFactory.jm_createDXY_8 <- function(image, width, height, dx, dy, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) {
        imageRotationAnimationFactory <- AllBinaryJ2SEImageRotationAnimationFactory.jnew_6(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)
        JR.set(JR.get(imageRotationAnimationFactory, "animationFactoryInitializationVisitor"), "dx", dx)
        JR.set(JR.get(imageRotationAnimationFactory, "animationFactoryInitializationVisitor"), "dy", dy)
        JR.set(JR.get(imageRotationAnimationFactory, "animationFactoryInitializationVisitor"), "originalDx", dx)
        JR.set(JR.get(imageRotationAnimationFactory, "animationFactoryInitializationVisitor"), "originalDy", dy)
        return(imageRotationAnimationFactory)
}

AllBinaryJ2SEImageRotationAnimationFactory.jvm_getCanvasImage_0 <- function(this) {
        features <- Features.jm_getInstance_0()
        if (this$resizeCanvasForRotation && !JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL"))) {
            return(JR.send(ImageCopyUtil.jm_getInstance_0(), "jm_createImageScale_3", JR.send(this, "jm_getImage_0"), 1.44, FALSE))
        } else {
            return(JR.send(this, "jm_getImage_0"))
        }
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimationFactory.jclass, "jm_getCanvasImage_0", AllBinaryJ2SEImageRotationAnimationFactory.jvm_getCanvasImage_0)

AllBinaryJ2SEImageRotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        imageCopyUtil <- ImageCopyUtil.jm_getInstance_0()
        canvasImage <- JR.send(this, "jm_getCanvasImage_0")
        scaledImage <- JR.send(this$animationFactoryImageScaleUtil, "jm_createImage_5", canvasImage, JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        openGLUtil <- OpenGLUtil.jm_getInstance_0()
        scaledImage <- JR.send(openGLUtil, "jm_addImage_1", scaledImage)
        copyOfScaledImage <- JR.send(imageCopyUtil, "jm_createImageForRotation_1", scaledImage)
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            JR.send(this$animationFactoryImageScaleUtil, "jm_processAdjust_1", this)
            return(AllBinaryAdjustedJ2SEImageRotationAnimation.jnew_7(scaledImage, copyOfScaledImage, AngleInfo.jm_getInstance_1(this$angleIncrementP), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(AllBinaryJ2SEImageRotationAnimation.jnew_5(scaledImage, copyOfScaledImage, AngleInfo.jm_getInstance_1(this$angleIncrementP), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimationFactory.jclass, "jm_getInstance_1", AllBinaryJ2SEImageRotationAnimationFactory.jvm_getInstance_1)

AllBinaryJ2SEImageRotationAnimationFactory.jvm_getAngleIncrement_0 <- function(this) {
        return(this$angleIncrementP)
}
JR.defineMethod(AllBinaryJ2SEImageRotationAnimationFactory.jclass, "jm_getAngleIncrement_0", AllBinaryJ2SEImageRotationAnimationFactory.jvm_getAngleIncrement_0)



