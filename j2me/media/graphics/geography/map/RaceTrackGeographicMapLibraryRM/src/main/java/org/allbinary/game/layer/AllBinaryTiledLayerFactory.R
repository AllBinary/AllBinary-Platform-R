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
# package org.allbinary.game.layer

AllBinaryTiledLayerFactory.jclass <- JR.newClass("AllBinaryTiledLayerFactory", function() JObject.jclass, function() list(AllBinaryTiledLayerFactoryInterface.jclass),
    list(), FALSE)
AllBinaryTiledLayerFactory.jclinitDone <- FALSE
AllBinaryTiledLayerFactory.jclinit <- function() {
    if (!AllBinaryTiledLayerFactory.jclinitDone) {
        AllBinaryTiledLayerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryTiledLayerFactory.jfields <- function(this) {
    invisible(NULL)
}
AllBinaryTiledLayerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinaryTiledLayerFactory.jfields(this)
    invisible(this)
}
AllBinaryTiledLayerFactory.jnew_0 <- function() { this <- JR.newObject(AllBinaryTiledLayerFactory.jclass); AllBinaryTiledLayerFactory.jinit_0(this); this }

AllBinaryTiledLayerFactory.jvm_getInstance_2 <- function(this, raceTrackInfo, raceTrackData) {
        allbinaryTiledLayer <- NULL
        tiledLayer <- JR.send(TiledLayerFactory.jnew_0(), "jm_getInstance_1", raceTrackData)
        allbinaryTiledLayer <- AllBinaryJ2METiledLayer.jnew_4(JR.send(raceTrackData, "jm_getId_0"), tiledLayer, JR.send(raceTrackData, "jm_getMapArray_0"), JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "RED"), "jm_intValue_0"))
        JR.send(allbinaryTiledLayer, "jm_setCells_1", JR.send(raceTrackData, "jm_getMapArray_0"))
        return(allbinaryTiledLayer)
}
JR.defineMethod(AllBinaryTiledLayerFactory.jclass, "jm_getInstance_2", AllBinaryTiledLayerFactory.jvm_getInstance_2)

AllBinaryTiledLayerFactory.jvm_getMiniInstance_1 <- function(this, raceTrackData) {
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        tiledLayer <- JR.send(TiledLayerFactory.jnew_0(), "jm_getMiniInstance_1", raceTrackData)
        allbinaryTiledLayer <- AllBinaryJ2METiledLayer.jnew_4(JR.send(smallIntegerSingletonFactory, "jm_getAt_1", JR.i32(JR.i32(JR.send(JR.send(raceTrackData, "jm_getId_0"), "jm_intValue_0") + 100) + 1)), tiledLayer, JR.send(raceTrackData, "jm_getMapArray_0"), JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "RED"), "jm_intValue_0"))
        JR.send(allbinaryTiledLayer, "jm_setCells_1", JR.send(raceTrackData, "jm_getMapArray_0"))
        return(allbinaryTiledLayer)
}
JR.defineMethod(AllBinaryTiledLayerFactory.jclass, "jm_getMiniInstance_1", AllBinaryTiledLayerFactory.jvm_getMiniInstance_1)



