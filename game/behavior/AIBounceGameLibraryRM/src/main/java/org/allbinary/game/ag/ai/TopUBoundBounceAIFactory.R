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
# package org.allbinary.game.ag.ai

TopUBoundBounceAIFactory.jclass <- JR.newClass("TopUBoundBounceAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
TopUBoundBounceAIFactory.jclinitDone <- FALSE
TopUBoundBounceAIFactory.jclinit <- function() {
    if (!TopUBoundBounceAIFactory.jclinitDone) {
        TopUBoundBounceAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TopUBoundBounceAIFactory.jfields <- function(this) {
    invisible(NULL)
}
TopUBoundBounceAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TopUBoundBounceAIFactory.jfields(this)
    invisible(this)
}
TopUBoundBounceAIFactory.jnew_0 <- function() { this <- JR.newObject(TopUBoundBounceAIFactory.jclass); TopUBoundBounceAIFactory.jinit_0(this); this }

TopUBoundBounceAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        velocityInterfaceCompositeInterface <- ownerLayerInterface
        velocityInterface <- JR.send(velocityInterfaceCompositeInterface, "jm_getVelocityProperties_0")
        maxDistancePerTick <- (JR.shr(JR.send(velocityInterface, "jm_getMaxForwardVelocity_0"), JR.send(JR.send(velocityInterface, "jm_getVelocityXBasicDecimalP_0"), "jm_getScaledFactor_0")))
        halfWidth <- JR.i32(JR.i32(JR.imul(JR.send(ownerLayerInterface, "jm_getWidth_0"), 2) + maxDistancePerTick) + 1)
        halfHeight <- JR.i32(JR.i32(JR.imul(JR.send(ownerLayerInterface, "jm_getHeight_0"), 2) + maxDistancePerTick) + 1)
        point <- JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", halfWidth, JR.i32(halfHeight + 60))
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        rectangle <- Rectangle.jnew_3(point, (JR.i32(JR.i32(JR.send(displayInfo, "jm_getLastWidth_0") - halfWidth) - JR.send(point, "jm_getX_0"))), (JR.i32(JR.i32(JR.send(displayInfo, "jm_getLastHeight_0") - halfHeight) - JR.send(point, "jm_getY_0"))))
        return(BoundBounceAI.jnew_4(ownerLayerInterface, gameInput, TopULayerBounds.jnew_1(rectangle), ReverseVelocityBoundsVisitor.jnew_1(ownerLayerInterface)))
}
JR.defineMethod(TopUBoundBounceAIFactory.jclass, "jm_getInstance_3", TopUBoundBounceAIFactory.jvm_getInstance_3)



