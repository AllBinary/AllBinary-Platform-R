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

ImageRotationAnimationFactory.jclass <- JR.newClass("ImageRotationAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(angleIncrement = 0), FALSE)
ImageRotationAnimationFactory.jclinitDone <- FALSE
ImageRotationAnimationFactory.jclinit <- function() {
    if (!ImageRotationAnimationFactory.jclinitDone) {
        ImageRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageRotationAnimationFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ImageRotationAnimationFactory.jinit_7 <- function(this, image, width, height, dx, dy, angleIncrement, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory)
        ImageRotationAnimationFactory.jfields(this)
        this$angleIncrement <- angleIncrement
        JR.set(this$animationFactoryInitializationVisitor, "dx", dx)
        JR.set(this$animationFactoryInitializationVisitor, "dy", dy)
    invisible(this)
}
ImageRotationAnimationFactory.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(ImageRotationAnimationFactory.jclass); ImageRotationAnimationFactory.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

ImageRotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            JR.send(this$animationFactoryImageScaleUtil, "jm_processAdjust_1", this)
            return(AdjustedImageBaseRotationAnimation.jnew_6(JR.send(this, "jm_getImage_0"), AngleInfo.jm_getInstance_1(this$angleIncrement), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(ImageBaseRotationAnimation.jnew_4(JR.send(this, "jm_getImage_0"), AngleInfo.jm_getInstance_1(this$angleIncrement), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(ImageRotationAnimationFactory.jclass, "jm_getInstance_1", ImageRotationAnimationFactory.jvm_getInstance_1)

ImageRotationAnimationFactory.jvm_getAngleIncrementP_0 <- function(this) {
        return(this$angleIncrement)
}
JR.defineMethod(ImageRotationAnimationFactory.jclass, "jm_getAngleIncrementP_0", ImageRotationAnimationFactory.jvm_getAngleIncrementP_0)



