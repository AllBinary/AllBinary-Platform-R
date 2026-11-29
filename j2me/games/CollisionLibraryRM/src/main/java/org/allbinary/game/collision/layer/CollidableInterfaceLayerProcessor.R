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
# package org.allbinary.game.collision.layer

CollidableInterfaceLayerProcessor.jclass <- JR.newClass("CollidableInterfaceLayerProcessor", function() LayerProcessor.jclass, function() list(),
    list(), FALSE)
CollidableInterfaceLayerProcessor.jclinitDone <- FALSE
CollidableInterfaceLayerProcessor.jclinit <- function() {
    if (!CollidableInterfaceLayerProcessor.jclinitDone) {
        CollidableInterfaceLayerProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableInterfaceLayerProcessor.jfields <- function(this) {
    invisible(NULL)
}

CollidableInterfaceLayerProcessor.jinit_0 <- function(this) {
        LayerProcessor.jinit_1(this, CollidableInterfaceLayerManager.jnew_0())
        CollidableInterfaceLayerProcessor.jfields(this)
    invisible(this)
}
CollidableInterfaceLayerProcessor.jnew_0 <- function() { this <- JR.newObject(CollidableInterfaceLayerProcessor.jclass); CollidableInterfaceLayerProcessor.jinit_0(this); this }

CollidableInterfaceLayerProcessor.jvm_processAt_3 <- function(this, allBinaryLayerManager, layerInterface, index) {
        collidableInterfaceCompositeInterface <- layerInterface
        if (JR.send(JR.send(collidableInterfaceCompositeInterface, "jm_getCollidableInferface_0"), "jm_isCollidable_1", collidableInterfaceCompositeInterface)) {
            JR.send(AllBinaryCollisionManager.jm_getInstance_0(), "jm_process_3", JR.send(this, "jm_getLayerManager_0"), collidableInterfaceCompositeInterface, index)
        }
}
JR.defineMethod(CollidableInterfaceLayerProcessor.jclass, "jm_processAt_3", CollidableInterfaceLayerProcessor.jvm_processAt_3)

CollidableInterfaceLayerProcessor.jvm_isProcessorLayer_1 <- function(this, layerInterface) {
        if (JR.send(layerInterface, "jm_implmentsCollidableInterface_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(CollidableInterfaceLayerProcessor.jclass, "jm_isProcessorLayer_1", CollidableInterfaceLayerProcessor.jvm_isProcessorLayer_1)



