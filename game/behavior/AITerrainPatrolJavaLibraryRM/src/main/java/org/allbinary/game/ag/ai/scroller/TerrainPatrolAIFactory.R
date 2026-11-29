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

TerrainPatrolAIFactory.jclass <- JR.newClass("TerrainPatrolAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
TerrainPatrolAIFactory.jclinitDone <- FALSE
TerrainPatrolAIFactory.jclinit <- function() {
    if (!TerrainPatrolAIFactory.jclinitDone) {
        TerrainPatrolAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TerrainPatrolAIFactory.jfields <- function(this) {
    invisible(NULL)
}
TerrainPatrolAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TerrainPatrolAIFactory.jfields(this)
    invisible(this)
}
TerrainPatrolAIFactory.jnew_0 <- function() { this <- JR.newObject(TerrainPatrolAIFactory.jclass); TerrainPatrolAIFactory.jinit_0(this); this }

TerrainPatrolAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        JR.send(hashtable, "jm_put_2", BasePatrolAI.jstatic_MAX_DISTANCE(), JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 220))
        return(TerrainPatrolAI.jnew_3(hashtable, ownerLayerInterface, gameInput))
}
JR.defineMethod(TerrainPatrolAIFactory.jclass, "jm_getInstance_3", TerrainPatrolAIFactory.jvm_getInstance_3)



