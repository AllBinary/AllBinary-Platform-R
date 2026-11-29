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

HorizontalScreenPatrolFiringAIFactory.jclass <- JR.newClass("HorizontalScreenPatrolFiringAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
HorizontalScreenPatrolFiringAIFactory.jclinitDone <- FALSE
HorizontalScreenPatrolFiringAIFactory.jclinit <- function() {
    if (!HorizontalScreenPatrolFiringAIFactory.jclinitDone) {
        HorizontalScreenPatrolFiringAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HorizontalScreenPatrolFiringAIFactory.jfields <- function(this) {
    invisible(NULL)
}
HorizontalScreenPatrolFiringAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HorizontalScreenPatrolFiringAIFactory.jfields(this)
    invisible(this)
}
HorizontalScreenPatrolFiringAIFactory.jnew_0 <- function() { this <- JR.newObject(HorizontalScreenPatrolFiringAIFactory.jclass); HorizontalScreenPatrolFiringAIFactory.jinit_0(this); this }

HorizontalScreenPatrolFiringAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        return(HorizontalScreenPatrolAI.jnew_3(hashtable, ownerLayerInterface, gameInput))
}
JR.defineMethod(HorizontalScreenPatrolFiringAIFactory.jclass, "jm_getInstance_3", HorizontalScreenPatrolFiringAIFactory.jvm_getInstance_3)



