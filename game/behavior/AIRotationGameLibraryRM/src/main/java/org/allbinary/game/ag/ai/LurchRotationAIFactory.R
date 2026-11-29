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

LurchRotationAIFactory.jclass <- JR.newClass("LurchRotationAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
LurchRotationAIFactory.jclinitDone <- FALSE
LurchRotationAIFactory.jclinit <- function() {
    if (!LurchRotationAIFactory.jclinitDone) {
        LurchRotationAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LurchRotationAIFactory.jfields <- function(this) {
    invisible(NULL)
}
LurchRotationAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LurchRotationAIFactory.jfields(this)
    invisible(this)
}
LurchRotationAIFactory.jnew_0 <- function() { this <- JR.newObject(LurchRotationAIFactory.jclass); LurchRotationAIFactory.jinit_0(this); this }

LurchRotationAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        return(LurchRotationAI.jnew_2(ownerLayerInterface, gameInput))
}
JR.defineMethod(LurchRotationAIFactory.jclass, "jm_getInstance_3", LurchRotationAIFactory.jvm_getInstance_3)



