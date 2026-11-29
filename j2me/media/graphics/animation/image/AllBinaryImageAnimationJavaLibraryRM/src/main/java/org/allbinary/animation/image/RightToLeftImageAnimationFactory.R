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

RightToLeftImageAnimationFactory.jclass <- JR.newClass("RightToLeftImageAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(), FALSE)
RightToLeftImageAnimationFactory.jclinitDone <- FALSE
RightToLeftImageAnimationFactory.jclinit <- function() {
    if (!RightToLeftImageAnimationFactory.jclinitDone) {
        RightToLeftImageAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RightToLeftImageAnimationFactory.jfields <- function(this) {
    invisible(NULL)
}

RightToLeftImageAnimationFactory.jinit_4 <- function(this, image, dx, dy, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), dx, dy, animationBehaviorFactory)
        RightToLeftImageAnimationFactory.jfields(this)
    invisible(this)
}
RightToLeftImageAnimationFactory.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(RightToLeftImageAnimationFactory.jclass); RightToLeftImageAnimationFactory.jinit_4(this, jp1, jp2, jp3, jp4); this }

RightToLeftImageAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        scaledImage <- JR.send(this$animationFactoryImageScaleUtil, "jm_createImage_5", JR.send(this, "jm_getImage_0"), JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            JR.send(this$animationFactoryImageScaleUtil, "jm_processAdjust_1", this)
            return(AdjustedRightToLeftImageAnimation.jnew_4(scaledImage, JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(RightToLeftImageAnimation.jnew_2(scaledImage, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(RightToLeftImageAnimationFactory.jclass, "jm_getInstance_1", RightToLeftImageAnimationFactory.jvm_getInstance_1)



