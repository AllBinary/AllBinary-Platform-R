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

SpriteIndexedAnimationFactory.jclass <- JR.newClass("SpriteIndexedAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(animationFactorySpriteScaleUtil = NULL, basicColorArray = NULL), FALSE)
SpriteIndexedAnimationFactory.jclinitDone <- FALSE
SpriteIndexedAnimationFactory.jclinit <- function() {
    if (!SpriteIndexedAnimationFactory.jclinitDone) {
        SpriteIndexedAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpriteIndexedAnimationFactory.jfields <- function(this) {
    this$animationFactorySpriteScaleUtil <- AnimationFactorySpriteScaleUtil.jm_getInstance_0()
    this$basicColorArray <- JR.get(BasicColorUtil.jm_getInstance_0(), "ZERO_ARRAY")
    invisible(NULL)
}

SpriteIndexedAnimationFactory.jinit_8 <- function(this, image, basicColorArray, sequenceArray, width, height, dx, dy, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
        SpriteIndexedAnimationFactory.jfields(this)
        this$basicColorArray <- basicColorArray
    invisible(this)
}
SpriteIndexedAnimationFactory.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(SpriteIndexedAnimationFactory.jclass); SpriteIndexedAnimationFactory.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }

SpriteIndexedAnimationFactory.jm_createCWHDXY_7 <- function(image, basicColorArray, width, height, dx, dy, animationBehaviorFactory) {
        return(SpriteIndexedAnimationFactory.jnew_8(image, basicColorArray, PrimitiveIntUtil.jm_getArrayInstance_0(), width, height, dx, dy, animationBehaviorFactory))
}

SpriteIndexedAnimationFactory.jm_createCWH_5 <- function(image, basicColorArray, width, height, animationBehaviorFactory) {
        spriteIndexedAnimationFactory <- SpriteIndexedAnimationFactory.jnew_8(image, basicColorArray, PrimitiveIntUtil.jm_getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory)
        JR.send(spriteIndexedAnimationFactory, "jm_initHWH_0")
        return(spriteIndexedAnimationFactory)
}

SpriteIndexedAnimationFactory.jm_createWH_4 <- function(image, width, height, animationBehaviorFactory) {
        return(SpriteIndexedAnimationFactory.jnew_8(image, JR.get(BasicColorUtil.jm_getInstance_0(), "ZERO_ARRAY"), PrimitiveIntUtil.jm_getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory))
}

SpriteIndexedAnimationFactory.jvm_initHWH_0 <- function(this) {
        JR.set(this$animationFactoryInitializationVisitor, "dx", JR.i32(-(JR.shr(JR.get(this$animationFactoryInitializationVisitor, "width"), 2))))
        JR.set(this$animationFactoryInitializationVisitor, "dy", JR.i32(-(JR.shr(JR.get(this$animationFactoryInitializationVisitor, "height"), 2))))
        if (AndroidUtil.jm_isAndroid_0()) {
            JR.set(this$animationFactoryInitializationVisitor, "dx", JR.i32(JR.get(this$animationFactoryInitializationVisitor, "dx") + (3)))
        }
}
JR.defineMethod(SpriteIndexedAnimationFactory.jclass, "jm_initHWH_0", SpriteIndexedAnimationFactory.jvm_initHWH_0)

SpriteIndexedAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        sprite <- JR.send(this$animationFactorySpriteScaleUtil, "jm_createImage_5", JR.send(this, "jm_getImage_0"), JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            return(AdjustedSpriteIndexedAnimation.jnew_6(sprite, JR.send(this, "jm_getImage_0"), this$basicColorArray, JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(SpriteIndexedAnimation.jnew_4(sprite, JR.send(this, "jm_getImage_0"), this$basicColorArray, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(SpriteIndexedAnimationFactory.jclass, "jm_getInstance_1", SpriteIndexedAnimationFactory.jvm_getInstance_1)

SpriteIndexedAnimationFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        return(JR.send(this, "jm_getInstance_1", 0))
}
JR.defineMethod(SpriteIndexedAnimationFactory.jclass, "jm_getInstanceAnimation_1", SpriteIndexedAnimationFactory.jvm_getInstanceAnimation_1)



