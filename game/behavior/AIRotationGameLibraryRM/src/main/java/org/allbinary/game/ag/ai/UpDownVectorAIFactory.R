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

UpDownVectorAIFactory.jclass <- JR.newClass("UpDownVectorAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
UpDownVectorAIFactory.jclinitDone <- FALSE
UpDownVectorAIFactory.jclinit <- function() {
    if (!UpDownVectorAIFactory.jclinitDone) {
        UpDownVectorAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpDownVectorAIFactory.jfields <- function(this) {
    invisible(NULL)
}
UpDownVectorAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UpDownVectorAIFactory.jfields(this)
    invisible(this)
}
UpDownVectorAIFactory.jnew_0 <- function() { this <- JR.newObject(UpDownVectorAIFactory.jclass); UpDownVectorAIFactory.jinit_0(this); this }

UpDownVectorAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        return(UpDownVectorAI.jnew_2(ownerLayerInterface, gameInput))
}
JR.defineMethod(UpDownVectorAIFactory.jclass, "jm_getInstance_3", UpDownVectorAIFactory.jvm_getInstance_3)



