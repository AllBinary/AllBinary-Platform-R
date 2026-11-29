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

BottomToTopImageAnimationFactory.jclass <- JR.newClass("BottomToTopImageAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(), FALSE)
BottomToTopImageAnimationFactory.jclinitDone <- FALSE
BottomToTopImageAnimationFactory.jclinit <- function() {
    if (!BottomToTopImageAnimationFactory.jclinitDone) {
        BottomToTopImageAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BottomToTopImageAnimationFactory.jfields <- function(this) {
    invisible(NULL)
}

BottomToTopImageAnimationFactory.jinit_2 <- function(this, image, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), 0, 0, animationBehaviorFactory)
        BottomToTopImageAnimationFactory.jfields(this)
    invisible(this)
}
BottomToTopImageAnimationFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BottomToTopImageAnimationFactory.jclass); BottomToTopImageAnimationFactory.jinit_2(this, jp1, jp2); this }

BottomToTopImageAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        scaledImage <- JR.send(this$animationFactoryImageScaleUtil, "jm_createImage_5", JR.send(this, "jm_getImage_0"), JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        return(BottomToTopImageAnimation.jnew_2(scaledImage, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(BottomToTopImageAnimationFactory.jclass, "jm_getInstance_1", BottomToTopImageAnimationFactory.jvm_getInstance_1)



