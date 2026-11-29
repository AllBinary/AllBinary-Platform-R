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
# package org.allbinary.game.ag.ai.scroller

RandomPatrolFlockingFiringAIFactory.jclass <- JR.newClass("RandomPatrolFlockingFiringAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
RandomPatrolFlockingFiringAIFactory.jclinitDone <- FALSE
RandomPatrolFlockingFiringAIFactory.jclinit <- function() {
    if (!RandomPatrolFlockingFiringAIFactory.jclinitDone) {
        RandomPatrolFlockingFiringAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RandomPatrolFlockingFiringAIFactory.jfields <- function(this) {
    invisible(NULL)
}
RandomPatrolFlockingFiringAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RandomPatrolFlockingFiringAIFactory.jfields(this)
    invisible(this)
}
RandomPatrolFlockingFiringAIFactory.jnew_0 <- function() { this <- JR.newObject(RandomPatrolFlockingFiringAIFactory.jclass); RandomPatrolFlockingFiringAIFactory.jinit_0(this); this }

RandomPatrolFlockingFiringAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        artificialIntelligenceInterface <- JR.newArray(NULL, 2)
        JR.aset(artificialIntelligenceInterface, 0, RandomPatrolAI.jnew_3(hashtable, ownerLayerInterface, gameInput))
        JR.aset(artificialIntelligenceInterface, 1, TimedFireAI.jnew_3(1800, ownerLayerInterface, gameInput))
        return(ArrayAI.jnew_3(artificialIntelligenceInterface, ownerLayerInterface, gameInput))
}
JR.defineMethod(RandomPatrolFlockingFiringAIFactory.jclass, "jm_getInstance_3", RandomPatrolFlockingFiringAIFactory.jvm_getInstance_3)



