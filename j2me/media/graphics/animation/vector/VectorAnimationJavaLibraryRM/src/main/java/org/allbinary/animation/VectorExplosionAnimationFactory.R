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

VectorExplosionAnimationFactory.jclass <- JR.newClass("VectorExplosionAnimationFactory", function() JObject.jclass, function() list(ProceduralAnimationInterfaceFactoryInterface.jclass),
    list(vectorExplosionGenerator = NULL, basicColor = NULL, animationBehaviorFactory = NULL), FALSE)
VectorExplosionAnimationFactory.jclinitDone <- FALSE
VectorExplosionAnimationFactory.jclinit <- function() {
    if (!VectorExplosionAnimationFactory.jclinitDone) {
        VectorExplosionAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VectorExplosionAnimationFactory.jfields <- function(this) {
    this$vectorExplosionGenerator <- VectorExplosionGenerator.jm_getInstance_0()
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")
    invisible(NULL)
    invisible(NULL)
}

VectorExplosionAnimationFactory.jinit_2 <- function(this, basicColor, animationBehaviorFactory) {
    JObject.jinit_0(this)
    VectorExplosionAnimationFactory.jfields(this)
        this$animationBehaviorFactory <- animationBehaviorFactory
        JR.send(this, "jm_setBasicColorP_1", basicColor)
    invisible(this)
}
VectorExplosionAnimationFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(VectorExplosionAnimationFactory.jclass); VectorExplosionAnimationFactory.jinit_2(this, jp1, jp2); this }

VectorExplosionAnimationFactory.jvm_getInstanceAnimation_1 <- function(this, animationInterface) {
        vectorRotationAnimationInterface <- animationInterface
        frame <- JR.send(vectorRotationAnimationInterface, "jm_getFrame_0")
        framePoints <- JR.send(vectorRotationAnimationInterface, "jm_getPoints_1", frame)
        points <- JR.send(this$vectorExplosionGenerator, "jm_getInstance_3", framePoints, 6, JR.get(this$vectorExplosionGenerator, "ROTATION"))
        return(VectorRotationAnimation.jnew_3(points, JR.send(this, "jm_getBasicColorP_0"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(VectorExplosionAnimationFactory.jclass, "jm_getInstanceAnimation_1", VectorExplosionAnimationFactory.jvm_getInstanceAnimation_1)

VectorExplosionAnimationFactory.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
}
JR.defineMethod(VectorExplosionAnimationFactory.jclass, "jm_setBasicColorP_1", VectorExplosionAnimationFactory.jvm_setBasicColorP_1)

VectorExplosionAnimationFactory.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(VectorExplosionAnimationFactory.jclass, "jm_getBasicColorP_0", VectorExplosionAnimationFactory.jvm_getBasicColorP_0)



