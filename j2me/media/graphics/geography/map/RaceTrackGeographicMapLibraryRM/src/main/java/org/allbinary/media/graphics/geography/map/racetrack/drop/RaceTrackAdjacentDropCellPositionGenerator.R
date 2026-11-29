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

RaceTrackAdjacentDropCellPositionGenerator.jclass <- JR.newClass("RaceTrackAdjacentDropCellPositionGenerator", function() RaceTrackDropCellPositionGenerator.jclass, function() list(),
    list(layerCoveringCellPositionsUtil = NULL, groupCommonFactory = NULL, surroundingCellPositions = NULL, hashtable = NULL, geographicMapDirectionUtil = NULL), FALSE)
RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON <- NULL
RaceTrackAdjacentDropCellPositionGenerator.jclinitDone <- FALSE
RaceTrackAdjacentDropCellPositionGenerator.jclinit <- function() {
    if (!RaceTrackAdjacentDropCellPositionGenerator.jclinitDone) {
        RaceTrackAdjacentDropCellPositionGenerator.jclinitDone <<- TRUE
        RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON <<- RaceTrackAdjacentDropCellPositionGenerator.jnew_0()
    }
    invisible(NULL)
}
RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON <- function() { RaceTrackAdjacentDropCellPositionGenerator.jclinit(); RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON }
RaceTrackAdjacentDropCellPositionGenerator.jsetstatic_SINGLETON <- function(jvalue) { RaceTrackAdjacentDropCellPositionGenerator.jclinit(); RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

RaceTrackAdjacentDropCellPositionGenerator.jfields <- function(this) {
    this$layerCoveringCellPositionsUtil <- LayerCoveringCellPositionsUtil.jm_getInstance_0()
    this$groupCommonFactory <- GroupCommonFactory.jm_getInstance_0()
    this$surroundingCellPositions <- JR.newArray(NULL, 4)
    this$hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
    this$geographicMapDirectionUtil <- GeographicMapDirectionUtil.jm_getInstance_0()
    invisible(NULL)
}

RaceTrackAdjacentDropCellPositionGenerator.jinit_0 <- function(this) {
    RaceTrackDropCellPositionGenerator.jinit_0(this)
    RaceTrackAdjacentDropCellPositionGenerator.jfields(this)
    invisible(this)
}
RaceTrackAdjacentDropCellPositionGenerator.jnew_0 <- function() { this <- JR.newObject(RaceTrackAdjacentDropCellPositionGenerator.jclass); RaceTrackAdjacentDropCellPositionGenerator.jinit_0(this); this }

RaceTrackAdjacentDropCellPositionGenerator.jm_getInstance_0 <- function() {
        return(RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON())
}

RaceTrackAdjacentDropCellPositionGenerator.jvm_getFirstNonRoadAdjacentCellPosition_2 <- function(this, column, row) {
        nonRoadGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
        geographicMapCellPositionFactory <- JR.send(this$raceTrackGeographicMap, "jm_getGeographicMapCellPositionFactory_0")
        JR.aset(this$surroundingCellPositions, 0, JR.send(geographicMapCellPositionFactory, "jm_getAt_2", column, JR.i32(row - 1)))
        JR.aset(this$surroundingCellPositions, 1, JR.send(geographicMapCellPositionFactory, "jm_getAt_2", column, JR.i32(row + 1)))
        JR.aset(this$surroundingCellPositions, 2, JR.send(geographicMapCellPositionFactory, "jm_getAt_2", JR.i32(column - 1), row))
        JR.aset(this$surroundingCellPositions, 3, JR.send(geographicMapCellPositionFactory, "jm_getAt_2", JR.i32(column + 1), row))
        baseRaceTrackGeographicMap <- this$raceTrackGeographicMap
        raceTrackGeographicMapCellTypeFactory <- JR.send(baseRaceTrackGeographicMap, "jm_getGeographicMapCellTypeFactory_0")
        geographicMapCellPosition <- NULL
        raceTrackGeographicMapCellType <- NULL
        {
            index <- JR.alength(this$surroundingCellPositions)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            geographicMapCellPosition <- JR.aget(this$surroundingCellPositions, index)
            raceTrackGeographicMapCellType <- JR.send(this$raceTrackGeographicMap, "jm_getCellTypeAt_1", geographicMapCellPosition)
            if (!JR.send(raceTrackGeographicMapCellTypeFactory, "jm_isPath_1", raceTrackGeographicMapCellType)) {
                nonRoadGeographicMapCellPosition <- geographicMapCellPosition
                break
            }
            }
        }
        return(nonRoadGeographicMapCellPosition)
}
JR.defineMethod(RaceTrackAdjacentDropCellPositionGenerator.jclass, "jm_getFirstNonRoadAdjacentCellPosition_2", RaceTrackAdjacentDropCellPositionGenerator.jvm_getFirstNonRoadAdjacentCellPosition_2)

RaceTrackAdjacentDropCellPositionGenerator.jvm_update_2 <- function(this, allBinaryGameLayerManager, geographicMapInterface) {
        JR.send(this$hashtable, "jm_put_2", AllBinaryGameLayerManager.jstatic_ID(), allBinaryGameLayerManager)
        JR.sendSuper(RaceTrackAdjacentDropCellPositionGenerator.jclass, this, "jm_update_2", allBinaryGameLayerManager, geographicMapInterface)
}
JR.defineMethod(RaceTrackAdjacentDropCellPositionGenerator.jclass, "jm_update_2", RaceTrackAdjacentDropCellPositionGenerator.jvm_update_2)

RaceTrackAdjacentDropCellPositionGenerator.jvm_drop_2 <- function(this, allBinaryLayerManager, index) {
        geographicMapCellPosition <- JR.send(this$list, "jm_get_1", index)
        randomGeographicMapCellPosition <- JR.send(this, "jm_getFirstNonRoadAdjacentCellPosition_2", JR.send(geographicMapCellPosition, "jm_getColumn_0"), JR.send(geographicMapCellPosition, "jm_getRow_0"))
        if (is.null(randomGeographicMapCellPosition)) {
            return(invisible(NULL))
        }
        dropCellPositionHistory <- DropCellPositionHistory.jm_getInstance_0()
        if (!JR.send(dropCellPositionHistory, "jm_isCellPositionWithDrop_1", geographicMapCellPosition)) {
            direction <- JR.send(this$geographicMapDirectionUtil, "jm_getDirectionFromCellPositionToAdjacentCellPosition_2", randomGeographicMapCellPosition, geographicMapCellPosition)
            objectCanBeNull <- JR.send(this$hashtable, "jm_get_1", JR.get(this$groupCommonFactory, "ID"))
            if (!is.null(objectCanBeNull)) {
                invisible(NULL)
            } else {
                JR.send(this$hashtable, "jm_put_2", JR.get(this$groupCommonFactory, "ID"), JR.get(BasicGroupFactory.jm_getInstance_0(), "NONE_ARRAY"))
            }
            JR.send(this$hashtable, "jm_put_2", JR.get(DirectionFactory.jm_getInstance_0(), "NAME"), direction)
            point <- JR.send(randomGeographicMapCellPosition, "jm_getPoint_0")
            x <- JR.send(point, "jm_getX_0")
            y <- JR.send(point, "jm_getY_0")
            z <- JR.send(point, "jm_getZ_0")
            layerInterface <- JR.send(JR.send(RaceTrackAdjacentDropLayerFactory.jm_getInstance_0(), "jm_getRandomInstance_0"), "jm_getNextInstance_4", this$hashtable, x, y, z)
            baseRaceTrackGeographicMap <- this$raceTrackGeographicMap
            list <- JR.send(this$layerCoveringCellPositionsUtil, "jm_getAll_4", baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, BasicArrayListD.jnew_0())
            if (JR.send(dropCellPositionHistory, "jm_anyCellPositionWithDrop_1", list)) {
                return(invisible(NULL))
            }
            geographicMapCellType <- NULL
            {
                index2 <- JR.send(list, "jm_size_0")
                while ({ jvalue <- JR.i32(index2 - 1); index2 <- jvalue; jvalue } >= 0) {
                geographicMapCellType <- JR.send(this$raceTrackGeographicMap, "jm_getCellTypeAt_1", JR.send(list, "jm_get_1", index2))
                if (JR.send(this$raceTrackGeographicMapCellTypeFactory, "jm_isPath_1", geographicMapCellType)) {
                    return(invisible(NULL))
                }
                }
            }
            JR.send(dropCellPositionHistory, "jm_addAll_2", list, layerInterface)
            JR.send(allBinaryLayerManager, "jm_append_1", layerInterface)
        }
}
JR.defineMethod(RaceTrackAdjacentDropCellPositionGenerator.jclass, "jm_drop_2", RaceTrackAdjacentDropCellPositionGenerator.jvm_drop_2)



