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
# package org.allbinary.media.graphics.geography.map.racetrack

CustomMapGenerator.jclass <- JR.newClass("CustomMapGenerator", function() CustomMapGeneratorBase.jclass, function() list(),
    list(customMapArray = NULL, raceTrackGeographicMap = NULL, geographicMapCellTypeFactory = NULL, dropCellPositionHistory = NULL), FALSE)
CustomMapGenerator.jclinitDone <- FALSE
CustomMapGenerator.jclinit <- function() {
    if (!CustomMapGenerator.jclinitDone) {
        CustomMapGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomMapGenerator.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$dropCellPositionHistory <- DropCellPositionHistory.jm_getInstance_0()
    invisible(NULL)
}

CustomMapGenerator.jinit_1 <- function(this, raceTrackGeographicMap) {
    CustomMapGeneratorBase.jinit_0(this)
    CustomMapGenerator.jfields(this)
        this$raceTrackGeographicMap <- raceTrackGeographicMap
        this$geographicMapCellTypeFactory <- JR.send(this$raceTrackGeographicMap, "jm_getGeographicMapCellTypeFactory_0")
        mapArray <- JR.send(JR.send(raceTrackGeographicMap, "jm_getRaceTrackData_0"), "jm_getMapArray_0")
        size2 <- JR.alength(JR.aget(mapArray, 0))
        this$customMapArray <- JR.newArray(0, JR.alength(mapArray), size2)
        if (JR.alength(mapArray) != JR.alength(this$customMapArray) || JR.alength(JR.aget(mapArray, 0)) != JR.alength(JR.aget(this$customMapArray, 0))) {
            JR.throw(Exception.jnew_1("Array Incorrect"))
        }
    invisible(this)
}
CustomMapGenerator.jnew_1 <- function(jp1) { this <- JR.newObject(CustomMapGenerator.jclass); CustomMapGenerator.jinit_1(this, jp1); this }

CustomMapGenerator.jvm_copyMapIntoCustomMap_0 <- function(this) {
        mapArray <- JR.send(JR.send(this$raceTrackGeographicMap, "jm_getRaceTrackData_0"), "jm_getMapArray_0")
        startIndex2 <- JR.i32(JR.alength(JR.aget(mapArray, 0)) - 1)
        {
            index <- JR.i32(JR.alength(mapArray) - 1)
            while (index >= 0) {
            {
                index2 <- startIndex2
                while (index2 >= 0) {
                JR.aset(JR.aget(this$customMapArray, index), index2, JR.send(this, "jm_getCustomType_3", index2, index, JR.aget(JR.aget(mapArray, index), index2)))
                    index2 <- JR.i32(index2 - 1)
                }
            }
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(CustomMapGenerator.jclass, "jm_copyMapIntoCustomMap_0", CustomMapGenerator.jvm_copyMapIntoCustomMap_0)

CustomMapGenerator.jvm_getCustomType_3 <- function(this, column, row, currentType) {
        emptyType <- JR.send(this$geographicMapCellTypeFactory, "jm_getEmptyType_0")
        geographicMapCellPositionFactory <- JR.send(this$raceTrackGeographicMap, "jm_getGeographicMapCellPositionFactory_0")
        cellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", column, row)
        if (JR.send(this$dropCellPositionHistory, "jm_isCellPositionWithDrop_1", cellPosition)) {
            layer <- JR.send(this$dropCellPositionHistory, "jm_getLayerInterface_1", cellPosition)
            if (JR.same(layer, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())) {
                return(emptyType)
            }
            rtsLayer <- layer
            if (!(JR.send(rtsLayer, "jm_getType_0") == WaypointLayer.jm_getStaticType_0())) {
                return(emptyType)
            }
        }
        return(currentType)
}
JR.defineMethod(CustomMapGenerator.jclass, "jm_getCustomType_3", CustomMapGenerator.jvm_getCustomType_3)

CustomMapGenerator.jvm_getCustomMapArray_0 <- function(this) {
        return(this$customMapArray)
}
JR.defineMethod(CustomMapGenerator.jclass, "jm_getCustomMapArray_0", CustomMapGenerator.jvm_getCustomMapArray_0)



