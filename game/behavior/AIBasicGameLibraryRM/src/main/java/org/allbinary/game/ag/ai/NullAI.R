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

NullAI.jclass <- JR.newClass("NullAI", function() ArtificialIntelligence.jclass, function() list(),
    list(), FALSE)
NullAI.jclinitDone <- FALSE
NullAI.jclinit <- function() {
    if (!NullAI.jclinitDone) {
        NullAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NullAI.jfields <- function(this) {
    invisible(NULL)
}

NullAI.jinit_0 <- function(this) {
    ArtificialIntelligence.jinit_0(this)
    NullAI.jfields(this)
    invisible(this)
}
NullAI.jnew_0 <- function() { this <- JR.newObject(NullAI.jclass); NullAI.jinit_0(this); this }

NullAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
}
JR.defineMethod(NullAI.jclass, "jm_processAI_1", NullAI.jvm_processAI_1)



