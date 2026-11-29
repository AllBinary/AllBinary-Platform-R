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

GameInputLayerManager.jclass <- JR.newClass("GameInputLayerManager", function() LayerManager.jclass, function() list(),
    list(), FALSE)
GameInputLayerManager.jclinitDone <- FALSE
GameInputLayerManager.jclinit <- function() {
    if (!GameInputLayerManager.jclinitDone) {
        GameInputLayerManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameInputLayerManager.jfields <- function(this) {
    invisible(NULL)
}

GameInputLayerManager.jinit_0 <- function(this) {
        LayerManager.jinit_1(this, LayerManagerNoDebug.jm_getInstance_0())
        GameInputLayerManager.jfields(this)
    invisible(this)
}
GameInputLayerManager.jnew_0 <- function() { this <- JR.newObject(GameInputLayerManager.jclass); GameInputLayerManager.jinit_0(this); this }



