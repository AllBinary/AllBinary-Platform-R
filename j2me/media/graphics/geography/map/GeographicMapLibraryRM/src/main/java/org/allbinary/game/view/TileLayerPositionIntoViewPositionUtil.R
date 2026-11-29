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
# package org.allbinary.game.view

TileLayerPositionIntoViewPositionUtil.jclass <- JR.newClass("TileLayerPositionIntoViewPositionUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
TileLayerPositionIntoViewPositionUtil.jclinitDone <- FALSE
TileLayerPositionIntoViewPositionUtil.jclinit <- function() {
    if (!TileLayerPositionIntoViewPositionUtil.jclinitDone) {
        TileLayerPositionIntoViewPositionUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TileLayerPositionIntoViewPositionUtil.jfields <- function(this) {
    invisible(NULL)
}
TileLayerPositionIntoViewPositionUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TileLayerPositionIntoViewPositionUtil.jfields(this)
    invisible(this)
}
TileLayerPositionIntoViewPositionUtil.jnew_0 <- function() { this <- JR.newObject(TileLayerPositionIntoViewPositionUtil.jclass); TileLayerPositionIntoViewPositionUtil.jinit_0(this); this }

TileLayerPositionIntoViewPositionUtil.jm_init_2 <- function(gameCanvasInterface, viewPosition) {
        geographicMapCompositeInterface <- JR.send(gameCanvasInterface, "jm_getLayerManager_0")
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        tiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        JR.send(viewPosition, "jm_setTiledLayer_1", tiledLayer)
}



