# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.view

TileLayerPositionIntoViewPosition.jclass <- JR.newClass("TileLayerPositionIntoViewPosition", function() ViewPosition.jclass, function() list(),
    list(tiledLayer = NULL), FALSE)
TileLayerPositionIntoViewPosition.jclinitDone <- FALSE
TileLayerPositionIntoViewPosition.jclinit <- function() {
    if (!TileLayerPositionIntoViewPosition.jclinitDone) {
        TileLayerPositionIntoViewPosition.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TileLayerPositionIntoViewPosition.jfields <- function(this) {
    this$tiledLayer <- NullLayer.jm_getInstance_0()
    invisible(NULL)
}

TileLayerPositionIntoViewPosition.jinit_0 <- function(this) {
        ViewPosition.jinit_3(this, 0, 0, 0)
        TileLayerPositionIntoViewPosition.jfields(this)
    invisible(this)
}
TileLayerPositionIntoViewPosition.jnew_0 <- function() { this <- JR.newObject(TileLayerPositionIntoViewPosition.jclass); TileLayerPositionIntoViewPosition.jinit_0(this); this }

TileLayerPositionIntoViewPosition.jvm_getX_0 <- function(this) {
        return(JR.i32(JR.sendSuper(TileLayerPositionIntoViewPosition.jclass, this, "jm_getX_0") - JR.send(this$tiledLayer, "jm_getXP_0")))
}
JR.defineMethod(TileLayerPositionIntoViewPosition.jclass, "jm_getX_0", TileLayerPositionIntoViewPosition.jvm_getX_0)

TileLayerPositionIntoViewPosition.jvm_getY_0 <- function(this) {
        return(JR.i32(JR.sendSuper(TileLayerPositionIntoViewPosition.jclass, this, "jm_getY_0") - JR.send(this$tiledLayer, "jm_getYP_0")))
}
JR.defineMethod(TileLayerPositionIntoViewPosition.jclass, "jm_getY_0", TileLayerPositionIntoViewPosition.jvm_getY_0)

TileLayerPositionIntoViewPosition.jvm_getZ_0 <- function(this) {
        return(JR.i32(JR.sendSuper(TileLayerPositionIntoViewPosition.jclass, this, "jm_getZ_0") - JR.send(this$tiledLayer, "jm_getZP_0")))
}
JR.defineMethod(TileLayerPositionIntoViewPosition.jclass, "jm_getZ_0", TileLayerPositionIntoViewPosition.jvm_getZ_0)

TileLayerPositionIntoViewPosition.jvm_setTiledLayer_1 <- function(this, tiledLayer) {
        this$tiledLayer <- tiledLayer
}
JR.defineMethod(TileLayerPositionIntoViewPosition.jclass, "jm_setTiledLayer_1", TileLayerPositionIntoViewPosition.jvm_setTiledLayer_1)



