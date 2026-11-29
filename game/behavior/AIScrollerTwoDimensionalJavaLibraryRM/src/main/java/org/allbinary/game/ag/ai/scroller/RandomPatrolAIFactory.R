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

RandomPatrolAIFactory.jclass <- JR.newClass("RandomPatrolAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
RandomPatrolAIFactory.jclinitDone <- FALSE
RandomPatrolAIFactory.jclinit <- function() {
    if (!RandomPatrolAIFactory.jclinitDone) {
        RandomPatrolAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RandomPatrolAIFactory.jfields <- function(this) {
    invisible(NULL)
}
RandomPatrolAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RandomPatrolAIFactory.jfields(this)
    invisible(this)
}
RandomPatrolAIFactory.jnew_0 <- function() { this <- JR.newObject(RandomPatrolAIFactory.jclass); RandomPatrolAIFactory.jinit_0(this); this }

RandomPatrolAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        return(RandomPatrolAI.jnew_3(hashtable, ownerLayerInterface, gameInput))
}
JR.defineMethod(RandomPatrolAIFactory.jclass, "jm_getInstance_3", RandomPatrolAIFactory.jvm_getInstance_3)



