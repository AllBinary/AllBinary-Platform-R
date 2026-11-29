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
# package org.allbinary.game.collision

OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jclass <- JR.newClass("OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer", function() LayerProcessor.jclass, function() list(),
    list(), FALSE)
OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jclinitDone <- FALSE
OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jclinit <- function() {
    if (!OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jclinitDone) {
        OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jfields <- function(this) {
    invisible(NULL)
}

OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jinit_0 <- function(this) {
        LayerProcessor.jinit_1(this, OptimizedAllBinaryCollisionLayerManager.jnew_0())
        OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jfields(this)
    invisible(this)
}
OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jnew_0 <- function() { this <- JR.newObject(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jclass); OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jinit_0(this); this }

OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jvm_processAt_3 <- function(this, allBinaryLayerManager, layerInterface, startIndex) {
        collidableInterfaceCompositeInterface <- layerInterface
        collidableBase <- JR.send(collidableInterfaceCompositeInterface, "jm_getCollidableInferface_0")
        if (JR.send(collidableBase, "jm_isCollidable_1", collidableInterfaceCompositeInterface)) {
            layerManager <- JR.send(this, "jm_getLayerManager_0")
            size <- JR.send(layerManager, "jm_getSize_0")
            collidableInterfaceCompositeInterface2 <- NULL
            collidableBase2 <- NULL
            {
                index <- JR.i32(startIndex + 1)
                while (index < size) {
                collidableInterfaceCompositeInterface2 <- JR.send(layerManager, "jm_getLayerAt_1", index)
                collidableBase2 <- JR.send(collidableInterfaceCompositeInterface2, "jm_getCollidableInferface_0")
                if (JR.send(collidableBase2, "jm_isCollidable_1", collidableInterfaceCompositeInterface) && JR.send(collidableBase, "jm_isCollision_2", collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2)) {
                    JR.send(collidableBase, "jm_collide_2", collidableInterfaceCompositeInterface, collidableInterfaceCompositeInterface2)
                    JR.send(collidableBase2, "jm_collide_2", collidableInterfaceCompositeInterface2, collidableInterfaceCompositeInterface)
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
}
JR.defineMethod(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jclass, "jm_processAt_3", OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jvm_processAt_3)

OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jvm_isProcessorLayer_1 <- function(this, layerInterface) {
        if (JR.send(layerInterface, "jm_implmentsCollidableInterface_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jclass, "jm_isProcessorLayer_1", OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer.jvm_isProcessorLayer_1)



