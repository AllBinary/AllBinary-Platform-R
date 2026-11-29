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

NumberOnOwnGroupSequenceAI.jclass <- JR.newClass("NumberOnOwnGroupSequenceAI", function() SequenceAI.jclass, function() list(),
    list(numberOnSameTeam = NULL), FALSE)
NumberOnOwnGroupSequenceAI.jclinitDone <- FALSE
NumberOnOwnGroupSequenceAI.jclinit <- function() {
    if (!NumberOnOwnGroupSequenceAI.jclinitDone) {
        NumberOnOwnGroupSequenceAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NumberOnOwnGroupSequenceAI.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

NumberOnOwnGroupSequenceAI.jinit_4 <- function(this, numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        SequenceAI.jinit_3(this, artificialIntelligenceInterface, ownerLayerInterface, gameInput)
        NumberOnOwnGroupSequenceAI.jfields(this)
        this$numberOnSameTeam <- numberOnSameTeam
    invisible(this)
}
NumberOnOwnGroupSequenceAI.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(NumberOnOwnGroupSequenceAI.jclass); NumberOnOwnGroupSequenceAI.jinit_4(this, jp1, jp2, jp3, jp4); this }

NumberOnOwnGroupSequenceAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        layerInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        index <- JR.send(this, "jm_getIndex_0")
        if (JR.alength(this$numberOnSameTeam) > index) {
            size <- JR.send(GroupLayerManagerListener.jm_getInstance_0(), "jm_getGroupSizeFromInterface_1", layerInterface)
            if (JR.send(JR.aget(this$numberOnSameTeam, index), "jm_intValue_0") > size) {
                JR.send(this, "jm_next_0")
            }
        }
        JR.sendSuper(NumberOnOwnGroupSequenceAI.jclass, this, "jm_processAI_1", allBinaryLayerManager)
}
JR.defineMethod(NumberOnOwnGroupSequenceAI.jclass, "jm_processAI_1", NumberOnOwnGroupSequenceAI.jvm_processAI_1)



