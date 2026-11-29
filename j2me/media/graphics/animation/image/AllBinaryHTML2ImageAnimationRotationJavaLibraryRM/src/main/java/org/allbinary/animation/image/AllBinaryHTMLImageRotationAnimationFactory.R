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

AllBinaryHTMLImageRotationAnimationFactory.jclass <- JR.newClass("AllBinaryHTMLImageRotationAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(angleIncrement = 0), FALSE)
AllBinaryHTMLImageRotationAnimationFactory.jclinitDone <- FALSE
AllBinaryHTMLImageRotationAnimationFactory.jclinit <- function() {
    if (!AllBinaryHTMLImageRotationAnimationFactory.jclinitDone) {
        AllBinaryHTMLImageRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryHTMLImageRotationAnimationFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AllBinaryHTMLImageRotationAnimationFactory.jinit_5 <- function(this, image, width, height, angleIncrement, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory)
        AllBinaryHTMLImageRotationAnimationFactory.jfields(this)
        this$angleIncrement <- angleIncrement
    invisible(this)
}
AllBinaryHTMLImageRotationAnimationFactory.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AllBinaryHTMLImageRotationAnimationFactory.jclass); AllBinaryHTMLImageRotationAnimationFactory.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AllBinaryHTMLImageRotationAnimationFactory.jm_createFactoryADXY_7 <- function(image, width, height, dx, dy, angleIncrement, animationBehaviorFactory) {
        htmlImageRotationAnimationFactory <- AllBinaryHTMLImageRotationAnimationFactory.jnew_5(image, width, height, angleIncrement, animationBehaviorFactory)
        JR.send(htmlImageRotationAnimationFactory, "jm_init_2", dx, dy)
        return(htmlImageRotationAnimationFactory)
}

AllBinaryHTMLImageRotationAnimationFactory.jvm_init_2 <- function(this, dx, dy) {
        JR.set(this$animationFactoryInitializationVisitor, "dx", dx)
        JR.set(this$animationFactoryInitializationVisitor, "dy", dy)
        JR.set(this$animationFactoryInitializationVisitor, "originalDx", dx)
        JR.set(this$animationFactoryInitializationVisitor, "originalDy", dy)
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimationFactory.jclass, "jm_init_2", AllBinaryHTMLImageRotationAnimationFactory.jvm_init_2)

AllBinaryHTMLImageRotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        scaledImage <- JR.send(this$animationFactoryImageScaleUtil, "jm_createImage_5", JR.send(this, "jm_getImage_0"), JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        copyOfScaledImage <- JR.send(ImageCopyUtil.jm_getInstance_0(), "jm_createImage_1", scaledImage)
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            JR.send(this$animationFactoryImageScaleUtil, "jm_processAdjust_1", this)
            return(AllBinaryAdjustedHTMLImageRotationAnimation.jnew_7(scaledImage, copyOfScaledImage, AngleInfo.jm_getInstance_1(JR.send(this, "jm_getAngleIncrement_0")), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(AllBinaryHTMLImageRotationAnimation.jnew_5(scaledImage, copyOfScaledImage, AngleInfo.jm_getInstance_1(this$angleIncrement), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimationFactory.jclass, "jm_getInstance_1", AllBinaryHTMLImageRotationAnimationFactory.jvm_getInstance_1)

AllBinaryHTMLImageRotationAnimationFactory.jvm_getAngleIncrement_0 <- function(this) {
        return(this$angleIncrement)
}
JR.defineMethod(AllBinaryHTMLImageRotationAnimationFactory.jclass, "jm_getAngleIncrement_0", AllBinaryHTMLImageRotationAnimationFactory.jvm_getAngleIncrement_0)



