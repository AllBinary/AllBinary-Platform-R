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

TopToBottomImageAnimationFactory.jclass <- JR.newClass("TopToBottomImageAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(), FALSE)
TopToBottomImageAnimationFactory.jclinitDone <- FALSE
TopToBottomImageAnimationFactory.jclinit <- function() {
    if (!TopToBottomImageAnimationFactory.jclinitDone) {
        TopToBottomImageAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TopToBottomImageAnimationFactory.jfields <- function(this) {
    invisible(NULL)
}

TopToBottomImageAnimationFactory.jinit_3 <- function(this, image, sequenceArray, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, sequenceArray, JR.send(image, "jm_getWidth_0"), JR.send(image, "jm_getHeight_0"), 0, 0, animationBehaviorFactory)
        TopToBottomImageAnimationFactory.jfields(this)
    invisible(this)
}
TopToBottomImageAnimationFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(TopToBottomImageAnimationFactory.jclass); TopToBottomImageAnimationFactory.jinit_3(this, jp1, jp2, jp3); this }

TopToBottomImageAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        scaledImage <- JR.send(this$animationFactoryImageScaleUtil, "jm_createImage_5", JR.send(this, "jm_getImage_0"), JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        return(TopToBottomImageAnimation.jnew_3(scaledImage, JR.send(this, "jm_getSequenceArray_0"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(TopToBottomImageAnimationFactory.jclass, "jm_getInstance_1", TopToBottomImageAnimationFactory.jvm_getInstance_1)



