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

DiveAndDirectionalTrackingAIFactory.jclass <- JR.newClass("DiveAndDirectionalTrackingAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
DiveAndDirectionalTrackingAIFactory.jclinitDone <- FALSE
DiveAndDirectionalTrackingAIFactory.jclinit <- function() {
    if (!DiveAndDirectionalTrackingAIFactory.jclinitDone) {
        DiveAndDirectionalTrackingAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DiveAndDirectionalTrackingAIFactory.jfields <- function(this) {
    invisible(NULL)
}
DiveAndDirectionalTrackingAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DiveAndDirectionalTrackingAIFactory.jfields(this)
    invisible(this)
}
DiveAndDirectionalTrackingAIFactory.jnew_0 <- function() { this <- JR.newObject(DiveAndDirectionalTrackingAIFactory.jclass); DiveAndDirectionalTrackingAIFactory.jinit_0(this); this }

DiveAndDirectionalTrackingAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        visitorCanBeNull <- JR.send(hashtable, "jm_get_1", BasicAI.jstatic_AI_VISITOR())
        if (is.null(visitorCanBeNull)) {
            visitorCanBeNull <- ThrustAIVisitorFactory.jm_getInstance_0()
        }
        hashtable2 <- JR.send(BasicProbabilityAIDataFactory.jnew_0(), "jm_getInstance_0")
        JR.send(hashtable2, "jm_put_2", BasicAI.jstatic_AI_VISITOR(), LastKeyAIVisitorFactory.jm_getInstance_0())
        artificialIntelligenceInterface <- JR.send(BasicRandomAIFactory.jnew_0(), "jm_getInstance_3", hashtable2, ownerLayerInterface, gameInput)
        return(DiveAndDirectionalTrackingAI.jnew_4(ownerLayerInterface, artificialIntelligenceInterface, gameInput, visitorCanBeNull))
}
JR.defineMethod(DiveAndDirectionalTrackingAIFactory.jclass, "jm_getInstance_3", DiveAndDirectionalTrackingAIFactory.jvm_getInstance_3)



