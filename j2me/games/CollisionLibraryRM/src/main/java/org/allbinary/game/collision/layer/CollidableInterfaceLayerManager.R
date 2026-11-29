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

CollidableInterfaceLayerManager.jclass <- JR.newClass("CollidableInterfaceLayerManager", function() LayerManager.jclass, function() list(),
    list(), FALSE)
CollidableInterfaceLayerManager.jclinitDone <- FALSE
CollidableInterfaceLayerManager.jclinit <- function() {
    if (!CollidableInterfaceLayerManager.jclinitDone) {
        CollidableInterfaceLayerManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableInterfaceLayerManager.jfields <- function(this) {
    invisible(NULL)
}

CollidableInterfaceLayerManager.jinit_0 <- function(this) {
        LayerManager.jinit_1(this, LayerManagerNoDebug.jm_getInstance_0())
        CollidableInterfaceLayerManager.jfields(this)
    invisible(this)
}
CollidableInterfaceLayerManager.jnew_0 <- function() { this <- JR.newObject(CollidableInterfaceLayerManager.jclass); CollidableInterfaceLayerManager.jinit_0(this); this }



