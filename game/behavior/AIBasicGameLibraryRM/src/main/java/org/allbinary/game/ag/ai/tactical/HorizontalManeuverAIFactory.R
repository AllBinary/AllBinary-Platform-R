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
# package org.allbinary.game.ag.ai.tactical

HorizontalManeuverAIFactory.jclass <- JR.newClass("HorizontalManeuverAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
HorizontalManeuverAIFactory.jclinitDone <- FALSE
HorizontalManeuverAIFactory.jclinit <- function() {
    if (!HorizontalManeuverAIFactory.jclinitDone) {
        HorizontalManeuverAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HorizontalManeuverAIFactory.jfields <- function(this) {
    invisible(NULL)
}
HorizontalManeuverAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HorizontalManeuverAIFactory.jfields(this)
    invisible(this)
}
HorizontalManeuverAIFactory.jnew_0 <- function() { this <- JR.newObject(HorizontalManeuverAIFactory.jclass); HorizontalManeuverAIFactory.jinit_0(this); this }

HorizontalManeuverAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        return(HorizontalManeuverAI.jnew_2(ownerLayerInterface, gameInput))
}
JR.defineMethod(HorizontalManeuverAIFactory.jclass, "jm_getInstance_3", HorizontalManeuverAIFactory.jvm_getInstance_3)



