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

GeographicMapTopViewLayerBehavior.jclass <- JR.newClass("GeographicMapTopViewLayerBehavior", function() TopViewGameLayerBehavior.jclass, function() list(),
    list(), FALSE)
GeographicMapTopViewLayerBehavior.jclinitDone <- FALSE
GeographicMapTopViewLayerBehavior.jclinit <- function() {
    if (!GeographicMapTopViewLayerBehavior.jclinitDone) {
        GeographicMapTopViewLayerBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeographicMapTopViewLayerBehavior.jfields <- function(this) {
    invisible(NULL)
}

GeographicMapTopViewLayerBehavior.jinit_1 <- function(this, maxGravityActionIndex) {
        TopViewGameLayerBehavior.jinit_1(this, maxGravityActionIndex)
        GeographicMapTopViewLayerBehavior.jfields(this)
    invisible(this)
}
GeographicMapTopViewLayerBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(GeographicMapTopViewLayerBehavior.jclass); GeographicMapTopViewLayerBehavior.jinit_1(this, jp1); this }

GeographicMapTopViewLayerBehavior.jvm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
}
JR.defineMethod(GeographicMapTopViewLayerBehavior.jclass, "jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6", GeographicMapTopViewLayerBehavior.jvm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6)

GeographicMapTopViewLayerBehavior.jvm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer) {
        return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
}
JR.defineMethod(GeographicMapTopViewLayerBehavior.jclass, "jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5", GeographicMapTopViewLayerBehavior.jvm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5)

GeographicMapTopViewLayerBehavior.jvm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer) {
        return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
}
JR.defineMethod(GeographicMapTopViewLayerBehavior.jclass, "jm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5", GeographicMapTopViewLayerBehavior.jvm_getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5)

GeographicMapTopViewLayerBehavior.jvm_gravity_4 <- function(this, velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
}
JR.defineMethod(GeographicMapTopViewLayerBehavior.jclass, "jm_gravity_4", GeographicMapTopViewLayerBehavior.jvm_gravity_4)

GeographicMapTopViewLayerBehavior.jvm_left_4 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
}
JR.defineMethod(GeographicMapTopViewLayerBehavior.jclass, "jm_left_4", GeographicMapTopViewLayerBehavior.jvm_left_4)

GeographicMapTopViewLayerBehavior.jvm_move_6 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y) {
        return(FALSE)
}
JR.defineMethod(GeographicMapTopViewLayerBehavior.jclass, "jm_move_6", GeographicMapTopViewLayerBehavior.jvm_move_6)

GeographicMapTopViewLayerBehavior.jvm_moveAndLand_7 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y) {
}
JR.defineMethod(GeographicMapTopViewLayerBehavior.jclass, "jm_moveAndLand_7", GeographicMapTopViewLayerBehavior.jvm_moveAndLand_7)

GeographicMapTopViewLayerBehavior.jvm_right_4 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer) {
}
JR.defineMethod(GeographicMapTopViewLayerBehavior.jclass, "jm_right_4", GeographicMapTopViewLayerBehavior.jvm_right_4)

GeographicMapTopViewLayerBehavior.jvm_hasSolidBlock_2 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray) {
        size <- JR.alength(geographicMapInterfaceArray)
        basicTopViewGeographicMapCellTypeFactory <- NULL
        {
            index <- 0
            while (index < size) {
            basicTopViewGeographicMapCellTypeFactory <- JR.send(JR.aget(geographicMapInterfaceArray, index), "jm_getGeographicMapCellTypeFactory_0")
            if (JR.send(JR.get(basicTopViewGeographicMapCellTypeFactory, "BLOCK_CELL_TYPE"), "jm_isType_1", JR.aget(geographicMapCellTypeArray, index))) {
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(GeographicMapTopViewLayerBehavior.jclass, "jm_hasSolidBlock_2", GeographicMapTopViewLayerBehavior.jvm_hasSolidBlock_2)

GeographicMapTopViewLayerBehavior.jvm_isOffMap_2 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray) {
        size <- JR.alength(geographicMapInterfaceArray)
        basicTopViewGeographicMapCellTypeFactory <- NULL
        {
            index <- 0
            while (index < size) {
            basicTopViewGeographicMapCellTypeFactory <- JR.send(JR.aget(geographicMapInterfaceArray, index), "jm_getGeographicMapCellTypeFactory_0")
            if (JR.send(JR.get(basicTopViewGeographicMapCellTypeFactory, "OFF_MAP_CELL_TYPE"), "jm_isType_1", JR.aget(geographicMapCellTypeArray, index))) {
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(GeographicMapTopViewLayerBehavior.jclass, "jm_isOffMap_2", GeographicMapTopViewLayerBehavior.jvm_isOffMap_2)



