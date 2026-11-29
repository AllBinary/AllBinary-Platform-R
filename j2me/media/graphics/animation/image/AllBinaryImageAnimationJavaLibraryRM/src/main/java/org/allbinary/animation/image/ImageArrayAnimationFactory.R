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

ImageArrayAnimationFactory.jclass <- JR.newClass("ImageArrayAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(dx = 0, dy = 0, imageArray = NULL, animationBehaviorFactory = NULL), FALSE)
ImageArrayAnimationFactory.jclinitDone <- FALSE
ImageArrayAnimationFactory.jclinit <- function() {
    if (!ImageArrayAnimationFactory.jclinitDone) {
        ImageArrayAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageArrayAnimationFactory.jfields <- function(this) {
    this$dx <- 0
    this$dy <- 0
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageArrayAnimationFactory.jinit_4 <- function(this, imageArray, dx, dy, animationBehaviorFactory) {
    JObject.jinit_0(this)
    ImageArrayAnimationFactory.jfields(this)
        this$imageArray <- imageArray
        this$animationBehaviorFactory <- animationBehaviorFactory
        this$dx <- dx
        this$dy <- dy
    invisible(this)
}
ImageArrayAnimationFactory.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(ImageArrayAnimationFactory.jclass); ImageArrayAnimationFactory.jinit_4(this, jp1, jp2, jp3, jp4); this }

ImageArrayAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        if (this$dx != 0 || this$dy != 0) {
            return(AdjustedImageArrayAnimation.jnew_4(this$imageArray, this$dx, this$dy, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(ImageArrayAnimation.jnew_2(this$imageArray, AnimationBehavior.jm_getInstance_0()))
        }
}
JR.defineMethod(ImageArrayAnimationFactory.jclass, "jm_getInstance_1", ImageArrayAnimationFactory.jvm_getInstance_1)

ImageArrayAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(ImageArrayAnimationFactory.jclass, "jm_setInitialScale_1", ImageArrayAnimationFactory.jvm_setInitialScale_1)



