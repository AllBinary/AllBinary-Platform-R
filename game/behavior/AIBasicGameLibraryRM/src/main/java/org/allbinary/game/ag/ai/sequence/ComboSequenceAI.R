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

ComboSequenceAI.jclass <- JR.newClass("ComboSequenceAI", function() SequenceAI.jclass, function() list(),
    list(), FALSE)
ComboSequenceAI.jclinitDone <- FALSE
ComboSequenceAI.jclinit <- function() {
    if (!ComboSequenceAI.jclinitDone) {
        ComboSequenceAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ComboSequenceAI.jfields <- function(this) {
    invisible(NULL)
}

ComboSequenceAI.jinit_3 <- function(this, artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        SequenceAI.jinit_3(this, artificialIntelligenceInterface, ownerLayerInterface, gameInput)
        ComboSequenceAI.jfields(this)
    invisible(this)
}
ComboSequenceAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ComboSequenceAI.jclass); ComboSequenceAI.jinit_3(this, jp1, jp2, jp3); this }

ComboSequenceAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        artificialIntelligenceInterfaceArray <- JR.send(this, "jm_getArtificialIntelligenceInterface_0")
        size <- JR.alength(artificialIntelligenceInterfaceArray)
        {
            index <- 0
            while (index < size) {
            JR.send(this, "jm_setIndex_1", index)
            JR.sendSuper(ComboSequenceAI.jclass, this, "jm_processAI_1", allBinaryLayerManager)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ComboSequenceAI.jclass, "jm_processAI_1", ComboSequenceAI.jvm_processAI_1)



