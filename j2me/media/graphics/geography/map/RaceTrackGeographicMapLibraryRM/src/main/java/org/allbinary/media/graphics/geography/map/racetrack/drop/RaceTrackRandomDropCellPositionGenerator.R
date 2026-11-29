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
# package org.allbinary.media.graphics.geography.map.racetrack.drop

RaceTrackRandomDropCellPositionGenerator.jclass <- JR.newClass("RaceTrackRandomDropCellPositionGenerator", function() RaceTrackDropCellPositionGenerator.jclass, function() list(),
    list(myRandomFactory = NULL, cellsPerRowOrColumn = 0, totalCells = 0, rowArray = NULL, columnArray = NULL, cellWidth = 0, cellHeight = 0), FALSE)
RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON <- NULL
RaceTrackRandomDropCellPositionGenerator.jclinitDone <- FALSE
RaceTrackRandomDropCellPositionGenerator.jclinit <- function() {
    if (!RaceTrackRandomDropCellPositionGenerator.jclinitDone) {
        RaceTrackRandomDropCellPositionGenerator.jclinitDone <<- TRUE
        RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON <<- RaceTrackRandomDropCellPositionGenerator.jnew_0()
    }
    invisible(NULL)
}
RaceTrackRandomDropCellPositionGenerator.jstatic_SINGLETON <- function() { RaceTrackRandomDropCellPositionGenerator.jclinit(); RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON }
RaceTrackRandomDropCellPositionGenerator.jsetstatic_SINGLETON <- function(jvalue) { RaceTrackRandomDropCellPositionGenerator.jclinit(); RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

RaceTrackRandomDropCellPositionGenerator.jfields <- function(this) {
    this$myRandomFactory <- MyRandomFactory.jm_getInstance_0()
    this$cellsPerRowOrColumn <- 3
    this$totalCells <- JR.imul(this$cellsPerRowOrColumn, this$cellsPerRowOrColumn)
    this$rowArray <- JR.arrayOf(numeric(0), 0, 1, 2, 0, 1, 2, 0, 1, 2)
    this$columnArray <- JR.arrayOf(numeric(0), 0, 0, 0, 1, 1, 1, 2, 2, 2)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RaceTrackRandomDropCellPositionGenerator.jinit_0 <- function(this) {
    RaceTrackDropCellPositionGenerator.jinit_0(this)
    RaceTrackRandomDropCellPositionGenerator.jfields(this)
    invisible(this)
}
RaceTrackRandomDropCellPositionGenerator.jnew_0 <- function() { this <- JR.newObject(RaceTrackRandomDropCellPositionGenerator.jclass); RaceTrackRandomDropCellPositionGenerator.jinit_0(this); this }

RaceTrackRandomDropCellPositionGenerator.jm_getInstance_0 <- function() {
        return(RaceTrackRandomDropCellPositionGenerator.jstatic_SINGLETON())
}

RaceTrackRandomDropCellPositionGenerator.jvm_update_2 <- function(this, allBinaryGameLayerManager, geographicMapInterface) {
        JR.sendSuper(RaceTrackRandomDropCellPositionGenerator.jclass, this, "jm_update_2", allBinaryGameLayerManager, geographicMapInterface)
        tiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        this$cellWidth <- JR.idiv(JR.send(tiledLayer, "jm_getCellWidth_0"), this$cellsPerRowOrColumn)
        this$cellHeight <- JR.idiv(JR.send(tiledLayer, "jm_getCellHeight_0"), this$cellsPerRowOrColumn)
}
JR.defineMethod(RaceTrackRandomDropCellPositionGenerator.jclass, "jm_update_2", RaceTrackRandomDropCellPositionGenerator.jvm_update_2)

RaceTrackRandomDropCellPositionGenerator.jvm_drop_2 <- function(this, allBinaryLayerManager, index) {
        geographicMapCellPosition <- JR.send(this$list, "jm_get_1", index)
        point <- JR.send(geographicMapCellPosition, "jm_getPoint_0")
        randomCell <- JR.send(this$myRandomFactory, "jm_getAbsoluteNextInt_1", this$totalCells)
        row <- JR.aget(this$rowArray, randomCell)
        column <- JR.aget(this$columnArray, randomCell)
        x <- JR.i32(JR.send(point, "jm_getX_0") + (JR.imul(row, this$cellWidth)))
        y <- JR.i32(JR.send(point, "jm_getY_0") + (JR.imul(column, this$cellHeight)))
        pickedUpLayerInterfaceFactory <- JR.send(DropLayerFactory.jm_getInstance_0(), "jm_getRandomInstance_0")
        tiledLayer <- JR.send(this$raceTrackGeographicMap, "jm_getAllBinaryTiledLayer_0")
        pickupLayer <- JR.send(PickupLayerCircularStaticPool.jm_getInstance_0(), "jm_getInstanceXYZ_4", pickedUpLayerInterfaceFactory, x, y, JR.i32(JR.send(tiledLayer, "jm_getZP_0") + 3))
        JR.send(pickupLayer, "jm_setTiledLayer_1", tiledLayer)
        JR.send(allBinaryLayerManager, "jm_append_1", pickupLayer)
}
JR.defineMethod(RaceTrackRandomDropCellPositionGenerator.jclass, "jm_drop_2", RaceTrackRandomDropCellPositionGenerator.jvm_drop_2)



