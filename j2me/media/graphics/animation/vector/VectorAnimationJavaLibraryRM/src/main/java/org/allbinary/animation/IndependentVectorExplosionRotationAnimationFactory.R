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
# package org.allbinary.animation

IndependentVectorExplosionRotationAnimationFactory.jclass <- JR.newClass("IndependentVectorExplosionRotationAnimationFactory", function() JObject.jclass, function() list(ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(framePoints = NULL, vectorInfo = NULL, basicColor = NULL, vectorAnimationFactoryInterface = NULL, vectorExplosionGenerator = NULL), FALSE)
IndependentVectorExplosionRotationAnimationFactory.jclinitDone <- FALSE
IndependentVectorExplosionRotationAnimationFactory.jclinit <- function() {
    if (!IndependentVectorExplosionRotationAnimationFactory.jclinitDone) {
        IndependentVectorExplosionRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IndependentVectorExplosionRotationAnimationFactory.jfields <- function(this) {
    this$framePoints <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY_ARRAY_ARRAY")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$vectorExplosionGenerator <- VectorExplosionGenerator.jm_getInstance_0()
    invisible(NULL)
}

IndependentVectorExplosionRotationAnimationFactory.jinit_3 <- function(this, vectorInfo, basicColor, vectorAnimationFactoryInterface) {
    JObject.jinit_0(this)
    IndependentVectorExplosionRotationAnimationFactory.jfields(this)
        this$vectorInfo <- vectorInfo
        this$basicColor <- basicColor
        this$vectorAnimationFactoryInterface <- vectorAnimationFactoryInterface
        JR.send(this, "jm_init_0")
    invisible(this)
}
IndependentVectorExplosionRotationAnimationFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(IndependentVectorExplosionRotationAnimationFactory.jclass); IndependentVectorExplosionRotationAnimationFactory.jinit_3(this, jp1, jp2, jp3); this }

IndependentVectorExplosionRotationAnimationFactory.jvm_init_0 <- function(this) {
        this$framePoints <- JR.send(VectorRotationGenerator.jm_getInstance_0(), "jm_getInstance_1", this$vectorInfo)
}
JR.defineMethod(IndependentVectorExplosionRotationAnimationFactory.jclass, "jm_init_0", IndependentVectorExplosionRotationAnimationFactory.jvm_init_0)

IndependentVectorExplosionRotationAnimationFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        frame <- 0
        if (!is.null(animationInterface)) {
            rotationAnimationInterface <- animationInterface
            frame <- JR.send(rotationAnimationInterface, "jm_getFrame_0")
        }
        points <- JR.send(this$vectorExplosionGenerator, "jm_getInstance_3", JR.aget(this$framePoints, frame), 6, JR.get(this$vectorExplosionGenerator, "ROTATION"))
        return(JR.send(this$vectorAnimationFactoryInterface, "jm_getInstance_2", points, this$basicColor))
}
JR.defineMethod(IndependentVectorExplosionRotationAnimationFactory.jclass, "jm_getInstanceAnimation_1", IndependentVectorExplosionRotationAnimationFactory.jvm_getInstanceAnimation_1)



