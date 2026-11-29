# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

ImageAnimationFactory.jclass <- JR.newClass("ImageAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(), FALSE)
ImageAnimationFactory.jclinitDone <- FALSE
ImageAnimationFactory.jclinit <- function() {
    if (!ImageAnimationFactory.jclinitDone) {
        ImageAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageAnimationFactory.jfields <- function(this) {
    invisible(NULL)
}

ImageAnimationFactory.jinit_6 <- function(this, image, width, height, dx, dy, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), width, height, dx, dy, animationBehaviorFactory)
        ImageAnimationFactory.jfields(this)
    invisible(this)
}
ImageAnimationFactory.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(ImageAnimationFactory.jclass); ImageAnimationFactory.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

ImageAnimationFactory.jm_createFactory_1 <- function(image) {
        return(ImageAnimationFactory.jnew_6(image, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), 0, 0, AnimationBehaviorFactory.jm_getInstance_0()))
}

ImageAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        scaledImage <- JR.send(this$animationFactoryImageScaleUtil, "jm_createImage_5", JR.send(this, "jm_getImage_0"), JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        openGLUtil <- OpenGLUtil.jm_getInstance_0()
        scaledImage <- JR.send(openGLUtil, "jm_addImage_1", scaledImage)
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            JR.send(this$animationFactoryImageScaleUtil, "jm_processAdjust_1", this)
            return(AdjustedImageAnimation.jnew_4(scaledImage, JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(ImageAnimation.jnew_2(scaledImage, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(ImageAnimationFactory.jclass, "jm_getInstance_1", ImageAnimationFactory.jvm_getInstance_1)



