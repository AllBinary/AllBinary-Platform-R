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

LeftToRightImageAnimationFactory.jclass <- JR.newClass("LeftToRightImageAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(), FALSE)
LeftToRightImageAnimationFactory.jclinitDone <- FALSE
LeftToRightImageAnimationFactory.jclinit <- function() {
    if (!LeftToRightImageAnimationFactory.jclinitDone) {
        LeftToRightImageAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LeftToRightImageAnimationFactory.jfields <- function(this) {
    invisible(NULL)
}

LeftToRightImageAnimationFactory.jinit_5 <- function(this, image, sequenceArray, dx, dy, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, sequenceArray, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), dx, dy, animationBehaviorFactory)
        LeftToRightImageAnimationFactory.jfields(this)
    invisible(this)
}
LeftToRightImageAnimationFactory.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(LeftToRightImageAnimationFactory.jclass); LeftToRightImageAnimationFactory.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

LeftToRightImageAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        scaledImage <- JR.send(this$animationFactoryImageScaleUtil, "jm_createImage_5", JR.send(this, "jm_getImage_0"), JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            JR.send(this$animationFactoryImageScaleUtil, "jm_processAdjust_1", this)
            return(AdjustedLeftToRightImageAnimation.jnew_5(scaledImage, JR.send(this, "jm_getSequenceArray_0"), JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(LeftToRightImageAnimation.jnew_3(scaledImage, JR.send(this, "jm_getSequenceArray_0"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(LeftToRightImageAnimationFactory.jclass, "jm_getInstance_1", LeftToRightImageAnimationFactory.jvm_getInstance_1)



