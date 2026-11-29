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

AllBinarySpriteRotationAnimationFactory.jclass <- JR.newClass("AllBinarySpriteRotationAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(animationFactorySpriteScaleUtil = NULL), FALSE)
AllBinarySpriteRotationAnimationFactory.jclinitDone <- FALSE
AllBinarySpriteRotationAnimationFactory.jclinit <- function() {
    if (!AllBinarySpriteRotationAnimationFactory.jclinitDone) {
        AllBinarySpriteRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinarySpriteRotationAnimationFactory.jfields <- function(this) {
    this$animationFactorySpriteScaleUtil <- AnimationFactorySpriteScaleUtil.jm_getInstance_0()
    invisible(NULL)
}

AllBinarySpriteRotationAnimationFactory.jinit_7 <- function(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
        AllBinarySpriteRotationAnimationFactory.jfields(this)
        if (JR.same(animationBehaviorFactory, AnimationBehaviorFactory.jm_getInstance_0())) {
            ForcedLogUtil.jm_log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        }
    invisible(this)
}
AllBinarySpriteRotationAnimationFactory.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(AllBinarySpriteRotationAnimationFactory.jclass); AllBinarySpriteRotationAnimationFactory.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

AllBinarySpriteRotationAnimationFactory.jm_createWHDY_4 <- function(image, dx, dy, animationBehaviorFactory) {
        spriteRotationAnimationFactory <- AllBinarySpriteRotationAnimationFactory.jnew_7(image, PrimitiveIntUtil.jm_getArrayInstance_0(), (JR.shr(JR.send(image, "jm_getHeight_0"), 2)), (JR.shr(JR.send(image, "jm_getHeight_0"), 2)), 0, 0, animationBehaviorFactory)
        JR.send(spriteRotationAnimationFactory, "jm_initWH_2", dx, dy)
        return(spriteRotationAnimationFactory)
}

AllBinarySpriteRotationAnimationFactory.jm_createWH_2 <- function(image, animationBehaviorFactory) {
        return(AllBinarySpriteRotationAnimationFactory.jm_createWHDY_4(image, 0, 0, animationBehaviorFactory))
}

AllBinarySpriteRotationAnimationFactory.jm_createDXY_4 <- function(image, dx, dy, animationBehaviorFactory) {
        spriteRotationAnimationFactory <- AllBinarySpriteRotationAnimationFactory.jnew_7(image, PrimitiveIntUtil.jm_getArrayInstance_0(), JR.send(image, "jm_getHeight_0"), JR.send(image, "jm_getHeight_0"), 0, 0, animationBehaviorFactory)
        JR.send(spriteRotationAnimationFactory, "jm_init_2", dx, dy)
        return(spriteRotationAnimationFactory)
}

AllBinarySpriteRotationAnimationFactory.jm_createDXYQ_4 <- function(image, dx, dy, animationBehaviorFactory) {
        spriteRotationAnimationFactory <- AllBinarySpriteRotationAnimationFactory.jnew_7(image, PrimitiveIntUtil.jm_getArrayInstance_0(), (JR.shr(JR.send(image, "jm_getHeight_0"), 2)), (JR.shr(JR.send(image, "jm_getHeight_0"), 2)), 0, 0, animationBehaviorFactory)
        JR.send(spriteRotationAnimationFactory, "jm_init_2", dx, dy)
        return(spriteRotationAnimationFactory)
}

AllBinarySpriteRotationAnimationFactory.jm_createQ_2 <- function(image, animationBehaviorFactory) {
        return(AllBinarySpriteRotationAnimationFactory.jnew_7(image, PrimitiveIntUtil.jm_getArrayInstance_0(), (JR.shr(JR.send(image, "jm_getHeight_0"), 2)), (JR.shr(JR.send(image, "jm_getHeight_0"), 2)), 0, 0, animationBehaviorFactory))
}

AllBinarySpriteRotationAnimationFactory.jm_createWHF_2 <- function(image, animationBehaviorFactory) {
        return(AllBinarySpriteRotationAnimationFactory.jnew_7(image, PrimitiveIntUtil.jm_getArrayInstance_0(), JR.send(image, "jm_getHeight_0"), JR.send(image, "jm_getHeight_0"), 0, 0, animationBehaviorFactory))
}

AllBinarySpriteRotationAnimationFactory.jvm_init_2 <- function(this, dx, dy) {
        JR.set(this$animationFactoryInitializationVisitor, "dx", dx)
        JR.set(this$animationFactoryInitializationVisitor, "dy", dy)
}
JR.defineMethod(AllBinarySpriteRotationAnimationFactory.jclass, "jm_init_2", AllBinarySpriteRotationAnimationFactory.jvm_init_2)

AllBinarySpriteRotationAnimationFactory.jvm_initWH_2 <- function(this, dx, dy) {
        JR.send(this, "jm_init_2", dx, dy)
        JR.set(this$animationFactoryInitializationVisitor, "dx", JR.i32(JR.get(this$animationFactoryInitializationVisitor, "dx") + (JR.idiv(JR.i32(-JR.get(this$animationFactoryInitializationVisitor, "width")), 5))))
        JR.set(this$animationFactoryInitializationVisitor, "dy", JR.i32(JR.get(this$animationFactoryInitializationVisitor, "dy") + (JR.idiv(JR.i32(-JR.get(this$animationFactoryInitializationVisitor, "height")), 5))))
}
JR.defineMethod(AllBinarySpriteRotationAnimationFactory.jclass, "jm_initWH_2", AllBinarySpriteRotationAnimationFactory.jvm_initWH_2)

AllBinarySpriteRotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        sprite <- JR.send(this$animationFactorySpriteScaleUtil, "jm_createImage_5", JR.send(this, "jm_getImage_0"), JR.get(this$animationFactoryInitializationVisitor, "width"), JR.get(this$animationFactoryInitializationVisitor, "height"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            return(AllBinaryAdjustedSpriteRotationAnimation.jnew_5(sprite, JR.send(this, "jm_getImage_0"), JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(AllBinarySpriteRotationAnimation.jnew_3(sprite, JR.send(this, "jm_getImage_0"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(AllBinarySpriteRotationAnimationFactory.jclass, "jm_getInstance_1", AllBinarySpriteRotationAnimationFactory.jvm_getInstance_1)

AllBinarySpriteRotationAnimationFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        return(JR.send(this, "jm_getInstance_1", 0))
}
JR.defineMethod(AllBinarySpriteRotationAnimationFactory.jclass, "jm_getInstanceAnimation_1", AllBinarySpriteRotationAnimationFactory.jvm_getInstanceAnimation_1)



