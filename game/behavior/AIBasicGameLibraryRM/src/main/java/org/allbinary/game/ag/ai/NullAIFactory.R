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

NullAIFactory.jclass <- JR.newClass("NullAIFactory", function() JObject.jclass, function() list(ArtificialIntelligenceInterfaceFactoryInterface.jclass),
    list(), FALSE)
NullAIFactory.jcell_NULL_AI <- NULL
NullAIFactory.jclinitDone <- FALSE
NullAIFactory.jclinit <- function() {
    if (!NullAIFactory.jclinitDone) {
        NullAIFactory.jclinitDone <<- TRUE
        NullAIFactory.jcell_NULL_AI <<- NullAI.jnew_0()
    }
    invisible(NULL)
}
NullAIFactory.jstatic_NULL_AI <- function() { NullAIFactory.jclinit(); NullAIFactory.jcell_NULL_AI }
NullAIFactory.jsetstatic_NULL_AI <- function(jvalue) { NullAIFactory.jclinit(); NullAIFactory.jcell_NULL_AI <<- jvalue; invisible(jvalue) }

NullAIFactory.jfields <- function(this) {
    invisible(NULL)
}
NullAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullAIFactory.jfields(this)
    invisible(this)
}
NullAIFactory.jnew_0 <- function() { this <- JR.newObject(NullAIFactory.jclass); NullAIFactory.jinit_0(this); this }

NullAIFactory.jvm_getInstance_3 <- function(this, hashtable, ownerLayerInterface, gameInput) {
        return(NullAIFactory.jstatic_NULL_AI())
}
JR.defineMethod(NullAIFactory.jclass, "jm_getInstance_3", NullAIFactory.jvm_getInstance_3)

NullAIFactory.jm_getInstance_0 <- function() {
        return(NullAIFactory.jstatic_NULL_AI())
}



