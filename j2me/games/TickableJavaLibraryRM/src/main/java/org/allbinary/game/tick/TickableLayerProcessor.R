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

TickableLayerProcessor.jclass <- JR.newClass("TickableLayerProcessor", function() LayerProcessor.jclass, function() list(),
    list(), FALSE)
TickableLayerProcessor.jclinitDone <- FALSE
TickableLayerProcessor.jclinit <- function() {
    if (!TickableLayerProcessor.jclinitDone) {
        TickableLayerProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TickableLayerProcessor.jfields <- function(this) {
    invisible(NULL)
}

TickableLayerProcessor.jinit_0 <- function(this) {
        LayerProcessor.jinit_1(this, TickableLayerManager.jnew_0())
        TickableLayerProcessor.jfields(this)
    invisible(this)
}
TickableLayerProcessor.jnew_0 <- function() { this <- JR.newObject(TickableLayerProcessor.jclass); TickableLayerProcessor.jinit_0(this); this }

TickableLayerProcessor.jvm_processAt_3 <- function(this, allBinaryLayerManager, layerInterface, index) {
        tickableInterface <- layerInterface
        JR.send(tickableInterface, "jm_processTick_1", allBinaryLayerManager)
}
JR.defineMethod(TickableLayerProcessor.jclass, "jm_processAt_3", TickableLayerProcessor.jvm_processAt_3)

TickableLayerProcessor.jvm_isProcessorLayer_1 <- function(this, layerInterface) {
        if (JR.send(layerInterface, "jm_implmentsTickableInterface_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(TickableLayerProcessor.jclass, "jm_isProcessorLayer_1", TickableLayerProcessor.jvm_isProcessorLayer_1)



