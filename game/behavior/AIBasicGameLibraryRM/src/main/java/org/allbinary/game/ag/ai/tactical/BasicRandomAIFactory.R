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

BasicRandomAIFactory.jclass <- JR.newClass("BasicRandomAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
BasicRandomAIFactory.jclinitDone <- FALSE
BasicRandomAIFactory.jclinit <- function() {
    if (!BasicRandomAIFactory.jclinitDone) {
        BasicRandomAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicRandomAIFactory.jfields <- function(this) {
    invisible(NULL)
}
BasicRandomAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicRandomAIFactory.jfields(this)
    invisible(this)
}
BasicRandomAIFactory.jnew_0 <- function() { this <- JR.newObject(BasicRandomAIFactory.jclass); BasicRandomAIFactory.jinit_0(this); this }

BasicRandomAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        visitor <- JR.send(hashtable, "jm_get_1", BasicAI.jstatic_AI_VISITOR())
        if (is.null(visitor)) {
            JR.throw(Exception.jnew_1("No Visitor Provided"))
        }
        inputProbability <- JR.send(hashtable, "jm_get_1", InputProbability.jstatic_INPUT_PROBABILITY())
        return(BasicRandomAI.jnew_4(ownerLayerInterface, gameInput, inputProbability, visitor))
}
JR.defineMethod(BasicRandomAIFactory.jclass, "jm_getInstance_3", BasicRandomAIFactory.jvm_getInstance_3)



