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
# package org.allbinary.ai

ArtificialIntelligenceLayerProcessor.jclass <- JR.newClass("ArtificialIntelligenceLayerProcessor", function() LayerProcessor.jclass, function() list(),
    list(), FALSE)
ArtificialIntelligenceLayerProcessor.jclinitDone <- FALSE
ArtificialIntelligenceLayerProcessor.jclinit <- function() {
    if (!ArtificialIntelligenceLayerProcessor.jclinitDone) {
        ArtificialIntelligenceLayerProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ArtificialIntelligenceLayerProcessor.jfields <- function(this) {
    invisible(NULL)
}

ArtificialIntelligenceLayerProcessor.jinit_0 <- function(this) {
        LayerProcessor.jinit_1(this, ArtificialIntelligenceLayerManager.jnew_0())
        ArtificialIntelligenceLayerProcessor.jfields(this)
    invisible(this)
}
ArtificialIntelligenceLayerProcessor.jnew_0 <- function() { this <- JR.newObject(ArtificialIntelligenceLayerProcessor.jclass); ArtificialIntelligenceLayerProcessor.jinit_0(this); this }

ArtificialIntelligenceLayerProcessor.jvm_processAt_3 <- function(this, allBinaryLayerManager, layerInterface, index) {
        artificialIntelligenceCompositeInterface <- layerInterface
        JR.send(JR.send(artificialIntelligenceCompositeInterface, "jm_getArtificialIntelligenceInterface_0"), "jm_processAI_1", allBinaryLayerManager)
}
JR.defineMethod(ArtificialIntelligenceLayerProcessor.jclass, "jm_processAt_3", ArtificialIntelligenceLayerProcessor.jvm_processAt_3)

ArtificialIntelligenceLayerProcessor.jvm_isProcessorLayer_1 <- function(this, layerInterface) {
        if (JR.send(layerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(ArtificialIntelligenceLayerProcessor.jclass, "jm_isProcessorLayer_1", ArtificialIntelligenceLayerProcessor.jvm_isProcessorLayer_1)



