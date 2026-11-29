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

OptimizedTickableLayerManager.jclass <- JR.newClass("OptimizedTickableLayerManager", function() LayerManager.jclass, function() list(),
    list(), FALSE)
OptimizedTickableLayerManager.jclinitDone <- FALSE
OptimizedTickableLayerManager.jclinit <- function() {
    if (!OptimizedTickableLayerManager.jclinitDone) {
        OptimizedTickableLayerManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OptimizedTickableLayerManager.jfields <- function(this) {
    invisible(NULL)
}

OptimizedTickableLayerManager.jinit_0 <- function(this) {
        LayerManager.jinit_1(this, LayerManagerNoDebug.jm_getInstance_0())
        OptimizedTickableLayerManager.jfields(this)
    invisible(this)
}
OptimizedTickableLayerManager.jnew_0 <- function() { this <- JR.newObject(OptimizedTickableLayerManager.jclass); OptimizedTickableLayerManager.jinit_0(this); this }



