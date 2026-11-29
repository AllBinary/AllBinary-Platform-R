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

OptimizedAllBinaryCollisionLayerManager.jclass <- JR.newClass("OptimizedAllBinaryCollisionLayerManager", function() LayerManager.jclass, function() list(),
    list(), FALSE)
OptimizedAllBinaryCollisionLayerManager.jclinitDone <- FALSE
OptimizedAllBinaryCollisionLayerManager.jclinit <- function() {
    if (!OptimizedAllBinaryCollisionLayerManager.jclinitDone) {
        OptimizedAllBinaryCollisionLayerManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OptimizedAllBinaryCollisionLayerManager.jfields <- function(this) {
    invisible(NULL)
}

OptimizedAllBinaryCollisionLayerManager.jinit_0 <- function(this) {
        LayerManager.jinit_1(this, LayerManagerNoDebug.jm_getInstance_0())
        OptimizedAllBinaryCollisionLayerManager.jfields(this)
    invisible(this)
}
OptimizedAllBinaryCollisionLayerManager.jnew_0 <- function() { this <- JR.newObject(OptimizedAllBinaryCollisionLayerManager.jclass); OptimizedAllBinaryCollisionLayerManager.jinit_0(this); this }



