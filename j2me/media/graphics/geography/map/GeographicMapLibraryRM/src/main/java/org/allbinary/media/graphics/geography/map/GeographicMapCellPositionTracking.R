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

GeographicMapCellPositionTracking.jclass <- JR.newClass("GeographicMapCellPositionTracking", function() JObject.jclass, function() list(),
    list(currentGeographicMapCellPosition = NULL, previousGeographicMapCellPosition = NULL, newGeographicMapCellPosition = NULL, currentCellType = NULL), FALSE)
GeographicMapCellPositionTracking.jclinitDone <- FALSE
GeographicMapCellPositionTracking.jclinit <- function() {
    if (!GeographicMapCellPositionTracking.jclinitDone) {
        GeographicMapCellPositionTracking.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeographicMapCellPositionTracking.jfields <- function(this) {
    this$currentGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    this$previousGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    this$newGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    this$currentCellType <- GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE()
    invisible(NULL)
}

GeographicMapCellPositionTracking.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeographicMapCellPositionTracking.jfields(this)
    invisible(this)
}
GeographicMapCellPositionTracking.jnew_0 <- function() { this <- JR.newObject(GeographicMapCellPositionTracking.jclass); GeographicMapCellPositionTracking.jinit_0(this); this }

GeographicMapCellPositionTracking.jvm_getCurrentOverCellType_1 <- function(this, geographicMap) {
        geographicMapCellPosition <- this$currentGeographicMapCellPosition
        if (!JR.same(geographicMapCellPosition, this$previousGeographicMapCellPosition)) {
            this$currentCellType <- JR.send(geographicMap, "jm_getCellTypeAt_1", geographicMapCellPosition)
        }
        return(this$currentCellType)
}
JR.defineMethod(GeographicMapCellPositionTracking.jclass, "jm_getCurrentOverCellType_1", GeographicMapCellPositionTracking.jvm_getCurrentOverCellType_1)

GeographicMapCellPositionTracking.jvm_updateStart_2 <- function(this, gameCanvasInterface, layer) {
        if (!JR.same(gameCanvasInterface, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            geographicMapCompositeInterface <- JR.send(gameCanvasInterface, "jm_getLayerManager_0")
            geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
            this$newGeographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXY_2", JR.i32(JR.send(layer, "jm_getXP_0") + JR.send(layer, "jm_getHalfWidth_0")), JR.i32(JR.send(layer, "jm_getYP_0") + JR.send(layer, "jm_getHalfHeight_0")))
            if (!JR.same(this$newGeographicMapCellPosition, this$currentGeographicMapCellPosition)) {
                this$currentGeographicMapCellPosition <- this$newGeographicMapCellPosition
                return(TRUE)
            }
        }
        return(FALSE)
}
JR.defineMethod(GeographicMapCellPositionTracking.jclass, "jm_updateStart_2", GeographicMapCellPositionTracking.jvm_updateStart_2)

GeographicMapCellPositionTracking.jvm_updateEnd_0 <- function(this) {
        if (!JR.same(this$currentGeographicMapCellPosition, this$previousGeographicMapCellPosition)) {
            this$previousGeographicMapCellPosition <- this$currentGeographicMapCellPosition
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(GeographicMapCellPositionTracking.jclass, "jm_updateEnd_0", GeographicMapCellPositionTracking.jvm_updateEnd_0)

GeographicMapCellPositionTracking.jvm_getPreviousGeographicMapCellPosition_0 <- function(this) {
        return(this$previousGeographicMapCellPosition)
}
JR.defineMethod(GeographicMapCellPositionTracking.jclass, "jm_getPreviousGeographicMapCellPosition_0", GeographicMapCellPositionTracking.jvm_getPreviousGeographicMapCellPosition_0)

GeographicMapCellPositionTracking.jvm_getCurrentGeographicMapCellPosition_0 <- function(this) {
        return(this$currentGeographicMapCellPosition)
}
JR.defineMethod(GeographicMapCellPositionTracking.jclass, "jm_getCurrentGeographicMapCellPosition_0", GeographicMapCellPositionTracking.jvm_getCurrentGeographicMapCellPosition_0)



