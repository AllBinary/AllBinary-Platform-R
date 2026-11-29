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

RaceTrackGeographicMap.jclass <- JR.newClass("RaceTrackGeographicMap", function() BaseRaceTrackGeographicMap.jclass, function() list(),
    list(customMapGenerator = NULL), FALSE)
RaceTrackGeographicMap.jclinitDone <- FALSE
RaceTrackGeographicMap.jclinit <- function() {
    if (!RaceTrackGeographicMap.jclinitDone) {
        RaceTrackGeographicMap.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RaceTrackGeographicMap.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

RaceTrackGeographicMap.jinit_7 <- function(this, raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory, customMapGeneratorBaseFactory) {
        BaseRaceTrackGeographicMap.jinit_7(this, raceTrackInfo, raceTrackData, JR.send(tiledLayerFactoryInterface, "jm_getInstance_2", raceTrackInfo, raceTrackData), JR.send(BasicGeographicMapFactory.jnew_0(), "jm_getInstance_5", raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        RaceTrackGeographicMap.jfields(this)
        this$customMapGenerator <- JR.send(customMapGeneratorBaseFactory, "jm_create_1", this)
    invisible(this)
}
RaceTrackGeographicMap.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(RaceTrackGeographicMap.jclass); RaceTrackGeographicMap.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

RaceTrackGeographicMap.jvm_getCustomMapGenerator_0 <- function(this) {
        return(this$customMapGenerator)
}
JR.defineMethod(RaceTrackGeographicMap.jclass, "jm_getCustomMapGenerator_0", RaceTrackGeographicMap.jvm_getCustomMapGenerator_0)

RaceTrackGeographicMap.jvm_isValid_1 <- function(this, geographicMapCellPosition) {
        customMapArray <- JR.send(this$customMapGenerator, "jm_getCustomMapArray_0")
        if (JR.send(geographicMapCellPosition, "jm_getColumn_0") >= JR.alength(JR.aget(customMapArray, 0))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Column: ")
            JR.send(stringBuffer, "jm_appendint_1", JR.send(geographicMapCellPosition, "jm_getColumn_0"))
            JR.send(stringBuffer, "jm_append_1", " not in: ")
            JR.send(stringBuffer, "jm_appendint_1", JR.alength(JR.aget(customMapArray, 0)))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
            if (JR.send(geographicMapCellPosition, "jm_getColumn_0") == JR.alength(JR.aget(customMapArray, 0))) {
                return(TRUE)
            } else {
                return(FALSE)
            }
        } else if (JR.send(geographicMapCellPosition, "jm_getRow_0") > JR.alength(customMapArray)) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Row: ")
            JR.send(stringBuffer, "jm_appendint_1", JR.send(geographicMapCellPosition, "jm_getRow_0"))
            JR.send(stringBuffer, "jm_append_1", " not in: ")
            JR.send(stringBuffer, "jm_appendint_1", JR.alength(customMapArray))
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
            if (JR.send(geographicMapCellPosition, "jm_getRow_0") == JR.alength(customMapArray)) {
                return(TRUE)
            } else {
                return(FALSE)
            }
        }
        return(TRUE)
}
JR.defineMethod(RaceTrackGeographicMap.jclass, "jm_isValid_1", RaceTrackGeographicMap.jvm_isValid_1)



