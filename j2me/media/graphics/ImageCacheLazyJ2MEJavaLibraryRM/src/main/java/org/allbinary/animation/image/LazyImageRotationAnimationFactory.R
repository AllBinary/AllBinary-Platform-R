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

LazyImageRotationAnimationFactory.jclass <- JR.newClass("LazyImageRotationAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(layoutIndex = 0, animationInterfaceFactoryInterface = NULL, scaleProperties = NULL), FALSE)
LazyImageRotationAnimationFactory.jclinitDone <- FALSE
LazyImageRotationAnimationFactory.jclinit <- function() {
    if (!LazyImageRotationAnimationFactory.jclinitDone) {
        LazyImageRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LazyImageRotationAnimationFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$scaleProperties <- ScaleProperties.jstatic_instance()
    invisible(NULL)
}

LazyImageRotationAnimationFactory.jinit_3 <- function(this, layoutIndex, associatedLazyAnimationId, animationInterfaceFactoryInterface) {
    JObject.jinit_0(this)
    LazyImageRotationAnimationFactory.jfields(this)
        this$layoutIndex <- layoutIndex
        this$animationInterfaceFactoryInterface <- animationInterfaceFactoryInterface
        JR.set(ImageCacheFactory.jm_getInstance_0(), "hasAnyLazyAnimationFactories", TRUE)
        if (JR.same(JR.get(this$animationInterfaceFactoryInterface, "animationBehaviorFactory"), AnimationBehaviorFactory.jm_getInstance_0())) {
            ForcedLogUtil.jm_log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        }
    invisible(this)
}
LazyImageRotationAnimationFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(LazyImageRotationAnimationFactory.jclass); LazyImageRotationAnimationFactory.jinit_3(this, jp1, jp2, jp3); this }

LazyImageRotationAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        if (JR.send(JR.send(this$animationInterfaceFactoryInterface, "jm_getImage_0"), "jm_isReady_0")) {
            JR.send(this$animationInterfaceFactoryInterface, "jm_setInitialScale_1", this$scaleProperties)
            return(JR.send(this$animationInterfaceFactoryInterface, "jm_getInstance_1", instanceId))
        } else {
            return(LazyImageRotationAnimation.jnew_5(this$layoutIndex, instanceId, this$scaleProperties, this$animationInterfaceFactoryInterface, JR.send(JR.get(this$animationInterfaceFactoryInterface, "animationBehaviorFactory"), "jm_getOrCreateInstance_0")))
        }
}
JR.defineMethod(LazyImageRotationAnimationFactory.jclass, "jm_getInstance_1", LazyImageRotationAnimationFactory.jvm_getInstance_1)

LazyImageRotationAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
        this$scaleProperties <- scaleProperties
}
JR.defineMethod(LazyImageRotationAnimationFactory.jclass, "jm_setInitialScale_1", LazyImageRotationAnimationFactory.jvm_setInitialScale_1)



