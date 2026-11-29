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

KeyPressesAIFactory.jclass <- JR.newClass("KeyPressesAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
KeyPressesAIFactory.jclinitDone <- FALSE
KeyPressesAIFactory.jclinit <- function() {
    if (!KeyPressesAIFactory.jclinitDone) {
        KeyPressesAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeyPressesAIFactory.jfields <- function(this) {
    invisible(NULL)
}
KeyPressesAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    KeyPressesAIFactory.jfields(this)
    invisible(this)
}
KeyPressesAIFactory.jnew_0 <- function() { this <- JR.newObject(KeyPressesAIFactory.jclass); KeyPressesAIFactory.jinit_0(this); this }

KeyPressesAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        isSingleKeyProcessing <- JR.send(InputFeatureFactory.jm_getInstance_0(), "jm_isSingleKeyProcessing_0")
        if (isSingleKeyProcessing) {
            return(KeyPressesAI.jnew_3(hashtable, ownerLayerInterface, gameInput))
        } else {
            return(MultiKeyPressesAI.jnew_3(hashtable, ownerLayerInterface, gameInput))
        }
}
JR.defineMethod(KeyPressesAIFactory.jclass, "jm_getInstance_3", KeyPressesAIFactory.jvm_getInstance_3)



