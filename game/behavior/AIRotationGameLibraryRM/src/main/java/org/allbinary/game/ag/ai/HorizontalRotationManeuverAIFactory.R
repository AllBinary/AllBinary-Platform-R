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

HorizontalRotationManeuverAIFactory.jclass <- JR.newClass("HorizontalRotationManeuverAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
HorizontalRotationManeuverAIFactory.jclinitDone <- FALSE
HorizontalRotationManeuverAIFactory.jclinit <- function() {
    if (!HorizontalRotationManeuverAIFactory.jclinitDone) {
        HorizontalRotationManeuverAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HorizontalRotationManeuverAIFactory.jfields <- function(this) {
    invisible(NULL)
}
HorizontalRotationManeuverAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HorizontalRotationManeuverAIFactory.jfields(this)
    invisible(this)
}
HorizontalRotationManeuverAIFactory.jnew_0 <- function() { this <- JR.newObject(HorizontalRotationManeuverAIFactory.jclass); HorizontalRotationManeuverAIFactory.jinit_0(this); this }

HorizontalRotationManeuverAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        return(HorizontaRotationManeuverAI.jnew_2(ownerLayerInterface, gameInput))
}
JR.defineMethod(HorizontalRotationManeuverAIFactory.jclass, "jm_getInstance_3", HorizontalRotationManeuverAIFactory.jvm_getInstance_3)



