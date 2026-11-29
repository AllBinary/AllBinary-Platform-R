# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

NonPlayerTopViewCharacterBehavior.jclass <- JR.newClass("NonPlayerTopViewCharacterBehavior", function() TopViewCharacterBehavior.jclass, function() list(),
    list(geographicMapBehavior = NULL, CLIFF = NULL), FALSE)
NonPlayerTopViewCharacterBehavior.jclinitDone <- FALSE
NonPlayerTopViewCharacterBehavior.jclinit <- function() {
    if (!NonPlayerTopViewCharacterBehavior.jclinitDone) {
        NonPlayerTopViewCharacterBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NonPlayerTopViewCharacterBehavior.jfields <- function(this) {
    this$geographicMapBehavior <- MultiGeographicMapBehavior.jnew_0()
    this$CLIFF <- BasicTerrainInfo.jnew_1(JR.get(AngleFactory.jm_getInstance_0(), "DOWN"))
    invisible(NULL)
}
NonPlayerTopViewCharacterBehavior.jinit_0 <- function(this) {
    TopViewCharacterBehavior.jinit_0(this)
    NonPlayerTopViewCharacterBehavior.jfields(this)
    invisible(this)
}
NonPlayerTopViewCharacterBehavior.jnew_0 <- function() { this <- JR.newObject(NonPlayerTopViewCharacterBehavior.jclass); NonPlayerTopViewCharacterBehavior.jinit_0(this); this }

NonPlayerTopViewCharacterBehavior.jvm_terrainEvent_7 <- function(this, layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        maxColumns <- JR.send(JR.send(JR.aget(geographicMapInterfaceArray, 0), "jm_getAllBinaryTiledLayer_0"), "jm_getColumns_0")
        if (JR.send(geographicMapCellPosition, "jm_getColumn_0") > 0 && JR.send(geographicMapCellPosition, "jm_getColumn_0") < maxColumns) {
            nextTerrainGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
            geographicMapCellPositionFactory <- JR.send(JR.aget(geographicMapInterfaceArray, 0), "jm_getGeographicMapCellPositionFactory_0")
            if (JR.same(direction, JR.get(DirectionFactory.jm_getInstance_0(), "LEFT"))) {
                nextTerrainGeographicMapCellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", JR.i32(JR.send(geographicMapCellPosition, "jm_getColumn_0") - 1), JR.send(geographicMapCellPosition, "jm_getRow_0"))
            } else if (JR.same(direction, JR.get(DirectionFactory.jm_getInstance_0(), "RIGHT"))) {
                nextTerrainGeographicMapCellPosition <- JR.send(geographicMapCellPositionFactory, "jm_getAt_2", JR.i32(JR.send(geographicMapCellPosition, "jm_getColumn_0") + 1), JR.send(geographicMapCellPosition, "jm_getRow_0"))
            }
            JR.send(this$geographicMapBehavior, "jm_getCellTypeAt_3", geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition)
            hasSolidBlock <- JR.send(this, "jm_hasSolidBlock_2", geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (!hasSolidBlock) {
                terrainEvent <- JR.send(TerrainEventCircularStaticPool.jm_getInstance_0(), "jm_getNext_1", this$CLIFF)
                JR.send(TerrainEventHandler.jm_getInstance_1(layer), "jm_fireEvent_1", terrainEvent)
            }
        }
}
JR.defineMethod(NonPlayerTopViewCharacterBehavior.jclass, "jm_terrainEvent_7", NonPlayerTopViewCharacterBehavior.jvm_terrainEvent_7)

NonPlayerTopViewCharacterBehavior.jvm_terrainMove_4 <- function(this, layer, geographicMapInterfaceArray, x, y) {
        JR.send(layer, "jm_moveDXY_2", x, y)
}
JR.defineMethod(NonPlayerTopViewCharacterBehavior.jclass, "jm_terrainMove_4", NonPlayerTopViewCharacterBehavior.jvm_terrainMove_4)



