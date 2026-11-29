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

TickableLayerManager.jclass <- JR.newClass("TickableLayerManager", function() LayerManager.jclass, function() list(),
    list(), FALSE)
TickableLayerManager.jclinitDone <- FALSE
TickableLayerManager.jclinit <- function() {
    if (!TickableLayerManager.jclinitDone) {
        TickableLayerManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TickableLayerManager.jfields <- function(this) {
    invisible(NULL)
}

TickableLayerManager.jinit_0 <- function(this) {
        LayerManager.jinit_1(this, LayerManagerNoDebug.jm_getInstance_0())
        TickableLayerManager.jfields(this)
    invisible(this)
}
TickableLayerManager.jnew_0 <- function() { this <- JR.newObject(TickableLayerManager.jclass); TickableLayerManager.jinit_0(this); this }



