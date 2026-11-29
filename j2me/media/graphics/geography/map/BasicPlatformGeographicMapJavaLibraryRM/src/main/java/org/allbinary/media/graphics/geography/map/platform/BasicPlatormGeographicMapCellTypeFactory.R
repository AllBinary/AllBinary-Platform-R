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
# package org.allbinary.media.graphics.geography.map.platform

BasicPlatormGeographicMapCellTypeFactory.jclass <- JR.newClass("BasicPlatormGeographicMapCellTypeFactory", function() GeographicMapCellTypeFactory.jclass, function() list(),
    list(enumerationUtil = NULL, BLOCK_CELL_TYPE = NULL, JUMP_THRU_CELL_TYPE = NULL, LADDER_CELL_TYPE = NULL, maxTileId = 0), FALSE)
BasicPlatormGeographicMapCellTypeFactory.jclinitDone <- FALSE
BasicPlatormGeographicMapCellTypeFactory.jclinit <- function() {
    if (!BasicPlatormGeographicMapCellTypeFactory.jclinitDone) {
        BasicPlatormGeographicMapCellTypeFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicPlatormGeographicMapCellTypeFactory.jfields <- function(this) {
    this$enumerationUtil <- EnumerationUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicPlatormGeographicMapCellTypeFactory.jinit_2 <- function(this, tileTypeToTileIdsMap, maxTileId) {
    GeographicMapCellTypeFactory.jinit_0(this)
    BasicPlatormGeographicMapCellTypeFactory.jfields(this)
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, JR.get(commonStrings, "INIT"))
        this$maxTileId <- maxTileId
        GeographicMapCellType.jnew_2(0, 0)
        BLOCK_CELL_TYPE <- BasicPlatormGeographicMapCellType.jm_createType_1(1)
        JUMP_THRU_CELL_TYPE <- BLOCK_CELL_TYPE
        LADDER_CELL_TYPE <- BLOCK_CELL_TYPE
        PLATFORM <- "Platform"
        JUMP_TRHU <- "JumpThru"
        LADDER <- "Ladder"
        enumeration <- JR.send(tileTypeToTileIdsMap, "jm_keys_0")
        idsWithTypeList <- NULL
        key <- NULL
        basicPlatormGeographicMapCellType <- NULL
        while (JR.send(this$enumerationUtil, "jm_hasMoreElements_1", enumeration)) {
            key <- JR.send(this$enumerationUtil, "jm_nextElement_1", enumeration)
            JR.send(this$logUtil, "jm_putF_3", key, this, JR.get(commonStrings, "INIT"))
            idsWithTypeList <- JR.send(tileTypeToTileIdsMap, "jm_get_1", key)
            basicPlatormGeographicMapCellType <- BasicPlatormGeographicMapCellType.jnew_1(idsWithTypeList)
            if (JR.stringEquals(key, PLATFORM)) {
                BLOCK_CELL_TYPE <- basicPlatormGeographicMapCellType
            }
            if (JR.stringEquals(key, JUMP_TRHU)) {
                JUMP_THRU_CELL_TYPE <- basicPlatormGeographicMapCellType
            }
            if (JR.stringEquals(key, LADDER)) {
                LADDER_CELL_TYPE <- basicPlatormGeographicMapCellType
            }
        }
        this$BLOCK_CELL_TYPE <- BLOCK_CELL_TYPE
        this$JUMP_THRU_CELL_TYPE <- JUMP_THRU_CELL_TYPE
        this$LADDER_CELL_TYPE <- LADDER_CELL_TYPE
        GeographicMapCellType.jnew_2(JR.i32(this$maxTileId - 1), 0)
        GeographicMapCellType.jnew_2(JR.i32(this$maxTileId - 2), 0)
    invisible(this)
}
BasicPlatormGeographicMapCellTypeFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicPlatormGeographicMapCellTypeFactory.jclass); BasicPlatormGeographicMapCellTypeFactory.jinit_2(this, jp1, jp2); this }

BasicPlatormGeographicMapCellTypeFactory.jvm_getStartType_0 <- function(this) {
        return(JR.i32(this$maxTileId - 1))
}
JR.defineMethod(BasicPlatormGeographicMapCellTypeFactory.jclass, "jm_getStartType_0", BasicPlatormGeographicMapCellTypeFactory.jvm_getStartType_0)

BasicPlatormGeographicMapCellTypeFactory.jvm_getEndType_0 <- function(this) {
        return(JR.i32(this$maxTileId - 2))
}
JR.defineMethod(BasicPlatormGeographicMapCellTypeFactory.jclass, "jm_getEndType_0", BasicPlatormGeographicMapCellTypeFactory.jvm_getEndType_0)

BasicPlatormGeographicMapCellTypeFactory.jvm_getEmptyType_0 <- function(this) {
        return(0)
}
JR.defineMethod(BasicPlatormGeographicMapCellTypeFactory.jclass, "jm_getEmptyType_0", BasicPlatormGeographicMapCellTypeFactory.jvm_getEmptyType_0)

BasicPlatormGeographicMapCellTypeFactory.jvm_isPath_1 <- function(this, cellType) {
        if (JR.send(cellType, "jm_getType_0") == 0) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(BasicPlatormGeographicMapCellTypeFactory.jclass, "jm_isPath_1", BasicPlatormGeographicMapCellTypeFactory.jvm_isPath_1)



