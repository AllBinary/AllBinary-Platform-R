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

PacePatrolAIFactory.jclass <- JR.newClass("PacePatrolAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
PacePatrolAIFactory.jclinitDone <- FALSE
PacePatrolAIFactory.jclinit <- function() {
    if (!PacePatrolAIFactory.jclinitDone) {
        PacePatrolAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PacePatrolAIFactory.jfields <- function(this) {
    invisible(NULL)
}
PacePatrolAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PacePatrolAIFactory.jfields(this)
    invisible(this)
}
PacePatrolAIFactory.jnew_0 <- function() { this <- JR.newObject(PacePatrolAIFactory.jclass); PacePatrolAIFactory.jinit_0(this); this }

PacePatrolAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        JR.send(hashtable, "jm_put_2", BasePatrolAI.jstatic_MAX_DISTANCE(), JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 220))
        return(PacePatrolAI.jnew_3(hashtable, ownerLayerInterface, gameInput))
}
JR.defineMethod(PacePatrolAIFactory.jclass, "jm_getInstance_3", PacePatrolAIFactory.jvm_getInstance_3)



