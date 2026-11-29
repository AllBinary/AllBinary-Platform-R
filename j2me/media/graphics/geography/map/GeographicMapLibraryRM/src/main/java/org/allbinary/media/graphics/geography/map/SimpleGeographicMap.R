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
# package org.allbinary.media.graphics.geography.map

SimpleGeographicMap.jclass <- JR.newClass("SimpleGeographicMap", function() JObject.jclass, function() list(),
    list(commonStrings = NULL, id = NULL, name = NULL, cellTypeIdToGeographicMapCellType = NULL, tiledLayer = NULL, foregroundBasicColor = NULL, backgroundBasicColor = NULL, geographicMapCellTypeFactory = NULL), FALSE)
SimpleGeographicMap.jclinitDone <- FALSE
SimpleGeographicMap.jclinit <- function() {
    if (!SimpleGeographicMap.jclinitDone) {
        SimpleGeographicMap.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimpleGeographicMap.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$foregroundBasicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "NULL_COLOR")
    this$backgroundBasicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "NULL_COLOR")
    this$geographicMapCellTypeFactory <- GeographicMapCellTypeFactory.jm_getInstance_0()
    invisible(NULL)
}

SimpleGeographicMap.jinit_6 <- function(this, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor) {
    JObject.jinit_0(this)
    SimpleGeographicMap.jfields(this)
        this$id <- id
        this$name <- name
        this$cellTypeIdToGeographicMapCellType <- cellTypeIdToGeographicMapCellType
        this$tiledLayer <- tiledLayer
        JR.send(this, "jm_setBackgroundBasicColor_1", backgroundBasicColor)
        JR.send(this, "jm_setForegroundBasicColor_1", foregroundBasicColor)
    invisible(this)
}
SimpleGeographicMap.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(SimpleGeographicMap.jclass); SimpleGeographicMap.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

SimpleGeographicMap.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(SimpleGeographicMap.jclass, "jm_getId_0", SimpleGeographicMap.jvm_getId_0)

SimpleGeographicMap.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(SimpleGeographicMap.jclass, "jm_getName_0", SimpleGeographicMap.jvm_getName_0)

SimpleGeographicMap.jvm_reset_0 <- function(this) {
}
JR.defineMethod(SimpleGeographicMap.jclass, "jm_reset_0", SimpleGeographicMap.jvm_reset_0)

SimpleGeographicMap.jvm_getAllBinaryTiledLayer_0 <- function(this) {
        return(this$tiledLayer)
}
JR.defineMethod(SimpleGeographicMap.jclass, "jm_getAllBinaryTiledLayer_0", SimpleGeographicMap.jvm_getAllBinaryTiledLayer_0)

SimpleGeographicMap.jvm_getCellTypeAt_1 <- function(this, cellPosition) {
        i_column <- JR.send(cellPosition, "jm_getColumn_0")
        i_row <- JR.send(cellPosition, "jm_getRow_0")
        cellTypeId <- JR.send(this$tiledLayer, "jm_getCell_2", i_column, i_row)
        if (cellTypeId < 0) {
            cellTypeId <- JR.send(this$tiledLayer, "jm_getAnimatedTile_1", cellTypeId)
        }
        return(JR.send(this$geographicMapCellTypeFactory, "jm_get_1", JR.aget(this$cellTypeIdToGeographicMapCellType, cellTypeId)))
}
JR.defineMethod(SimpleGeographicMap.jclass, "jm_getCellTypeAt_1", SimpleGeographicMap.jvm_getCellTypeAt_1)

SimpleGeographicMap.jvm_getCellTypeFromMapCellTypeInt_1 <- function(this, cellTypeId) {
        return(JR.aget(this$cellTypeIdToGeographicMapCellType, cellTypeId))
}
JR.defineMethod(SimpleGeographicMap.jclass, "jm_getCellTypeFromMapCellTypeInt_1", SimpleGeographicMap.jvm_getCellTypeFromMapCellTypeInt_1)

SimpleGeographicMap.jvm_getForegroundBasicColor_0 <- function(this) {
        return(this$foregroundBasicColor)
}
JR.defineMethod(SimpleGeographicMap.jclass, "jm_getForegroundBasicColor_0", SimpleGeographicMap.jvm_getForegroundBasicColor_0)

SimpleGeographicMap.jvm_setForegroundBasicColor_1 <- function(this, foregroundBasicColor) {
        this$foregroundBasicColor <- foregroundBasicColor
}
JR.defineMethod(SimpleGeographicMap.jclass, "jm_setForegroundBasicColor_1", SimpleGeographicMap.jvm_setForegroundBasicColor_1)

SimpleGeographicMap.jvm_getBackgroundBasicColor_0 <- function(this) {
        return(this$backgroundBasicColor)
}
JR.defineMethod(SimpleGeographicMap.jclass, "jm_getBackgroundBasicColor_0", SimpleGeographicMap.jvm_getBackgroundBasicColor_0)

SimpleGeographicMap.jvm_setBackgroundBasicColor_1 <- function(this, backgroundBasicColor) {
        this$backgroundBasicColor <- backgroundBasicColor
}
JR.defineMethod(SimpleGeographicMap.jclass, "jm_setBackgroundBasicColor_1", SimpleGeographicMap.jvm_setBackgroundBasicColor_1)



