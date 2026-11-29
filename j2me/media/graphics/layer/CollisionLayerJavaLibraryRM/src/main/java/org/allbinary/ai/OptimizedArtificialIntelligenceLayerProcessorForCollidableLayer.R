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

OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jclass <- JR.newClass("OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer", function() LayerProcessor.jclass, function() list(),
    list(), FALSE)
OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jclinitDone <- FALSE
OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jclinit <- function() {
    if (!OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jclinitDone) {
        OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jfields <- function(this) {
    invisible(NULL)
}

OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jinit_0 <- function(this) {
        LayerProcessor.jinit_1(this, OptimizedArtificialIntelligenceLayerManager.jnew_0())
        OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jfields(this)
    invisible(this)
}
OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jnew_0 <- function() { this <- JR.newObject(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jclass); OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jinit_0(this); this }

OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jvm_processAt_3 <- function(this, allBinaryLayerManager, layerInterface, index) {
        artificialIntelligenceCompositeInterface <- layerInterface
        JR.send(JR.send(artificialIntelligenceCompositeInterface, "jm_getArtificialIntelligenceInterface_0"), "jm_processAI_1", allBinaryLayerManager)
}
JR.defineMethod(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jclass, "jm_processAt_3", OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jvm_processAt_3)

OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jvm_isProcessorLayer_1 <- function(this, layerInterface) {
        if (JR.send(layerInterface, "jm_implmentsArtificialIntelligenceCompositeInterface_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jclass, "jm_isProcessorLayer_1", OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer.jvm_isProcessorLayer_1)



