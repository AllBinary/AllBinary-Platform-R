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
# package org.allbinary.media.graphics.geography.map.racetrack

TiledLayerFactory.jclass <- JR.newClass("TiledLayerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
TiledLayerFactory.jclinitDone <- FALSE
TiledLayerFactory.jclinit <- function() {
    if (!TiledLayerFactory.jclinitDone) {
        TiledLayerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TiledLayerFactory.jfields <- function(this) {
    invisible(NULL)
}
TiledLayerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TiledLayerFactory.jfields(this)
    invisible(this)
}
TiledLayerFactory.jnew_0 <- function() { this <- JR.newObject(TiledLayerFactory.jclass); TiledLayerFactory.jinit_0(this); this }

TiledLayerFactory.jvm_getInstance_1 <- function(this, raceTrackData) {
        mapArray <- JR.send(raceTrackData, "jm_getMapArray_0")
        return(TiledLayer.jnew_5(JR.alength(JR.aget(mapArray, 0)), JR.alength(mapArray), JR.send(raceTrackData, "jm_getTileSetImage_0"), JR.send(raceTrackData, "jm_getCellWidth_0"), JR.send(raceTrackData, "jm_getCellHeight_0")))
}
JR.defineMethod(TiledLayerFactory.jclass, "jm_getInstance_1", TiledLayerFactory.jvm_getInstance_1)

TiledLayerFactory.jvm_getMiniInstance_1 <- function(this, raceTrackData) {
        mapArray <- JR.send(raceTrackData, "jm_getMapArray_0")
        return(TiledLayer.jnew_5(JR.alength(JR.aget(mapArray, 0)), JR.alength(mapArray), JR.send(raceTrackData, "jm_getMiniTileSetImage_0"), JR.send(raceTrackData, "jm_getMiniCellWidth_0"), JR.send(raceTrackData, "jm_getMiniCellHeight_0")))
}
JR.defineMethod(TiledLayerFactory.jclass, "jm_getMiniInstance_1", TiledLayerFactory.jvm_getMiniInstance_1)



