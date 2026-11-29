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

GeographicMapTopViewGameLayerBehavior1.jclass <- JR.newClass("GeographicMapTopViewGameLayerBehavior1", function() GeographicMapTopViewLayerBehavior.jclass, function() list(),
    list(logUtil = NULL, gravityUtil = NULL, geographicMapBehavior = NULL, autoStepBlocks = FALSE, offsetY = 0, previousGeographicMapCellPosition = NULL), FALSE)
GeographicMapTopViewGameLayerBehavior1.jclinitDone <- FALSE
GeographicMapTopViewGameLayerBehavior1.jclinit <- function() {
    if (!GeographicMapTopViewGameLayerBehavior1.jclinitDone) {
        GeographicMapTopViewGameLayerBehavior1.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeographicMapTopViewGameLayerBehavior1.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$gravityUtil <- GravityUtil.jm_getInstance_0()
    this$geographicMapBehavior <- MultiGeographicMapBehavior.jnew_0()
    invisible(NULL)
    invisible(NULL)
    this$previousGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    invisible(NULL)
}

GeographicMapTopViewGameLayerBehavior1.jinit_3 <- function(this, maxGravityActionIndex, autoStepBlocks, offsetY) {
        GeographicMapTopViewLayerBehavior.jinit_1(this, maxGravityActionIndex)
        GeographicMapTopViewGameLayerBehavior1.jfields(this)
        this$autoStepBlocks <- autoStepBlocks
        this$offsetY <- offsetY
    invisible(this)
}
GeographicMapTopViewGameLayerBehavior1.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(GeographicMapTopViewGameLayerBehavior1.jclass); GeographicMapTopViewGameLayerBehavior1.jinit_3(this, jp1, jp2, jp3); this }

GeographicMapTopViewGameLayerBehavior1.jvm_gravity_4 <- function(this, velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        if (!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            JR.send(this$geographicMapBehavior, "jm_getCellTypeAt_3", geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
            hasSolidBlock <- JR.send(this, "jm_hasSolidBlock_2", geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (!hasSolidBlock) {
                JR.send(this$gravityUtil, "jm_process_2", velocityProperties, JR.get(this$gravityUtil, "GAME_GRAVITY_VELOCITY"))
                JR.send(velocityProperties, "jm_limitXYToForwardAndReverseMaxVelocity_0")
                JR.send(this, "jm_gravity_0")
            } else {
                invisible(NULL)
            }
        }
}
JR.defineMethod(GeographicMapTopViewGameLayerBehavior1.jclass, "jm_gravity_4", GeographicMapTopViewGameLayerBehavior1.jvm_gravity_4)

GeographicMapTopViewGameLayerBehavior1.jvm_getPosition_4 <- function(this, geographicMapInterfaceArray, layer, x, y) {
        xCellPosition <- JR.i32(JR.i32(JR.send(layer, "jm_getXP_0") + JR.i32(-x)) + JR.send(layer, "jm_getWidth_0"))
        yCellPosition <- JR.i32(JR.i32(JR.send(layer, "jm_getYP_0") + JR.i32(-y)) + JR.send(layer, "jm_getHeight_0"))
        return(JR.send(JR.aget(geographicMapInterfaceArray, 0), "jm_getCellPositionAtXYNoThrow_2", xCellPosition, yCellPosition))
}
JR.defineMethod(GeographicMapTopViewGameLayerBehavior1.jclass, "jm_getPosition_4", GeographicMapTopViewGameLayerBehavior1.jvm_getPosition_4)

GeographicMapTopViewGameLayerBehavior1.jvm_getLeftPosition_2 <- function(this, geographicMapInterfaceArray, layer) {
        xCellPosition <- JR.send(layer, "jm_getXP_0")
        yCellPosition <- JR.i32(JR.send(layer, "jm_getYP_0") + JR.send(layer, "jm_getHeight_0"))
        return(JR.send(JR.aget(geographicMapInterfaceArray, 0), "jm_getCellPositionAtXYNoThrow_2", xCellPosition, yCellPosition))
}
JR.defineMethod(GeographicMapTopViewGameLayerBehavior1.jclass, "jm_getLeftPosition_2", GeographicMapTopViewGameLayerBehavior1.jvm_getLeftPosition_2)

GeographicMapTopViewGameLayerBehavior1.jvm_getRightPosition_2 <- function(this, geographicMapInterfaceArray, layer) {
        xCellPosition <- JR.i32(JR.send(layer, "jm_getXP_0") + JR.send(layer, "jm_getWidth_0"))
        yCellPosition <- JR.i32(JR.send(layer, "jm_getYP_0") + JR.send(layer, "jm_getHeight_0"))
        return(JR.send(JR.aget(geographicMapInterfaceArray, 0), "jm_getCellPositionAtXYNoThrow_2", xCellPosition, yCellPosition))
}
JR.defineMethod(GeographicMapTopViewGameLayerBehavior1.jclass, "jm_getRightPosition_2", GeographicMapTopViewGameLayerBehavior1.jvm_getRightPosition_2)

GeographicMapTopViewGameLayerBehavior1.jvm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        geographicMapCellPosition <- JR.send(this, "jm_getPosition_4", geographicMapInterfaceArray, layer, x, y)
        if (!JR.same(this$previousGeographicMapCellPosition, geographicMapCellPosition) && !JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            possibleStepGeographicMapCellPosition <- geographicMapCellPosition
            tiledLayer <- JR.send(JR.aget(geographicMapInterfaceArray, 0), "jm_getAllBinaryTiledLayer_0")
            if (JR.send(possibleStepGeographicMapCellPosition, "jm_getColumn_0") > 0 && JR.send(possibleStepGeographicMapCellPosition, "jm_getRow_0") > 0 && JR.send(possibleStepGeographicMapCellPosition, "jm_getColumn_0") < JR.send(tiledLayer, "jm_getColumns_0") && JR.send(possibleStepGeographicMapCellPosition, "jm_getRow_0") < JR.send(tiledLayer, "jm_getRows_0")) {
                JR.send(this$geographicMapBehavior, "jm_getCellTypeAt_3", geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                hasSolidBlock <- JR.send(this, "jm_hasSolidBlock_2", geographicMapInterfaceArray, geographicMapCellTypeArray)
                if (hasSolidBlock) {
                    JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_setint_1", 0)
                    this$previousGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
                    return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
                } else {
                    this$previousGeographicMapCellPosition <- possibleStepGeographicMapCellPosition
                    return(possibleStepGeographicMapCellPosition)
                }
            }
        }
        this$previousGeographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
        return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
}
JR.defineMethod(GeographicMapTopViewGameLayerBehavior1.jclass, "jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6", GeographicMapTopViewGameLayerBehavior1.jvm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6)

GeographicMapTopViewGameLayerBehavior1.jvm_moveAndLand_7 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y) {
        if (!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            topViewCharacterInterface <- (layer)
            JR.send(topViewCharacterInterface, "jm_terrainMove_4", geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        } else {
            invisible(NULL)
        }
}
JR.defineMethod(GeographicMapTopViewGameLayerBehavior1.jclass, "jm_moveAndLand_7", GeographicMapTopViewGameLayerBehavior1.jvm_moveAndLand_7)

GeographicMapTopViewGameLayerBehavior1.jvm_move_6 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        geographicMapCellPosition <- JR.send(this, "jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6", geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        JR.send(this, "jm_moveAndLand_7", geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if (JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(GeographicMapTopViewGameLayerBehavior1.jclass, "jm_move_6", GeographicMapTopViewGameLayerBehavior1.jvm_move_6)

GeographicMapTopViewGameLayerBehavior1.jvm_left_4 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
        geographicMapCellPosition <- JR.send(this, "jm_getLeftPosition_2", geographicMapInterfaceArray, layer)
        if (!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            possibleStepGeographicMapCellPosition <- JR.send(JR.send(JR.aget(geographicMapInterfaceArray, 0), "jm_getGeographicMapCellPositionFactory_0"), "jm_getAt_2", JR.send(geographicMapCellPosition, "jm_getColumn_0"), JR.i32(JR.send(geographicMapCellPosition, "jm_getRow_0") - 1))
            JR.send(this$geographicMapBehavior, "jm_getCellTypeAt_3", geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            hasSolidBlock <- JR.send(this, "jm_hasSolidBlock_2", geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (hasSolidBlock) {
                if (this$autoStepBlocks) {
                    topViewCharacterInterface <- (layer)
                    JR.send(topViewCharacterInterface, "jm_leftp_0")
                } else {
                    JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_setint_1", 0)
                }
            } else {
                topViewCharacterInterface <- (layer)
                JR.send(topViewCharacterInterface, "jm_leftp_0")
            }
        }
}
JR.defineMethod(GeographicMapTopViewGameLayerBehavior1.jclass, "jm_left_4", GeographicMapTopViewGameLayerBehavior1.jvm_left_4)

GeographicMapTopViewGameLayerBehavior1.jvm_right_4 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
        geographicMapCellPosition <- JR.send(this, "jm_getRightPosition_2", geographicMapInterfaceArray, layer)
        if (!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            possibleStepGeographicMapCellPosition <- JR.send(JR.send(JR.aget(geographicMapInterfaceArray, 0), "jm_getGeographicMapCellPositionFactory_0"), "jm_getAt_2", JR.send(geographicMapCellPosition, "jm_getColumn_0"), JR.i32(JR.send(geographicMapCellPosition, "jm_getRow_0") - 1))
            JR.send(this$geographicMapBehavior, "jm_getCellTypeAt_3", geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            hasSolidBlock <- JR.send(this, "jm_hasSolidBlock_2", geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (hasSolidBlock) {
                if (this$autoStepBlocks) {
                    topViewCharacterInterface <- (layer)
                    JR.send(topViewCharacterInterface, "jm_rightp_0")
                } else {
                    JR.send(JR.send(velocityProperties, "jm_getVelocityXBasicDecimalP_0"), "jm_setint_1", 0)
                }
            } else {
                topViewCharacterInterface <- (layer)
                JR.send(topViewCharacterInterface, "jm_rightp_0")
            }
        }
}
JR.defineMethod(GeographicMapTopViewGameLayerBehavior1.jclass, "jm_right_4", GeographicMapTopViewGameLayerBehavior1.jvm_right_4)



