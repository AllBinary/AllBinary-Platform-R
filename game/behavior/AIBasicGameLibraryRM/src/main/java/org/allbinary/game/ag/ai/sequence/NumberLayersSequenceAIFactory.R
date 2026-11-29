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
# package org.allbinary.game.ag.ai.sequence

NumberLayersSequenceAIFactory.jclass <- JR.newClass("NumberLayersSequenceAIFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
NumberLayersSequenceAIFactory.jclinitDone <- FALSE
NumberLayersSequenceAIFactory.jclinit <- function() {
    if (!NumberLayersSequenceAIFactory.jclinitDone) {
        NumberLayersSequenceAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NumberLayersSequenceAIFactory.jfields <- function(this) {
    invisible(NULL)
}
NumberLayersSequenceAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NumberLayersSequenceAIFactory.jfields(this)
    invisible(this)
}
NumberLayersSequenceAIFactory.jnew_0 <- function() { this <- JR.newObject(NumberLayersSequenceAIFactory.jclass); NumberLayersSequenceAIFactory.jinit_0(this); this }

NumberLayersSequenceAIFactory.jvm_getInstance_4 <- function(this, numberOfEnemiesLeft, artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        return(NumberLayersSequenceAI.jnew_4(numberOfEnemiesLeft, artificialIntelligenceInterface, ownerLayerInterface, gameInput))
}
JR.defineMethod(NumberLayersSequenceAIFactory.jclass, "jm_getInstance_4", NumberLayersSequenceAIFactory.jvm_getInstance_4)



