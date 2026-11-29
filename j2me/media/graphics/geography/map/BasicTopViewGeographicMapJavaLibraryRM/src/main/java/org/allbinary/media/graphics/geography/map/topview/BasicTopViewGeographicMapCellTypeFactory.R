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
# package org.allbinary.media.graphics.geography.map.topview

BasicTopViewGeographicMapCellTypeFactory.jclass <- JR.newClass("BasicTopViewGeographicMapCellTypeFactory", function() GeographicMapCellTypeFactory.jclass, function() list(),
    list(BLOCK_CELL_TYPE = NULL, OFF_MAP_CELL_TYPE = NULL, FLOOR_CELL_TYPE = NULL, DOOR_CELL_TYPE = NULL, STAIRS_UP_CELL_TYPE = NULL, STAIRS_DOWN_CELL_TYPE = NULL, OTHER_CELL_TYPE = NULL, maxTileId = 0), FALSE)
BasicTopViewGeographicMapCellTypeFactory.jclinitDone <- FALSE
BasicTopViewGeographicMapCellTypeFactory.jclinit <- function() {
    if (!BasicTopViewGeographicMapCellTypeFactory.jclinitDone) {
        BasicTopViewGeographicMapCellTypeFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicTopViewGeographicMapCellTypeFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicTopViewGeographicMapCellTypeFactory.jinit_2 <- function(this, tileTypeToTileIdsMap, maxTileId) {
    GeographicMapCellTypeFactory.jinit_0(this)
    BasicTopViewGeographicMapCellTypeFactory.jfields(this)
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, JR.get(commonStrings, "CONSTRUCTOR"))
        this$maxTileId <- maxTileId
        basicTopViewGeographicMapStrings <- BasicTopViewGeographicMapStrings.jm_getInstance_0()
        geographicMapCellTypeFactory <- GeographicMapCellTypeFactory.jm_getInstance_0()
        geographicMapCellTypeArray <- JR.send(geographicMapCellTypeFactory, "jm_getGeographicMapCellTypeArray_0")
        type <- 0
        if (is.null(JR.aget(geographicMapCellTypeArray, type))) {
            RaceTrackGeographicMapCellType.jnew_4(JR.get(CommonStrings.jm_getInstance_0(), "UNKNOWN"), type, 999, 0)
        } else {
            invisible(NULL)
        }
        BLOCK_CELL_TYPE <- BasicTopViewGeographicMapCellType.jm_createType_3(JR.get(basicTopViewGeographicMapStrings, "DEFAULT"), 1, 1)
        OFF_MAP_CELL_TYPE <- BLOCK_CELL_TYPE
        FLOOR_CELL_TYPE <- BLOCK_CELL_TYPE
        DOOR_CELL_TYPE <- BLOCK_CELL_TYPE
        STAIRS_UP_CELL_TYPE <- BLOCK_CELL_TYPE
        STAIRS_DOWN_CELL_TYPE <- BLOCK_CELL_TYPE
        OTHER_CELL_TYPE <- BLOCK_CELL_TYPE
        keyArray <- JR.send(HashtableUtil.jm_getInstance_0(), "jm_getKeysAsArray_1", tileTypeToTileIdsMap)
        size <- JR.alength(keyArray)
        idsWithTypeList <- NULL
        key <- NULL
        basicPlatormGeographicMapCellType <- NULL
        {
            index <- 0
            while (index < size) {
            key <- JR.aget(keyArray, index)
            idsWithTypeList <- JR.send(tileTypeToTileIdsMap, "jm_get_1", key)
            if (JR.stringEquals(key, JR.get(basicTopViewGeographicMapStrings, "WALL"))) {
                basicPlatormGeographicMapCellType <- BasicTopViewGeographicMapCellType.jnew_3(JR.get(basicTopViewGeographicMapStrings, "WALL"), idsWithTypeList, 1000)
                BLOCK_CELL_TYPE <- basicPlatormGeographicMapCellType
            } else if (JR.stringEquals(key, JR.get(basicTopViewGeographicMapStrings, "OFF_MAP"))) {
                basicPlatormGeographicMapCellType <- BasicTopViewGeographicMapCellType.jnew_3(JR.get(basicTopViewGeographicMapStrings, "OFF_MAP"), idsWithTypeList, 1001)
                OFF_MAP_CELL_TYPE <- basicPlatormGeographicMapCellType
            } else if (JR.stringEquals(key, JR.get(basicTopViewGeographicMapStrings, "FLOOR"))) {
                basicPlatormGeographicMapCellType <- BasicTopViewGeographicMapCellType.jnew_3(JR.get(basicTopViewGeographicMapStrings, "FLOOR"), idsWithTypeList, 1)
                FLOOR_CELL_TYPE <- basicPlatormGeographicMapCellType
            } else if (JR.stringEquals(key, JR.get(basicTopViewGeographicMapStrings, "DOOR"))) {
                basicPlatormGeographicMapCellType <- BasicTopViewGeographicMapCellType.jnew_3(JR.get(basicTopViewGeographicMapStrings, "DOOR"), idsWithTypeList, 1)
                DOOR_CELL_TYPE <- basicPlatormGeographicMapCellType
            } else if (JR.stringEquals(key, JR.get(basicTopViewGeographicMapStrings, "STAIRS_UP"))) {
                basicPlatormGeographicMapCellType <- BasicTopViewGeographicMapCellType.jnew_3(JR.get(basicTopViewGeographicMapStrings, "STAIRS_UP"), idsWithTypeList, 1)
                STAIRS_UP_CELL_TYPE <- basicPlatormGeographicMapCellType
            } else if (JR.stringEquals(key, JR.get(basicTopViewGeographicMapStrings, "STAIRS_DOWN"))) {
                basicPlatormGeographicMapCellType <- BasicTopViewGeographicMapCellType.jnew_3(JR.get(basicTopViewGeographicMapStrings, "STAIRS_DOWN"), idsWithTypeList, 1)
                STAIRS_DOWN_CELL_TYPE <- basicPlatormGeographicMapCellType
            } else if (JR.stringEquals(key, JR.get(basicTopViewGeographicMapStrings, "OTHER"))) {
                basicPlatormGeographicMapCellType <- BasicTopViewGeographicMapCellType.jnew_3(JR.get(basicTopViewGeographicMapStrings, "OTHER"), idsWithTypeList, 1)
                OTHER_CELL_TYPE <- basicPlatormGeographicMapCellType
            }
                index <- JR.i32(index + 1)
            }
        }
        this$BLOCK_CELL_TYPE <- BLOCK_CELL_TYPE
        this$OFF_MAP_CELL_TYPE <- OFF_MAP_CELL_TYPE
        this$FLOOR_CELL_TYPE <- FLOOR_CELL_TYPE
        this$DOOR_CELL_TYPE <- DOOR_CELL_TYPE
        this$STAIRS_UP_CELL_TYPE <- STAIRS_UP_CELL_TYPE
        this$STAIRS_DOWN_CELL_TYPE <- STAIRS_DOWN_CELL_TYPE
        this$OTHER_CELL_TYPE <- OTHER_CELL_TYPE
        type <- JR.i32(this$maxTileId - 1)
        if (is.null(JR.aget(geographicMapCellTypeArray, type))) {
            RaceTrackGeographicMapCellType.jnew_4(JR.get(commonStrings, "START"), type, 1, 0)
        } else {
            invisible(NULL)
        }
        type <- JR.i32(this$maxTileId - 2)
        if (is.null(JR.aget(geographicMapCellTypeArray, type))) {
            RaceTrackGeographicMapCellType.jnew_4(JR.get(commonStrings, "START"), type, 1, 0)
        } else {
            invisible(NULL)
        }
    invisible(this)
}
BasicTopViewGeographicMapCellTypeFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicTopViewGeographicMapCellTypeFactory.jclass); BasicTopViewGeographicMapCellTypeFactory.jinit_2(this, jp1, jp2); this }

BasicTopViewGeographicMapCellTypeFactory.jvm_getStartType_0 <- function(this) {
        return(JR.i32(this$maxTileId - 1))
}
JR.defineMethod(BasicTopViewGeographicMapCellTypeFactory.jclass, "jm_getStartType_0", BasicTopViewGeographicMapCellTypeFactory.jvm_getStartType_0)

BasicTopViewGeographicMapCellTypeFactory.jvm_getEndType_0 <- function(this) {
        return(JR.i32(this$maxTileId - 2))
}
JR.defineMethod(BasicTopViewGeographicMapCellTypeFactory.jclass, "jm_getEndType_0", BasicTopViewGeographicMapCellTypeFactory.jvm_getEndType_0)

BasicTopViewGeographicMapCellTypeFactory.jvm_getEmptyType_0 <- function(this) {
        return(JR.aget(JR.send(this$FLOOR_CELL_TYPE, "jm_getTypes_0"), 0))
}
JR.defineMethod(BasicTopViewGeographicMapCellTypeFactory.jclass, "jm_getEmptyType_0", BasicTopViewGeographicMapCellTypeFactory.jvm_getEmptyType_0)

BasicTopViewGeographicMapCellTypeFactory.jvm_isPath_1 <- function(this, cellType) {
        if (JR.send(this$FLOOR_CELL_TYPE, "jm_isType_1", cellType)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(BasicTopViewGeographicMapCellTypeFactory.jclass, "jm_isPath_1", BasicTopViewGeographicMapCellTypeFactory.jvm_isPath_1)

BasicTopViewGeographicMapCellTypeFactory.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "key: WALL/BLOCK_CELL_TYPE: "), "jm_append_1", JR.toString(this$BLOCK_CELL_TYPE)), "jm_append_1", "key: FLOOR_CELL_TYPE: "), "jm_append_1", JR.toString(this$FLOOR_CELL_TYPE)), "jm_append_1", "key: OTHER_CELL_TYPE: "), "jm_append_1", JR.toString(this$OTHER_CELL_TYPE)), "jm_append_1", "key: OFF_MAP_CELL_TYPE: "), "jm_append_1", JR.toString(this$OFF_MAP_CELL_TYPE)), "jm_append_1", "key: DOOR_CELL_TYPE: "), "jm_append_1", JR.toString(this$DOOR_CELL_TYPE)), "jm_append_1", "key: STAIRS_DOWN_CELL_TYPE: "), "jm_append_1", JR.toString(this$STAIRS_DOWN_CELL_TYPE)), "jm_append_1", "key: STAIRS_UP_CELL_TYPE: "), "jm_append_1", JR.toString(this$STAIRS_UP_CELL_TYPE))))
}
JR.defineMethod(BasicTopViewGeographicMapCellTypeFactory.jclass, "jm_toString_0", BasicTopViewGeographicMapCellTypeFactory.jvm_toString_0)



