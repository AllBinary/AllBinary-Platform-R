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

LayerCoveringCellPositionsUtil.jclass <- JR.newClass("LayerCoveringCellPositionsUtil", function() JObject.jclass, function() list(),
    list(cellPositionsUtil = NULL), FALSE)
LayerCoveringCellPositionsUtil.jcell_instance <- NULL
LayerCoveringCellPositionsUtil.jclinitDone <- FALSE
LayerCoveringCellPositionsUtil.jclinit <- function() {
    if (!LayerCoveringCellPositionsUtil.jclinitDone) {
        LayerCoveringCellPositionsUtil.jclinitDone <<- TRUE
        LayerCoveringCellPositionsUtil.jcell_instance <<- LayerCoveringCellPositionsUtil.jnew_0()
    }
    invisible(NULL)
}
LayerCoveringCellPositionsUtil.jstatic_instance <- function() { LayerCoveringCellPositionsUtil.jclinit(); LayerCoveringCellPositionsUtil.jcell_instance }
LayerCoveringCellPositionsUtil.jsetstatic_instance <- function(jvalue) { LayerCoveringCellPositionsUtil.jclinit(); LayerCoveringCellPositionsUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LayerCoveringCellPositionsUtil.jfields <- function(this) {
    this$cellPositionsUtil <- CellPositionsUtil.jm_getInstance_0()
    invisible(NULL)
}
LayerCoveringCellPositionsUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LayerCoveringCellPositionsUtil.jfields(this)
    invisible(this)
}
LayerCoveringCellPositionsUtil.jnew_0 <- function() { this <- JR.newObject(LayerCoveringCellPositionsUtil.jclass); LayerCoveringCellPositionsUtil.jinit_0(this); this }

LayerCoveringCellPositionsUtil.jm_getInstance_0 <- function() {
        return(LayerCoveringCellPositionsUtil.jstatic_instance())
}

LayerCoveringCellPositionsUtil.jvm_getAllXY_5 <- function(this, geographicMapInterface, layerInterface, x, y, reusableList) {
        topLeftGeographicMapCellPosition <- JR.send(geographicMapInterface, "jm_getCellPositionAtXY_2", x, y)
        return(JR.send(this, "jm_getAll_4", geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList))
}
JR.defineMethod(LayerCoveringCellPositionsUtil.jclass, "jm_getAllXY_5", LayerCoveringCellPositionsUtil.jvm_getAllXY_5)

LayerCoveringCellPositionsUtil.jvm_getAll_4 <- function(this, geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList) {
        JR.send(reusableList, "jm_clear_0")
        columns <- JR.idiv(JR.send(layerInterface, "jm_getWidth_0"), JR.send(JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getCellWidth_0"))
        rows <- JR.idiv(JR.send(layerInterface, "jm_getHeight_0"), JR.send(JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getCellHeight_0"))
        if (columns == 0) {
            columns <- 1
        }
        if (rows == 0) {
            rows <- 1
        }
        return(JR.send(this$cellPositionsUtil, "jm_getAll_5", geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList))
}
JR.defineMethod(LayerCoveringCellPositionsUtil.jclass, "jm_getAll_4", LayerCoveringCellPositionsUtil.jvm_getAll_4)



