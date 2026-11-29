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
# package org.allbinary.game.layer.geographic.map

LayerPartialCellPositionsUtil.jclass <- JR.newClass("LayerPartialCellPositionsUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
LayerPartialCellPositionsUtil.jcell_instance <- NULL
LayerPartialCellPositionsUtil.jclinitDone <- FALSE
LayerPartialCellPositionsUtil.jclinit <- function() {
    if (!LayerPartialCellPositionsUtil.jclinitDone) {
        LayerPartialCellPositionsUtil.jclinitDone <<- TRUE
        LayerPartialCellPositionsUtil.jcell_instance <<- LayerPartialCellPositionsUtil.jnew_0()
    }
    invisible(NULL)
}
LayerPartialCellPositionsUtil.jstatic_instance <- function() { LayerPartialCellPositionsUtil.jclinit(); LayerPartialCellPositionsUtil.jcell_instance }
LayerPartialCellPositionsUtil.jsetstatic_instance <- function(jvalue) { LayerPartialCellPositionsUtil.jclinit(); LayerPartialCellPositionsUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LayerPartialCellPositionsUtil.jfields <- function(this) {
    invisible(NULL)
}
LayerPartialCellPositionsUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LayerPartialCellPositionsUtil.jfields(this)
    invisible(this)
}
LayerPartialCellPositionsUtil.jnew_0 <- function() { this <- JR.newObject(LayerPartialCellPositionsUtil.jclass); LayerPartialCellPositionsUtil.jinit_0(this); this }

LayerPartialCellPositionsUtil.jvm_getAll_3 <- function(this, geographicMapInterface, layerInterface, reusableList) {
        JR.send(reusableList, "jm_clear_0")
        topLeftGeographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXYNoThrow_2", JR.send(layerInterface, "jm_getXP_0"), JR.send(layerInterface, "jm_getYP_0"))
        topRightGeographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXYNoThrow_2", JR.i32(JR.send(layerInterface, "jm_getXP_0") + JR.send(layerInterface, "jm_getWidth_0")), JR.send(layerInterface, "jm_getYP_0"))
        bottomLeftGeographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXYNoThrow_2", JR.send(layerInterface, "jm_getXP_0"), JR.i32(JR.send(layerInterface, "jm_getYP_0") + JR.send(layerInterface, "jm_getHeight_0")))
        bottomRightGeographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXYNoThrow_2", JR.i32(JR.send(layerInterface, "jm_getXP_0") + JR.send(layerInterface, "jm_getWidth_0")), JR.i32(JR.send(layerInterface, "jm_getYP_0") + JR.send(layerInterface, "jm_getHeight_0")))
        if (!JR.same(topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            JR.send(reusableList, "jm_add_1", topLeftGeographicMapCellPosition)
        }
        if (!JR.same(topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.same(topLeftGeographicMapCellPosition, topRightGeographicMapCellPosition)) {
            JR.send(reusableList, "jm_add_1", topRightGeographicMapCellPosition)
        }
        if (!JR.same(bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.send(reusableList, "jm_contains_1", bottomLeftGeographicMapCellPosition)) {
            JR.send(reusableList, "jm_add_1", bottomLeftGeographicMapCellPosition)
        }
        if (!JR.same(bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.send(reusableList, "jm_contains_1", bottomRightGeographicMapCellPosition)) {
            JR.send(reusableList, "jm_add_1", bottomRightGeographicMapCellPosition)
        }
        return(reusableList)
}
JR.defineMethod(LayerPartialCellPositionsUtil.jclass, "jm_getAll_3", LayerPartialCellPositionsUtil.jvm_getAll_3)

LayerPartialCellPositionsUtil.jvm_getAllDXY_5 <- function(this, geographicMapInterface, layerInterface, dx, dy, reusableList) {
        JR.send(reusableList, "jm_clear_0")
        topLeftGeographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXYNoThrow_2", JR.i32(JR.send(layerInterface, "jm_getXP_0") + dx), JR.i32(JR.send(layerInterface, "jm_getYP_0") + dy))
        topRightGeographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXYNoThrow_2", JR.i32(JR.i32(JR.send(layerInterface, "jm_getXP_0") + JR.send(layerInterface, "jm_getWidth_0")) + dx), JR.i32(JR.send(layerInterface, "jm_getYP_0") + dy))
        bottomLeftGeographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXYNoThrow_2", JR.i32(JR.send(layerInterface, "jm_getXP_0") + dx), JR.i32(JR.i32(JR.send(layerInterface, "jm_getYP_0") + JR.send(layerInterface, "jm_getHeight_0")) + dy))
        bottomRightGeographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXYNoThrow_2", JR.i32(JR.i32(JR.send(layerInterface, "jm_getXP_0") + JR.send(layerInterface, "jm_getWidth_0")) + dx), JR.i32(JR.i32(JR.send(layerInterface, "jm_getYP_0") + JR.send(layerInterface, "jm_getHeight_0")) + dy))
        if (!JR.same(topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            JR.send(reusableList, "jm_add_1", topLeftGeographicMapCellPosition)
        }
        if (!JR.same(topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.same(topLeftGeographicMapCellPosition, topRightGeographicMapCellPosition)) {
            JR.send(reusableList, "jm_add_1", topRightGeographicMapCellPosition)
        }
        if (!JR.same(bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.send(reusableList, "jm_contains_1", bottomLeftGeographicMapCellPosition)) {
            JR.send(reusableList, "jm_add_1", bottomLeftGeographicMapCellPosition)
        }
        if (!JR.same(bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) && !JR.send(reusableList, "jm_contains_1", bottomRightGeographicMapCellPosition)) {
            JR.send(reusableList, "jm_add_1", bottomRightGeographicMapCellPosition)
        }
        return(reusableList)
}
JR.defineMethod(LayerPartialCellPositionsUtil.jclass, "jm_getAllDXY_5", LayerPartialCellPositionsUtil.jvm_getAllDXY_5)

LayerPartialCellPositionsUtil.jm_getInstance_0 <- function() {
        return(LayerPartialCellPositionsUtil.jstatic_instance())
}



