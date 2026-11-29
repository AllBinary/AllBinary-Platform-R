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

BasicGeographicMapFactory.jclass <- JR.newClass("BasicGeographicMapFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
BasicGeographicMapFactory.jclinitDone <- FALSE
BasicGeographicMapFactory.jclinit <- function() {
    if (!BasicGeographicMapFactory.jclinitDone) {
        BasicGeographicMapFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicGeographicMapFactory.jfields <- function(this) {
    invisible(NULL)
}
BasicGeographicMapFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicGeographicMapFactory.jfields(this)
    invisible(this)
}
BasicGeographicMapFactory.jnew_0 <- function() { this <- JR.newObject(BasicGeographicMapFactory.jclass); BasicGeographicMapFactory.jinit_0(this); this }

BasicGeographicMapFactory.jvm_getInstance_5 <- function(this, raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory) {
        return(BasicGeographicMap.jnew_9(JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", JR.i32(JR.i32(JR.send(JR.send(raceTrackInfo, "jm_getId_0"), "jm_intValue_0") + 100) + 1)), JR.send(raceTrackInfo, "jm_getName_0"), JR.send(raceTrackData, "jm_getCellTypeIdToGeographicMapCellTypeArray_0"), JR.send(tiledLayerFactoryInterface, "jm_getMiniInstance_1", raceTrackData), JR.get(BasicColorFactory.jm_getInstance_0(), "CLEAR_COLOR"), JR.get(BasicColorFactory.jm_getInstance_0(), "CLEAR_COLOR"), geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory.jnew_0(), geographicMapCellTypeFactory))
}
JR.defineMethod(BasicGeographicMapFactory.jclass, "jm_getInstance_5", BasicGeographicMapFactory.jvm_getInstance_5)



