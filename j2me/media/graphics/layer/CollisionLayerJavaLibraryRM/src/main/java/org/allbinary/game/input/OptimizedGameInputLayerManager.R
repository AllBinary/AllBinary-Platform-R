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

OptimizedGameInputLayerManager.jclass <- JR.newClass("OptimizedGameInputLayerManager", function() LayerManager.jclass, function() list(),
    list(), FALSE)
OptimizedGameInputLayerManager.jclinitDone <- FALSE
OptimizedGameInputLayerManager.jclinit <- function() {
    if (!OptimizedGameInputLayerManager.jclinitDone) {
        OptimizedGameInputLayerManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OptimizedGameInputLayerManager.jfields <- function(this) {
    invisible(NULL)
}

OptimizedGameInputLayerManager.jinit_0 <- function(this) {
        LayerManager.jinit_1(this, LayerManagerNoDebug.jm_getInstance_0())
        OptimizedGameInputLayerManager.jfields(this)
    invisible(this)
}
OptimizedGameInputLayerManager.jnew_0 <- function() { this <- JR.newObject(OptimizedGameInputLayerManager.jclass); OptimizedGameInputLayerManager.jinit_0(this); this }



