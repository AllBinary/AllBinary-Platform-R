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

RaceTrackData.jclass <- JR.newClass("RaceTrackData", function() JObject.jclass, function() list(),
    list(tileSetImage = NULL, miniTileSetImage = NULL, cellWidth = 0, cellHeight = 0, miniCellWidth = 0, miniCellHeight = 0, mapArray = NULL, cellTypeIdToGeographicMapCellTypeArray = NULL, NO_OVER_PASSES_ARRAY = NULL, overPassGeographicMapCellPositionArray = NULL, id = NULL), FALSE)
RaceTrackData.jclinitDone <- FALSE
RaceTrackData.jclinit <- function() {
    if (!RaceTrackData.jclinitDone) {
        RaceTrackData.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RaceTrackData.jfields <- function(this) {
    this$tileSetImage <- NullImage.jstatic_NULL_IMAGE()
    this$miniTileSetImage <- NullImage.jstatic_NULL_IMAGE()
    this$cellWidth <- 0
    this$cellHeight <- 0
    this$miniCellWidth <- 0
    this$miniCellHeight <- 0
    this$mapArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY_ARRAY")
    this$cellTypeIdToGeographicMapCellTypeArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY")
    this$NO_OVER_PASSES_ARRAY <- JR.newArray(NULL, 0)
    this$overPassGeographicMapCellPositionArray <- this$NO_OVER_PASSES_ARRAY
    invisible(NULL)
    invisible(NULL)
}

RaceTrackData.jinit_7 <- function(this, id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray) {
    JObject.jinit_0(this)
    RaceTrackData.jfields(this)
        this$id <- id
        this$cellWidth <- cellWidth
        this$cellHeight <- cellHeight
        this$miniCellWidth <- miniCellWidth
        this$miniCellHeight <- miniCellHeight
        this$mapArray <- mapArray
        this$cellTypeIdToGeographicMapCellTypeArray <- cellTypeIdToGeographicMapCellTypeArray
    invisible(this)
}
RaceTrackData.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(RaceTrackData.jclass); RaceTrackData.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

RaceTrackData.jvm_setMapArray_1 <- function(this, mapArray) {
        this$mapArray <- mapArray
}
JR.defineMethod(RaceTrackData.jclass, "jm_setMapArray_1", RaceTrackData.jvm_setMapArray_1)

RaceTrackData.jvm_getMapArray_0 <- function(this) {
        return(this$mapArray)
}
JR.defineMethod(RaceTrackData.jclass, "jm_getMapArray_0", RaceTrackData.jvm_getMapArray_0)

RaceTrackData.jvm_setCellTypeIdToGeographicMapCellTypeArray_1 <- function(this, cellTypeIdToGeographicMapCellTypeArray) {
        this$cellTypeIdToGeographicMapCellTypeArray <- cellTypeIdToGeographicMapCellTypeArray
}
JR.defineMethod(RaceTrackData.jclass, "jm_setCellTypeIdToGeographicMapCellTypeArray_1", RaceTrackData.jvm_setCellTypeIdToGeographicMapCellTypeArray_1)

RaceTrackData.jvm_getCellTypeIdToGeographicMapCellTypeArray_0 <- function(this) {
        return(this$cellTypeIdToGeographicMapCellTypeArray)
}
JR.defineMethod(RaceTrackData.jclass, "jm_getCellTypeIdToGeographicMapCellTypeArray_0", RaceTrackData.jvm_getCellTypeIdToGeographicMapCellTypeArray_0)

RaceTrackData.jvm_setCellWidth_1 <- function(this, cellWidth) {
        this$cellWidth <- cellWidth
}
JR.defineMethod(RaceTrackData.jclass, "jm_setCellWidth_1", RaceTrackData.jvm_setCellWidth_1)

RaceTrackData.jvm_getCellWidth_0 <- function(this) {
        return(this$cellWidth)
}
JR.defineMethod(RaceTrackData.jclass, "jm_getCellWidth_0", RaceTrackData.jvm_getCellWidth_0)

RaceTrackData.jvm_setCellHeight_1 <- function(this, cellHeight) {
        this$cellHeight <- cellHeight
}
JR.defineMethod(RaceTrackData.jclass, "jm_setCellHeight_1", RaceTrackData.jvm_setCellHeight_1)

RaceTrackData.jvm_getCellHeight_0 <- function(this) {
        return(this$cellHeight)
}
JR.defineMethod(RaceTrackData.jclass, "jm_getCellHeight_0", RaceTrackData.jvm_getCellHeight_0)

RaceTrackData.jvm_getOverPassGeographicMapCellPositionArray_0 <- function(this) {
        return(this$overPassGeographicMapCellPositionArray)
}
JR.defineMethod(RaceTrackData.jclass, "jm_getOverPassGeographicMapCellPositionArray_0", RaceTrackData.jvm_getOverPassGeographicMapCellPositionArray_0)

RaceTrackData.jvm_setOverPassGeographicMapCellPositionArray_1 <- function(this, overPassGeographicMapCellPositionArray) {
        this$overPassGeographicMapCellPositionArray <- overPassGeographicMapCellPositionArray
}
JR.defineMethod(RaceTrackData.jclass, "jm_setOverPassGeographicMapCellPositionArray_1", RaceTrackData.jvm_setOverPassGeographicMapCellPositionArray_1)

RaceTrackData.jvm_getTileSetImage_0 <- function(this) {
        return(this$tileSetImage)
}
JR.defineMethod(RaceTrackData.jclass, "jm_getTileSetImage_0", RaceTrackData.jvm_getTileSetImage_0)

RaceTrackData.jvm_setTileSetImage_1 <- function(this, tileSetImage) {
        this$tileSetImage <- tileSetImage
}
JR.defineMethod(RaceTrackData.jclass, "jm_setTileSetImage_1", RaceTrackData.jvm_setTileSetImage_1)

RaceTrackData.jvm_getMiniTileSetImage_0 <- function(this) {
        return(this$miniTileSetImage)
}
JR.defineMethod(RaceTrackData.jclass, "jm_getMiniTileSetImage_0", RaceTrackData.jvm_getMiniTileSetImage_0)

RaceTrackData.jvm_setMiniTileSetImage_1 <- function(this, miniTileSetImage) {
        this$miniTileSetImage <- miniTileSetImage
}
JR.defineMethod(RaceTrackData.jclass, "jm_setMiniTileSetImage_1", RaceTrackData.jvm_setMiniTileSetImage_1)

RaceTrackData.jvm_getMiniCellWidth_0 <- function(this) {
        return(this$miniCellWidth)
}
JR.defineMethod(RaceTrackData.jclass, "jm_getMiniCellWidth_0", RaceTrackData.jvm_getMiniCellWidth_0)

RaceTrackData.jvm_setMiniCellWidth_1 <- function(this, miniCellWidth) {
        this$miniCellWidth <- miniCellWidth
}
JR.defineMethod(RaceTrackData.jclass, "jm_setMiniCellWidth_1", RaceTrackData.jvm_setMiniCellWidth_1)

RaceTrackData.jvm_getMiniCellHeight_0 <- function(this) {
        return(this$miniCellHeight)
}
JR.defineMethod(RaceTrackData.jclass, "jm_getMiniCellHeight_0", RaceTrackData.jvm_getMiniCellHeight_0)

RaceTrackData.jvm_setMiniCellHeight_1 <- function(this, miniCellHeight) {
        this$miniCellHeight <- miniCellHeight
}
JR.defineMethod(RaceTrackData.jclass, "jm_setMiniCellHeight_1", RaceTrackData.jvm_setMiniCellHeight_1)

RaceTrackData.jvm_setId_1 <- function(this, id) {
        this$id <- id
}
JR.defineMethod(RaceTrackData.jclass, "jm_setId_1", RaceTrackData.jvm_setId_1)

RaceTrackData.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(RaceTrackData.jclass, "jm_getId_0", RaceTrackData.jvm_getId_0)



