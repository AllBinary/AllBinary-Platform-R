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

VectorToImageArrayRotationAnimationFactory.jclass <- JR.newClass("VectorToImageArrayRotationAnimationFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(imageArray = NULL, angleIncrement = 0), FALSE)
VectorToImageArrayRotationAnimationFactory.jclinitDone <- FALSE
VectorToImageArrayRotationAnimationFactory.jclinit <- function() {
    if (!VectorToImageArrayRotationAnimationFactory.jclinitDone) {
        VectorToImageArrayRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VectorToImageArrayRotationAnimationFactory.jfields <- function(this) {
    this$imageArray <- NullImage.jstatic_NULL_IMAGE_ARRAY()
    invisible(NULL)
    invisible(NULL)
}

VectorToImageArrayRotationAnimationFactory.jinit_3 <- function(this, vectorInfo, basicColor, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, JR.send(AnimationFrameToImageUtil.jm_getInstance_0(), "jm_getInstanceTranslate_3", JR.send(vectorInfo, "jm_getWidth_0"), JR.send(vectorInfo, "jm_getHeight_0"), VectorAnimation.jm_createVectorAnimation_3(JR.send(vectorInfo, "jm_getPoints_0"), basicColor, JR.send(animationBehaviorFactory, "jm_getOrCreateInstance_0"))), PrimitiveIntUtil.jm_getArrayInstance_0(), 0, 0, 0, 0, animationBehaviorFactory)
        VectorToImageArrayRotationAnimationFactory.jfields(this)
        JR.send(this, "jm_init_0")
    invisible(this)
}
VectorToImageArrayRotationAnimationFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(VectorToImageArrayRotationAnimationFactory.jclass); VectorToImageArrayRotationAnimationFactory.jinit_3(this, jp1, jp2, jp3); this }

VectorToImageArrayRotationAnimationFactory.jvm_init_0 <- function(this) {
        angleFactory <- AngleFactory.jm_getInstance_0()
        this$angleIncrement <- JR.idiv(JR.get(angleFactory, "TOTAL_ANGLE"), JR.send(GameConfigurationCentral.jm_getInstance_0(), "jm_getGameControlFidelity_0"))
        this$imageArray <- JR.send(ImageToRotationImageArrayUtil.jm_getInstance_0(), "jm_generate_3", JR.send(this, "jm_getImage_0"), JR.send(this, "jm_getAngleIncrement_0"), JR.get(angleFactory, "TOTAL_ANGLE"))
}
JR.defineMethod(VectorToImageArrayRotationAnimationFactory.jclass, "jm_init_0", VectorToImageArrayRotationAnimationFactory.jvm_init_0)

VectorToImageArrayRotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        if (JR.get(this$animationFactoryInitializationVisitor, "dx") != 0 || JR.get(this$animationFactoryInitializationVisitor, "dy") != 0) {
            return(AdjustedImageArrayRotationAnimation.jnew_6(this$imageArray, AngleInfo.jm_getInstance_1(JR.i16(JR.send(this, "jm_getAngleIncrement_0"))), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.get(this$animationFactoryInitializationVisitor, "dx"), JR.get(this$animationFactoryInitializationVisitor, "dy"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        } else {
            return(AdjustedImageArrayRotationAnimation.jm_createAnimation_4(this$imageArray, AngleInfo.jm_getInstance_1(JR.i16(this$angleIncrement)), JR.get(AngleFactory.jm_getInstance_0(), "TOTAL_ANGLE"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(VectorToImageArrayRotationAnimationFactory.jclass, "jm_getInstance_1", VectorToImageArrayRotationAnimationFactory.jvm_getInstance_1)

VectorToImageArrayRotationAnimationFactory.jvm_getAngleIncrement_0 <- function(this) {
        return(this$angleIncrement)
}
JR.defineMethod(VectorToImageArrayRotationAnimationFactory.jclass, "jm_getAngleIncrement_0", VectorToImageArrayRotationAnimationFactory.jvm_getAngleIncrement_0)

VectorToImageArrayRotationAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(VectorToImageArrayRotationAnimationFactory.jclass, "jm_setInitialScale_1", VectorToImageArrayRotationAnimationFactory.jvm_setInitialScale_1)



