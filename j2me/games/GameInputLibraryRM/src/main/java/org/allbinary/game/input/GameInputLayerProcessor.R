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

GameInputLayerProcessor.jclass <- JR.newClass("GameInputLayerProcessor", function() LayerProcessor.jclass, function() list(),
    list(), FALSE)
GameInputLayerProcessor.jclinitDone <- FALSE
GameInputLayerProcessor.jclinit <- function() {
    if (!GameInputLayerProcessor.jclinitDone) {
        GameInputLayerProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameInputLayerProcessor.jfields <- function(this) {
    invisible(NULL)
}

GameInputLayerProcessor.jinit_0 <- function(this) {
        LayerProcessor.jinit_1(this, GameInputLayerManager.jnew_0())
        GameInputLayerProcessor.jfields(this)
    invisible(this)
}
GameInputLayerProcessor.jnew_0 <- function() { this <- JR.newObject(GameInputLayerProcessor.jclass); GameInputLayerProcessor.jinit_0(this); this }

GameInputLayerProcessor.jvm_processAt_3 <- function(this, allBinaryLayerManager, layerInterface, index) {
        gameInputInterface <- layerInterface
        JR.send(gameInputInterface, "jm_processInput_1", allBinaryLayerManager)
}
JR.defineMethod(GameInputLayerProcessor.jclass, "jm_processAt_3", GameInputLayerProcessor.jvm_processAt_3)

GameInputLayerProcessor.jvm_isProcessorLayer_1 <- function(this, layerInterface) {
        if (JR.send(layerInterface, "jm_implmentsGameInputInterface_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(GameInputLayerProcessor.jclass, "jm_isProcessorLayer_1", GameInputLayerProcessor.jvm_isProcessorLayer_1)



