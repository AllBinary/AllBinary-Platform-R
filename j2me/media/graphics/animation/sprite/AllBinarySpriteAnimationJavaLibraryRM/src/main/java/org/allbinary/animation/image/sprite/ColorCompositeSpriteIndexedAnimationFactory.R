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
# package org.allbinary.animation.image.sprite

ColorCompositeSpriteIndexedAnimationFactory.jclass <- JR.newClass("ColorCompositeSpriteIndexedAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(animationFactorySpriteScaleUtil = NULL, basicColorArray = NULL), FALSE)
ColorCompositeSpriteIndexedAnimationFactory.jclinitDone <- FALSE
ColorCompositeSpriteIndexedAnimationFactory.jclinit <- function() {
    if (!ColorCompositeSpriteIndexedAnimationFactory.jclinitDone) {
        ColorCompositeSpriteIndexedAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorCompositeSpriteIndexedAnimationFactory.jfields <- function(this) {
    this$animationFactorySpriteScaleUtil <- AnimationFactorySpriteScaleUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ColorCompositeSpriteIndexedAnimationFactory.jinit_5 <- function(this, image, basicColorArray, width, height, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory)
        ColorCompositeSpriteIndexedAnimationFactory.jfields(this)
        this$basicColorArray <- basicColorArray
    invisible(this)
}
ColorCompositeSpriteIndexedAnimationFactory.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(ColorCompositeSpriteIndexedAnimationFactory.jclass); ColorCompositeSpriteIndexedAnimationFactory.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

ColorCompositeSpriteIndexedAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        sprite <- JR.send(this$animationFactorySpriteScaleUtil, "jm_createImage_5", JR.send(this, "jm_getImage_0"), JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        return(SpriteIndexedAnimation.jnew_4(sprite, JR.send(this, "jm_getImage_0"), this$basicColorArray, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(ColorCompositeSpriteIndexedAnimationFactory.jclass, "jm_getInstance_1", ColorCompositeSpriteIndexedAnimationFactory.jvm_getInstance_1)

ColorCompositeSpriteIndexedAnimationFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        return(JR.send(this, "jm_getInstance_1", 0))
}
JR.defineMethod(ColorCompositeSpriteIndexedAnimationFactory.jclass, "jm_getInstanceAnimation_1", ColorCompositeSpriteIndexedAnimationFactory.jvm_getInstanceAnimation_1)



