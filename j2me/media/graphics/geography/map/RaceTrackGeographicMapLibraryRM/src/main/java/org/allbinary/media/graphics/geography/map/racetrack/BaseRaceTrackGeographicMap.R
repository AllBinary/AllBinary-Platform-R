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

BaseRaceTrackGeographicMap.jclass <- JR.newClass("BaseRaceTrackGeographicMap", function() BasicGeographicMap.jclass, function() list(RaceTrackGeographicMapInterface.jclass),
    list(logUtil = NULL, raceTrackInfo = NULL, raceTrackData = NULL, miniGeographicMap = NULL), FALSE)
BaseRaceTrackGeographicMap.jclinitDone <- FALSE
BaseRaceTrackGeographicMap.jclinit <- function() {
    if (!BaseRaceTrackGeographicMap.jclinitDone) {
        BaseRaceTrackGeographicMap.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseRaceTrackGeographicMap.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BaseRaceTrackGeographicMap.jinit_7 <- function(this, raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory) {
        BasicGeographicMap.jinit_9(this, JR.send(raceTrackInfo, "jm_getId_0"), JR.send(raceTrackInfo, "jm_getName_0"), JR.send(raceTrackData, "jm_getCellTypeIdToGeographicMapCellTypeArray_0"), tiledLayer, JR.send(raceTrackInfo, "jm_getForegroundBasicColor_0"), JR.send(raceTrackInfo, "jm_getBackgroundBasicColor_0"), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        BaseRaceTrackGeographicMap.jfields(this)
        this$raceTrackInfo <- raceTrackInfo
        this$raceTrackData <- raceTrackData
        this$miniGeographicMap <- miniGeographicMap
        miniTiledLayer <- JR.send(this$miniGeographicMap, "jm_getAllBinaryTiledLayer_0")
        if (JR.send(miniTiledLayer, "jm_getColumns_0") != JR.send(JR.send(this, "jm_getGeographicMapCellPositionFactory_0"), "jm_getColumns_0")) {
            error <- JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "RaceTrackMap has incorrect Mini Map columns: "), "jm_appendint_1", JR.send(miniTiledLayer, "jm_getColumns_0")), "jm_append_1", " != "), "jm_appendint_1", JR.send(JR.send(this, "jm_getGeographicMapCellPositionFactory_0"), "jm_getColumns_0")))
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"))
            JR.throw(Exception.jnew_1(error))
        }
        if (JR.send(miniTiledLayer, "jm_getRows_0") != JR.send(JR.send(this, "jm_getGeographicMapCellPositionFactory_0"), "jm_getRows_0")) {
            error <- "RaceTrackMap has incorrect Mini Map rows"
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"))
            JR.throw(Exception.jnew_1(error))
        }
    invisible(this)
}
BaseRaceTrackGeographicMap.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(BaseRaceTrackGeographicMap.jclass); BaseRaceTrackGeographicMap.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

BaseRaceTrackGeographicMap.jvm_getRaceTrackInfo_0 <- function(this) {
        return(this$raceTrackInfo)
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_getRaceTrackInfo_0", BaseRaceTrackGeographicMap.jvm_getRaceTrackInfo_0)

BaseRaceTrackGeographicMap.jvm_setRaceTrackInfo_1 <- function(this, aRaceTrackInfo) {
        this$raceTrackInfo <- aRaceTrackInfo
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_setRaceTrackInfo_1", BaseRaceTrackGeographicMap.jvm_setRaceTrackInfo_1)

BaseRaceTrackGeographicMap.jvm_setMiniBasicGeographicMap_1 <- function(this, miniBasicGeographicMap) {
        this$miniGeographicMap <- miniBasicGeographicMap
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_setMiniBasicGeographicMap_1", BaseRaceTrackGeographicMap.jvm_setMiniBasicGeographicMap_1)

BaseRaceTrackGeographicMap.jvm_getMiniBasicGeographicMap_0 <- function(this) {
        return(this$miniGeographicMap)
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_getMiniBasicGeographicMap_0", BaseRaceTrackGeographicMap.jvm_getMiniBasicGeographicMap_0)

BaseRaceTrackGeographicMap.jvm_getRaceTrackData_0 <- function(this) {
        return(this$raceTrackData)
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_getRaceTrackData_0", BaseRaceTrackGeographicMap.jvm_getRaceTrackData_0)

BaseRaceTrackGeographicMap.jvm_setRaceTrackData_1 <- function(this, raceTrackData) {
        this$raceTrackData <- raceTrackData
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_setRaceTrackData_1", BaseRaceTrackGeographicMap.jvm_setRaceTrackData_1)

BaseRaceTrackGeographicMap.jvm_getId_0 <- function(this) {
        return(JR.sendSuper(BaseRaceTrackGeographicMap.jclass, this, "jm_getId_0"))
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_getId_0", BaseRaceTrackGeographicMap.jvm_getId_0)

BaseRaceTrackGeographicMap.jvm_getName_0 <- function(this) {
        return(JR.sendSuper(BaseRaceTrackGeographicMap.jclass, this, "jm_getName_0"))
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_getName_0", BaseRaceTrackGeographicMap.jvm_getName_0)

BaseRaceTrackGeographicMap.jvm_reset_0 <- function(this) {
        JR.sendSuper(BaseRaceTrackGeographicMap.jclass, this, "jm_reset_0")
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_reset_0", BaseRaceTrackGeographicMap.jvm_reset_0)

BaseRaceTrackGeographicMap.jvm_getAllBinaryTiledLayer_0 <- function(this) {
        return(JR.sendSuper(BaseRaceTrackGeographicMap.jclass, this, "jm_getAllBinaryTiledLayer_0"))
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_getAllBinaryTiledLayer_0", BaseRaceTrackGeographicMap.jvm_getAllBinaryTiledLayer_0)

BaseRaceTrackGeographicMap.jvm_getCellTypeFromMapCellTypeInt_1 <- function(this, cellTypeId) {
        return(JR.sendSuper(BaseRaceTrackGeographicMap.jclass, this, "jm_getCellTypeFromMapCellTypeInt_1", cellTypeId))
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_getCellTypeFromMapCellTypeInt_1", BaseRaceTrackGeographicMap.jvm_getCellTypeFromMapCellTypeInt_1)

BaseRaceTrackGeographicMap.jvm_getCellTypeAt_1 <- function(this, cellPosition) {
        return(JR.sendSuper(BaseRaceTrackGeographicMap.jclass, this, "jm_getCellTypeAt_1", cellPosition))
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_getCellTypeAt_1", BaseRaceTrackGeographicMap.jvm_getCellTypeAt_1)

BaseRaceTrackGeographicMap.jvm_getForegroundBasicColor_0 <- function(this) {
        return(JR.sendSuper(BaseRaceTrackGeographicMap.jclass, this, "jm_getForegroundBasicColor_0"))
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_getForegroundBasicColor_0", BaseRaceTrackGeographicMap.jvm_getForegroundBasicColor_0)

BaseRaceTrackGeographicMap.jvm_getBackgroundBasicColor_0 <- function(this) {
        return(JR.sendSuper(BaseRaceTrackGeographicMap.jclass, this, "jm_getBackgroundBasicColor_0"))
}
JR.defineMethod(BaseRaceTrackGeographicMap.jclass, "jm_getBackgroundBasicColor_0", BaseRaceTrackGeographicMap.jvm_getBackgroundBasicColor_0)



