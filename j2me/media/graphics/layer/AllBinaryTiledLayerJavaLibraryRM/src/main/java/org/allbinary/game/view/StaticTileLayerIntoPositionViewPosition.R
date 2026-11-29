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

StaticTileLayerIntoPositionViewPosition.jclass <- JR.newClass("StaticTileLayerIntoPositionViewPosition", function() ViewPosition.jclass, function() list(),
    list(), FALSE)
StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer <- NULL
StaticTileLayerIntoPositionViewPosition.jcell_layer <- NULL
StaticTileLayerIntoPositionViewPosition.jclinitDone <- FALSE
StaticTileLayerIntoPositionViewPosition.jclinit <- function() {
    if (!StaticTileLayerIntoPositionViewPosition.jclinitDone) {
        StaticTileLayerIntoPositionViewPosition.jclinitDone <<- TRUE
        StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer <<- NullLayer.jm_getInstance_0()
        StaticTileLayerIntoPositionViewPosition.jcell_layer <<- AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()
    }
    invisible(NULL)
}
StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer <- function() { StaticTileLayerIntoPositionViewPosition.jclinit(); StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer }
StaticTileLayerIntoPositionViewPosition.jsetstatic_tiledLayer <- function(jvalue) { StaticTileLayerIntoPositionViewPosition.jclinit(); StaticTileLayerIntoPositionViewPosition.jcell_tiledLayer <<- jvalue; invisible(jvalue) }
StaticTileLayerIntoPositionViewPosition.jstatic_layer <- function() { StaticTileLayerIntoPositionViewPosition.jclinit(); StaticTileLayerIntoPositionViewPosition.jcell_layer }
StaticTileLayerIntoPositionViewPosition.jsetstatic_layer <- function(jvalue) { StaticTileLayerIntoPositionViewPosition.jclinit(); StaticTileLayerIntoPositionViewPosition.jcell_layer <<- jvalue; invisible(jvalue) }

StaticTileLayerIntoPositionViewPosition.jfields <- function(this) {
    invisible(NULL)
}

StaticTileLayerIntoPositionViewPosition.jinit_0 <- function(this) {
        ViewPosition.jinit_3(this, 0, 0, 0)
        StaticTileLayerIntoPositionViewPosition.jfields(this)
    invisible(this)
}
StaticTileLayerIntoPositionViewPosition.jnew_0 <- function() { this <- JR.newObject(StaticTileLayerIntoPositionViewPosition.jclass); StaticTileLayerIntoPositionViewPosition.jinit_0(this); this }

StaticTileLayerIntoPositionViewPosition.jvm_getX_0 <- function(this) {
        return(JR.i32(JR.sendSuper(StaticTileLayerIntoPositionViewPosition.jclass, this, "jm_getX_0") - JR.send(StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer(), "jm_getXP_0")))
}
JR.defineMethod(StaticTileLayerIntoPositionViewPosition.jclass, "jm_getX_0", StaticTileLayerIntoPositionViewPosition.jvm_getX_0)

StaticTileLayerIntoPositionViewPosition.jvm_getY_0 <- function(this) {
        return(JR.i32(JR.sendSuper(StaticTileLayerIntoPositionViewPosition.jclass, this, "jm_getY_0") - JR.send(StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer(), "jm_getYP_0")))
}
JR.defineMethod(StaticTileLayerIntoPositionViewPosition.jclass, "jm_getY_0", StaticTileLayerIntoPositionViewPosition.jvm_getY_0)

StaticTileLayerIntoPositionViewPosition.jvm_getZ_0 <- function(this) {
        return(JR.i32(JR.sendSuper(StaticTileLayerIntoPositionViewPosition.jclass, this, "jm_getZ_0") - JR.send(StaticTileLayerIntoPositionViewPosition.jstatic_tiledLayer(), "jm_getZP_0")))
}
JR.defineMethod(StaticTileLayerIntoPositionViewPosition.jclass, "jm_getZ_0", StaticTileLayerIntoPositionViewPosition.jvm_getZ_0)

StaticTileLayerIntoPositionViewPosition.jm_setTiledLayer_1 <- function(tiledLayer) {
        StaticTileLayerIntoPositionViewPosition.jsetstatic_tiledLayer(tiledLayer)
}



