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

CellPositionsUtil.jclass <- JR.newClass("CellPositionsUtil", function() JObject.jclass, function() list(),
    list(reusableSingleThreadedSurroundingList = NULL, surroundArray = NULL), FALSE)
CellPositionsUtil.jcell_instance <- NULL
CellPositionsUtil.jclinitDone <- FALSE
CellPositionsUtil.jclinit <- function() {
    if (!CellPositionsUtil.jclinitDone) {
        CellPositionsUtil.jclinitDone <<- TRUE
        CellPositionsUtil.jcell_instance <<- CellPositionsUtil.jnew_0()
    }
    invisible(NULL)
}
CellPositionsUtil.jstatic_instance <- function() { CellPositionsUtil.jclinit(); CellPositionsUtil.jcell_instance }
CellPositionsUtil.jsetstatic_instance <- function(jvalue) { CellPositionsUtil.jclinit(); CellPositionsUtil.jcell_instance <<- jvalue; invisible(jvalue) }

CellPositionsUtil.jfields <- function(this) {
    this$reusableSingleThreadedSurroundingList <- BasicArrayListS.jnew_1(8)
    this$surroundArray <- JR.arrayOf(list(), JR.arrayOf(numeric(0), JR.i32(-1), JR.i32(-1)), JR.arrayOf(numeric(0), 0, JR.i32(-1)), JR.arrayOf(numeric(0), 1, JR.i32(-1)), JR.arrayOf(numeric(0), JR.i32(-1), 1), JR.arrayOf(numeric(0), 0, 1), JR.arrayOf(numeric(0), 1, 1), JR.arrayOf(numeric(0), 1, 0), JR.arrayOf(numeric(0), JR.i32(-1), 0))
    invisible(NULL)
}
CellPositionsUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CellPositionsUtil.jfields(this)
    invisible(this)
}
CellPositionsUtil.jnew_0 <- function() { this <- JR.newObject(CellPositionsUtil.jclass); CellPositionsUtil.jinit_0(this); this }

CellPositionsUtil.jm_getInstance_0 <- function() {
        return(CellPositionsUtil.jstatic_instance())
}

CellPositionsUtil.jvm_getAll_5 <- function(this, geographicMapInterface, topRightGeographicMapCellPosition, columns, rows, reusableList) {
        JR.send(reusableList, "jm_clear_0")
        geographicMapCellPositionFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        lastColumn <- JR.i32(JR.send(topRightGeographicMapCellPosition, "jm_getColumn_0") + columns)
        lastRow <- JR.i32(JR.send(topRightGeographicMapCellPosition, "jm_getRow_0") + rows)
        if ((columns > 1 && lastColumn > JR.send(JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getColumns_0")) || (rows > 1 && lastRow > JR.send(JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getRows_0"))) {
            return(reusableList)
        }
        {
            rowIndex <- 0
            while (rowIndex < rows) {
            {
                columnIndex <- 0
                while (columnIndex < columns) {
                geographicMapCellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", JR.i32(JR.send(topRightGeographicMapCellPosition, "jm_getColumn_0") + columnIndex), JR.i32(JR.send(topRightGeographicMapCellPosition, "jm_getRow_0") + rowIndex))
                JR.send(reusableList, "jm_add_1", geographicMapCellPosition)
                    columnIndex <- JR.i32(columnIndex + 1)
                }
            }
                rowIndex <- JR.i32(rowIndex + 1)
            }
        }
        return(reusableList)
}
JR.defineMethod(CellPositionsUtil.jclass, "jm_getAll_5", CellPositionsUtil.jvm_getAll_5)

CellPositionsUtil.jvm_getAllSurrounding_3 <- function(this, geographicMapInterface, occupyList, reusableList) {
        JR.send(reusableList, "jm_clear_0")
        {
            index <- JR.i32(JR.send(occupyList, "jm_size_0") - 1)
            while (index >= 0) {
            layerGeographicMapCellPosition <- JR.send(occupyList, "jm_get_1", index)
            surroundingGeographicMapCellPositionList <- JR.send(this, "jm_getAllSurroundingAt_3", geographicMapInterface, layerGeographicMapCellPosition, this$reusableSingleThreadedSurroundingList)
            {
                index2 <- JR.i32(JR.send(surroundingGeographicMapCellPositionList, "jm_size_0") - 1)
                while (index2 >= 0) {
                geographicMapCellPosition <- JR.send(surroundingGeographicMapCellPositionList, "jm_get_1", index2)
                if (!JR.send(reusableList, "jm_contains_1", geographicMapCellPosition) && !JR.send(occupyList, "jm_contains_1", geographicMapCellPosition)) {
                    JR.send(reusableList, "jm_add_1", geographicMapCellPosition)
                }
                    index2 <- JR.i32(index2 - 1)
                }
            }
                index <- JR.i32(index - 1)
            }
        }
        return(reusableList)
}
JR.defineMethod(CellPositionsUtil.jclass, "jm_getAllSurrounding_3", CellPositionsUtil.jvm_getAllSurrounding_3)

CellPositionsUtil.jvm_getAllSurroundingAt_3 <- function(this, geographicMapInterface, layerGeographicMapCellPosition, reusableSurroundingList) {
        JR.send(reusableSurroundingList, "jm_clear_0")
        geographicMapCellPositionFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        tiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        row <- 0
        column <- 0
        {
            index <- 0
            while (index < 8) {
            column <- JR.i32(JR.send(layerGeographicMapCellPosition, "jm_getColumn_0") + JR.aget(JR.aget(this$surroundArray, index), 0))
            row <- JR.i32(JR.send(layerGeographicMapCellPosition, "jm_getRow_0") + JR.aget(JR.aget(this$surroundArray, index), 1))
            if (JR.send(tiledLayer, "jm_isOnTileLayer_2", column, row)) {
                geographicMapCellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", column, row)
                JR.send(reusableSurroundingList, "jm_add_1", geographicMapCellPosition)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(reusableSurroundingList)
}
JR.defineMethod(CellPositionsUtil.jclass, "jm_getAllSurroundingAt_3", CellPositionsUtil.jvm_getAllSurroundingAt_3)



