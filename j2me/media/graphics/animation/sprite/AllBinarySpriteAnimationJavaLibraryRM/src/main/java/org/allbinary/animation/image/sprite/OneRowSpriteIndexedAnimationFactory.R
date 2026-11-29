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

OneRowSpriteIndexedAnimationFactory.jclass <- JR.newClass("OneRowSpriteIndexedAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(animationFactorySpriteScaleUtil = NULL), FALSE)
OneRowSpriteIndexedAnimationFactory.jclinitDone <- FALSE
OneRowSpriteIndexedAnimationFactory.jclinit <- function() {
    if (!OneRowSpriteIndexedAnimationFactory.jclinitDone) {
        OneRowSpriteIndexedAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OneRowSpriteIndexedAnimationFactory.jfields <- function(this) {
    this$animationFactorySpriteScaleUtil <- AnimationFactorySpriteScaleUtil.jm_getInstance_0()
    invisible(NULL)
}

OneRowSpriteIndexedAnimationFactory.jinit_7 <- function(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
        OneRowSpriteIndexedAnimationFactory.jfields(this)
    invisible(this)
}
OneRowSpriteIndexedAnimationFactory.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(OneRowSpriteIndexedAnimationFactory.jclass); OneRowSpriteIndexedAnimationFactory.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

OneRowSpriteIndexedAnimationFactory.jm_createFactoryDX_3 <- function(image, dx, animationBehaviorFactory) {
        oneRowSpriteIndexedAnimationFactory <- OneRowSpriteIndexedAnimationFactory.jnew_7(image, PrimitiveIntUtil.jm_getArrayInstance_0(), JR.send(image, "jm_getHeight_0"), JR.send(image, "jm_getHeight_0"), 0, 0, animationBehaviorFactory)
        JR.send(oneRowSpriteIndexedAnimationFactory, "jm_initW_1", dx)
        return(oneRowSpriteIndexedAnimationFactory)
}

OneRowSpriteIndexedAnimationFactory.jm_createFactoryDXY_4 <- function(image, dx, dy, animationBehaviorFactory) {
        oneRowSpriteIndexedAnimationFactory <- OneRowSpriteIndexedAnimationFactory.jnew_7(image, PrimitiveIntUtil.jm_getArrayInstance_0(), JR.send(image, "jm_getHeight_0"), JR.send(image, "jm_getHeight_0"), 0, 0, animationBehaviorFactory)
        JR.send(oneRowSpriteIndexedAnimationFactory, "jm_init_2", dx, dy)
        return(oneRowSpriteIndexedAnimationFactory)
}

OneRowSpriteIndexedAnimationFactory.jm_createFactoryWH_4 <- function(image, width, height, animationBehaviorFactory) {
        return(OneRowSpriteIndexedAnimationFactory.jnew_7(image, PrimitiveIntUtil.jm_getArrayInstance_0(), width, height, 0, 0, animationBehaviorFactory))
}

OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 <- function(image, animationBehaviorFactory) {
        return(OneRowSpriteIndexedAnimationFactory.jnew_7(image, PrimitiveIntUtil.jm_getArrayInstance_0(), JR.send(image, "jm_getHeight_0"), JR.send(image, "jm_getHeight_0"), 0, 0, animationBehaviorFactory))
}

OneRowSpriteIndexedAnimationFactory.jvm_init_2 <- function(this, dx, dy) {
        JR.set(this$animationFactoryInitializationVisitor, "dx", dx)
        JR.set(this$animationFactoryInitializationVisitor, "dy", dy)
}
JR.defineMethod(OneRowSpriteIndexedAnimationFactory.jclass, "jm_init_2", OneRowSpriteIndexedAnimationFactory.jvm_init_2)

OneRowSpriteIndexedAnimationFactory.jvm_initW_1 <- function(this, dx) {
        JR.send(this, "jm_init_2", dx, 0)
        JR.set(this$animationFactoryInitializationVisitor, "dx", JR.i32(JR.get(this$animationFactoryInitializationVisitor, "dx") + (JR.i32(-(JR.shr(JR.get(this$animationFactoryInitializationVisitor, "width"), 2))))))
}
JR.defineMethod(OneRowSpriteIndexedAnimationFactory.jclass, "jm_initW_1", OneRowSpriteIndexedAnimationFactory.jvm_initW_1)

OneRowSpriteIndexedAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        sprite <- JR.send(this$animationFactorySpriteScaleUtil, "jm_createImage_5", JR.send(this, "jm_getImage_0"), JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            return(AdjustedSpriteIndexedAnimation.jnew_6(sprite, JR.send(this, "jm_getImage_0"), JR.get(BasicColorUtil.jm_getInstance_0(), "ZERO_ARRAY"), JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(SpriteIndexedAnimation.jnew_4(sprite, JR.send(this, "jm_getImage_0"), JR.get(BasicColorUtil.jm_getInstance_0(), "ZERO_ARRAY"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(OneRowSpriteIndexedAnimationFactory.jclass, "jm_getInstance_1", OneRowSpriteIndexedAnimationFactory.jvm_getInstance_1)



