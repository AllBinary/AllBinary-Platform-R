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

NumberLayersSequenceAI.jclass <- JR.newClass("NumberLayersSequenceAI", function() SequenceAI.jclass, function() list(),
    list(numberOfLayersLeft = 0), FALSE)
NumberLayersSequenceAI.jclinitDone <- FALSE
NumberLayersSequenceAI.jclinit <- function() {
    if (!NumberLayersSequenceAI.jclinitDone) {
        NumberLayersSequenceAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NumberLayersSequenceAI.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

NumberLayersSequenceAI.jinit_4 <- function(this, numberOfEnemiesLeft, artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        SequenceAI.jinit_3(this, artificialIntelligenceInterface, ownerLayerInterface, gameInput)
        NumberLayersSequenceAI.jfields(this)
        this$numberOfLayersLeft <- numberOfEnemiesLeft
    invisible(this)
}
NumberLayersSequenceAI.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(NumberLayersSequenceAI.jclass); NumberLayersSequenceAI.jinit_4(this, jp1, jp2, jp3, jp4); this }

NumberLayersSequenceAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        if (JR.send(this, "jm_getIndex_0") == 0) {
            if (JR.send(allBinaryLayerManager, "jm_getSize_0") < this$numberOfLayersLeft) {
                JR.send(this, "jm_setIndex_1", 1)
            }
        }
        JR.sendSuper(NumberLayersSequenceAI.jclass, this, "jm_processAI_1", allBinaryLayerManager)
}
JR.defineMethod(NumberLayersSequenceAI.jclass, "jm_processAI_1", NumberLayersSequenceAI.jvm_processAI_1)



