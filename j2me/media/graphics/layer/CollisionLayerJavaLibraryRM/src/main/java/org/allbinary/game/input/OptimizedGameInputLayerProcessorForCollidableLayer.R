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
# package org.allbinary.game.input

OptimizedGameInputLayerProcessorForCollidableLayer.jclass <- JR.newClass("OptimizedGameInputLayerProcessorForCollidableLayer", function() LayerProcessor.jclass, function() list(),
    list(), FALSE)
OptimizedGameInputLayerProcessorForCollidableLayer.jclinitDone <- FALSE
OptimizedGameInputLayerProcessorForCollidableLayer.jclinit <- function() {
    if (!OptimizedGameInputLayerProcessorForCollidableLayer.jclinitDone) {
        OptimizedGameInputLayerProcessorForCollidableLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OptimizedGameInputLayerProcessorForCollidableLayer.jfields <- function(this) {
    invisible(NULL)
}

OptimizedGameInputLayerProcessorForCollidableLayer.jinit_0 <- function(this) {
        LayerProcessor.jinit_1(this, OptimizedGameInputLayerManager.jnew_0())
        OptimizedGameInputLayerProcessorForCollidableLayer.jfields(this)
    invisible(this)
}
OptimizedGameInputLayerProcessorForCollidableLayer.jnew_0 <- function() { this <- JR.newObject(OptimizedGameInputLayerProcessorForCollidableLayer.jclass); OptimizedGameInputLayerProcessorForCollidableLayer.jinit_0(this); this }

OptimizedGameInputLayerProcessorForCollidableLayer.jvm_processAt_3 <- function(this, allBinaryLayerManager, layerInterface, index) {
        gameInputInterface <- layerInterface
        JR.send(gameInputInterface, "jm_processInput_1", allBinaryLayerManager)
}
JR.defineMethod(OptimizedGameInputLayerProcessorForCollidableLayer.jclass, "jm_processAt_3", OptimizedGameInputLayerProcessorForCollidableLayer.jvm_processAt_3)

OptimizedGameInputLayerProcessorForCollidableLayer.jvm_isProcessorLayer_1 <- function(this, layerInterface) {
        if (JR.send(layerInterface, "jm_implmentsGameInputInterface_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(OptimizedGameInputLayerProcessorForCollidableLayer.jclass, "jm_isProcessorLayer_1", OptimizedGameInputLayerProcessorForCollidableLayer.jvm_isProcessorLayer_1)



