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
# package org.allbinary.game.tick

OptimizedTickableLayerProcessor.jclass <- JR.newClass("OptimizedTickableLayerProcessor", function() LayerProcessor.jclass, function() list(),
    list(), FALSE)
OptimizedTickableLayerProcessor.jclinitDone <- FALSE
OptimizedTickableLayerProcessor.jclinit <- function() {
    if (!OptimizedTickableLayerProcessor.jclinitDone) {
        OptimizedTickableLayerProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OptimizedTickableLayerProcessor.jfields <- function(this) {
    invisible(NULL)
}

OptimizedTickableLayerProcessor.jinit_0 <- function(this) {
        LayerProcessor.jinit_1(this, OptimizedTickableLayerManager.jnew_0())
        OptimizedTickableLayerProcessor.jfields(this)
    invisible(this)
}
OptimizedTickableLayerProcessor.jnew_0 <- function() { this <- JR.newObject(OptimizedTickableLayerProcessor.jclass); OptimizedTickableLayerProcessor.jinit_0(this); this }

OptimizedTickableLayerProcessor.jvm_processAt_3 <- function(this, allBinaryLayerManager, layerInterface, index) {
        tickableInterface <- layerInterface
        JR.send(tickableInterface, "jm_processTick_1", allBinaryLayerManager)
}
JR.defineMethod(OptimizedTickableLayerProcessor.jclass, "jm_processAt_3", OptimizedTickableLayerProcessor.jvm_processAt_3)

OptimizedTickableLayerProcessor.jvm_isProcessorLayer_1 <- function(this, layerInterface) {
        if (JR.send(layerInterface, "jm_implmentsTickableInterface_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(OptimizedTickableLayerProcessor.jclass, "jm_isProcessorLayer_1", OptimizedTickableLayerProcessor.jvm_isProcessorLayer_1)



