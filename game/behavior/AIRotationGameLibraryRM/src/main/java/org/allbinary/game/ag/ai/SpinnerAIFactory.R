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

SpinnerAIFactory.jclass <- JR.newClass("SpinnerAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
SpinnerAIFactory.jclinitDone <- FALSE
SpinnerAIFactory.jclinit <- function() {
    if (!SpinnerAIFactory.jclinitDone) {
        SpinnerAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpinnerAIFactory.jfields <- function(this) {
    invisible(NULL)
}
SpinnerAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SpinnerAIFactory.jfields(this)
    invisible(this)
}
SpinnerAIFactory.jnew_0 <- function() { this <- JR.newObject(SpinnerAIFactory.jclass); SpinnerAIFactory.jinit_0(this); this }

SpinnerAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        direction <- JR.arrayOf(numeric(0), Canvas.jstatic_LEFT())
        return(SpinnerAI.jnew_3(direction, ownerLayerInterface, gameInput))
}
JR.defineMethod(SpinnerAIFactory.jclass, "jm_getInstance_3", SpinnerAIFactory.jvm_getInstance_3)



